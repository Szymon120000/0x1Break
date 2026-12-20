#!/usr/bin/env python3
"""Sign and install a 0x1Break IPA over Wi-Fi using Splice CLI.

The installer wraps the maintained Splice CLI fork (v1.0.0) and netmuxd
(v0.4.4).  Apple ID credentials are read from a private two-line file
(login.txt by default); the password and the 6-digit 2FA code are sent to
Splice over a pseudo-terminal and are redacted from all output.  A no-op
libsecret shim keeps Splice from persisting the Apple ID/password/session token
in the desktop keyring.
"""

from __future__ import annotations

import argparse
import codecs
import errno
import fcntl
import getpass
import hashlib
import json
import os
import plistlib
import pty
import re
import select
import shutil
import signal
import ssl
import stat
import struct
import subprocess
import sys
import tarfile
import termios
import time
import urllib.request
import zipfile
from io import BytesIO
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parent.parent
DEFAULT_CREDENTIALS = REPO_ROOT / "login.txt"
DEFAULT_UDID = (
    os.environ.get("OX1BREAK_UDID")
    or os.environ.get("ISRACE_UDID")
    or ""
)
DEFAULT_LOCKDOWN_DIR = "/var/lib/lockdown"
DEFAULT_ANISETTE = "https://ani.iloader.app"
TESTED_ANISETTE_SERVERS = (
    "https://ani.iloader.app",
    "https://ani.stikstore.app",
    "https://mac-ani.jkcoxson.com",
    "https://ani.jkcoxson.com",
)
APPLE_ROOT_CA = REPO_ROOT / "tools" / "certs" / "AppleRootCA.pem"
APPLE_ROOT_CA_DER_SHA256 = (
    "b0b1730ecbc7ff4505142c49f1295e6eda6bcaed7e2c68c5be91b5a11001f024"
)
LIBSECRET_SHIM_SOURCE = REPO_ROOT / "tools" / "libsecret_noop.c"

SPLICE_VERSION = "1.0.0"
NETMUXD_VERSION = "0.4.4"

ARCH_DATA = {
    "x86_64": {
        "splice_url": (
            "https://github.com/franklintra/splice/releases/download/"
            "v1.0.0/splice-cli-x86_64-linux-gnu"
        ),
        "splice_sha256": (
            "52081e78b37b1f101d092d0409a04f543e26887637986f21aeba3c07282dd558"
        ),
        "netmuxd_url": (
            "https://github.com/jkcoxson/netmuxd/releases/download/"
            "v0.4.4/netmuxd-x86_64-unknown-linux-gnu.tar.gz"
        ),
        "netmuxd_archive_sha256": (
            "1ee72c2fa39b2d92d0c0691765bddbdc8c926b15d1284025a99214aacfe69da8"
        ),
        "netmuxd_binary_sha256": (
            "f570b6674532c0a653d9276855d8993435e17fca2640865a9530b63b75d3f6a6"
        ),
    },
    "aarch64": {
        "splice_url": (
            "https://github.com/franklintra/splice/releases/download/"
            "v1.0.0/splice-cli-aarch64-linux-gnu"
        ),
        "splice_sha256": (
            "d181f8fd425f1a03e21fceaa28ce95001a62b78aa1a14507b598c2dfbb219fee"
        ),
        "netmuxd_url": (
            "https://github.com/jkcoxson/netmuxd/releases/download/"
            "v0.4.4/netmuxd-aarch64-unknown-linux-gnu.tar.gz"
        ),
        "netmuxd_archive_sha256": (
            "59774d836de8238a9b1613855156ea7d2cd383ae05ee3c6fc1bd850570800740"
        ),
        "netmuxd_binary_sha256": (
            "ae4fa2657853aec7d2eb74d1bb6d8b392c4f0d8326ec31e4a00514a50d3265ce"
        ),
    },
}


class InstallerError(Exception):
    pass


class UserAbort(Exception):
    pass


def info(message: str) -> None:
    print(f"[0x1break-install] {message}", flush=True)


def note(message: str) -> None:
    print(message, flush=True)


def host_arch() -> str:
    machine = os.uname().machine.lower()
    if machine in ("x86_64", "amd64"):
        return "x86_64"
    if machine in ("aarch64", "arm64"):
        return "aarch64"
    raise InstallerError(f"Unsupported Linux architecture: {machine}")


def _prefer_legacy_dir(parent: Path, new_name: str, legacy_name: str) -> Path:
    """Keep using pre-rebrand installer state when it already exists."""
    new_path = parent / new_name
    legacy_path = parent / legacy_name
    if not new_path.exists() and legacy_path.exists():
        return legacy_path
    return new_path


def cache_root() -> Path:
    base = os.environ.get("XDG_CACHE_HOME")
    parent = Path(base).expanduser() if base else Path.home() / ".cache"
    root = _prefer_legacy_dir(parent, "0x1break-installer", "israce-installer")
    root.mkdir(parents=True, exist_ok=True, mode=0o700)
    try:
        os.chmod(root, 0o700)
    except OSError:
        pass
    return root


def runtime_dir() -> Path:
    xdg_runtime = os.environ.get("XDG_RUNTIME_DIR")
    if xdg_runtime and Path(xdg_runtime).is_dir():
        root = _prefer_legacy_dir(Path(xdg_runtime), "0x1break-installer", "israce-installer")
    else:
        root = _prefer_legacy_dir(Path("/tmp"), f"0x1break-installer-{os.getuid()}",
                                  f"israce-installer-{os.getuid()}")
    root.mkdir(parents=True, exist_ok=True, mode=0o700)
    st = os.lstat(root)
    if not stat.S_ISDIR(st.st_mode) or st.st_uid != os.getuid():
        raise InstallerError(f"Refusing to use runtime directory not owned by you: {root}")
    if stat.S_IMODE(st.st_mode) & 0o077:
        os.chmod(root, 0o700)
    return root


def state_dir() -> Path:
    base = os.environ.get("XDG_STATE_HOME")
    parent = Path(base).expanduser() if base else Path.home() / ".local" / "state"
    root = _prefer_legacy_dir(parent, "0x1break-installer", "israce-installer")
    root.mkdir(parents=True, exist_ok=True, mode=0o700)
    try:
        os.chmod(root, 0o700)
    except OSError:
        pass
    return root


def sha256_bytes(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest()


def download(url: str, expected_sha256: str, what: str, max_bytes: int = 128 * 1024 * 1024) -> bytes:
    info(f"Downloading {what}...")
    req = urllib.request.Request(url, headers={"User-Agent": "0x1break-installer/1.0"})
    try:
        with urllib.request.urlopen(req, timeout=90) as response:
            data = response.read(max_bytes + 1)
    except Exception as exc:  # network/TLS errors: include URL/type but nothing sensitive
        raise InstallerError(f"Could not download {what}: {exc}") from exc
    if len(data) > max_bytes:
        raise InstallerError(f"Downloaded {what} is unexpectedly large")
    actual = sha256_bytes(data)
    if actual != expected_sha256:
        raise InstallerError(
            f"SHA-256 mismatch for {what}: expected {expected_sha256}, got {actual}"
        )
    return data


def ensure_splice_cli(args: argparse.Namespace, arch: str, cache: Path) -> Path:
    override = getattr(args, "splice_cli", "")
    if override:
        path = Path(override).expanduser().resolve()
        if not path.is_file() or not os.access(path, os.X_OK):
            raise InstallerError(f"splice-cli override is not executable: {path}")
        return path

    data = ARCH_DATA[arch]
    bin_dir = cache / "bin"
    bin_dir.mkdir(parents=True, exist_ok=True, mode=0o700)
    dest = bin_dir / f"splice-cli-v{SPLICE_VERSION}-{arch}"
    if dest.is_file() and sha256_file(dest) == data["splice_sha256"]:
        return dest

    binary = download(data["splice_url"], data["splice_sha256"], f"Splice CLI v{SPLICE_VERSION} ({arch})")
    tmp = dest.with_suffix(".tmp")
    tmp.write_bytes(binary)
    os.chmod(tmp, 0o755)
    os.replace(tmp, dest)
    return dest


def ensure_netmuxd(args: argparse.Namespace, arch: str, cache: Path) -> Path:
    override = getattr(args, "netmuxd", "")
    if override:
        path = Path(override).expanduser().resolve()
        if not path.is_file() or not os.access(path, os.X_OK):
            raise InstallerError(f"netmuxd override is not executable: {path}")
        return path

    data = ARCH_DATA[arch]
    bin_dir = cache / "bin"
    bin_dir.mkdir(parents=True, exist_ok=True, mode=0o700)
    dest = bin_dir / f"netmuxd-v{NETMUXD_VERSION}-{arch}"
    if dest.is_file() and sha256_file(dest) == data["netmuxd_binary_sha256"]:
        return dest

    archive = download(
        data["netmuxd_url"],
        data["netmuxd_archive_sha256"],
        f"netmuxd v{NETMUXD_VERSION} ({arch})",
    )
    binary = None
    try:
        with tarfile.open(fileobj=BytesIO(archive), mode="r:gz") as tf:
            for member in tf.getmembers():
                if member.isfile() and Path(member.name).name == "netmuxd":
                    extracted = tf.extractfile(member)
                    if extracted is not None:
                        binary = extracted.read()
                        break
    except (tarfile.TarError, OSError) as exc:
        raise InstallerError(f"Could not unpack netmuxd archive: {exc}") from exc
    if binary is None:
        raise InstallerError("netmuxd archive did not contain a netmuxd binary")
    actual = sha256_bytes(binary)
    if actual != data["netmuxd_binary_sha256"]:
        raise InstallerError(
            "SHA-256 mismatch for extracted netmuxd: "
            f"expected {data['netmuxd_binary_sha256']}, got {actual}"
        )
    tmp = dest.with_suffix(".tmp")
    tmp.write_bytes(binary)
    os.chmod(tmp, 0o755)
    os.replace(tmp, dest)
    return dest


def ensure_libsecret_shim(cache: Path) -> tuple[Path, Path]:
    """Build a no-op libsecret so Splice cannot save credentials in the keyring."""
    if not LIBSECRET_SHIM_SOURCE.is_file():
        raise InstallerError(f"Missing shim source: {LIBSECRET_SHIM_SOURCE}")
    source_hash = sha256_file(LIBSECRET_SHIM_SOURCE)[:16]
    shim_dir = cache / "libsecret-noop" / source_hash
    shim_dir.mkdir(parents=True, exist_ok=True, mode=0o700)
    dest = shim_dir / "libsecret-1.so.0"
    if dest.is_file():
        return shim_dir, dest

    candidates = ["/usr/bin/gcc", "/usr/bin/cc", "/usr/bin/clang"]
    compiler = next((c for c in candidates if Path(c).is_file()), None)
    if compiler is None:
        compiler = shutil.which("gcc") or shutil.which("cc")
    if not compiler:
        raise InstallerError(
            "A C compiler is required once to build the no-persistence libsecret shim "
            "(install gcc/clang)."
        )
    tmp = shim_dir / "libsecret-1.so.0.tmp"
    cmd = [
        compiler,
        "-shared",
        "-fPIC",
        "-O2",
        "-Wl,-soname,libsecret-1.so.0",
        "-o",
        str(tmp),
        str(LIBSECRET_SHIM_SOURCE),
    ]
    build_env = os.environ.copy()
    build_env["PATH"] = "/usr/bin:/bin:/usr/sbin:/sbin"
    proc = subprocess.run(cmd, capture_output=True, text=True, env=build_env)
    if proc.returncode != 0:
        try:
            tmp.unlink()
        except OSError:
            pass
        raise InstallerError(
            "Could not compile the libsecret no-persistence shim:\n" + (proc.stderr or proc.stdout)
        )
    os.chmod(tmp, 0o755)
    os.replace(tmp, dest)
    return shim_dir, dest


def load_credentials(path: Path) -> tuple[str, str]:
    try:
        st = os.lstat(path)
    except OSError as exc:
        raise InstallerError(f"Cannot access credential file {path}: {exc.strerror}") from exc
    if not stat.S_ISREG(st.st_mode):
        raise InstallerError(f"Credential file {path} must be a regular file (not a symlink/dir)")
    if st.st_uid != os.getuid():
        raise InstallerError(f"Credential file {path} must be owned by you")
    if stat.S_IMODE(st.st_mode) & 0o077:
        raise InstallerError(
            f"Credential file {path} is accessible by group/others. Run: chmod 600 {path}"
        )
    if st.st_size > 64 * 1024:
        raise InstallerError(f"Credential file {path} is unexpectedly large")
    try:
        raw = path.read_text(encoding="utf-8-sig")
    except OSError as exc:
        raise InstallerError(f"Cannot read {path}: {exc.strerror}") from exc
    lines = raw.splitlines()
    if len(lines) < 2:
        raise InstallerError(
            f"Credential file {path} must contain two lines: Apple ID, then password"
        )
    apple_id = lines[0].strip()
    password = lines[1]
    extra = [line for line in lines[2:] if line != ""]
    if extra:
        raise InstallerError(
            f"Credential file {path} must contain only two non-empty lines (Apple ID, password)"
        )
    if not apple_id or not password:
        raise InstallerError(f"Credential file {path} has an empty Apple ID or password line")
    return apple_id, password


def build_ca_bundle(runtime: Path) -> Path:
    apple_pem = APPLE_ROOT_CA.read_bytes()
    try:
        der = ssl.PEM_cert_to_DER_cert(apple_pem.decode("ascii"))
    except Exception as exc:
        raise InstallerError(f"Invalid bundled Apple Root CA: {exc}") from exc
    if hashlib.sha256(der).hexdigest() != APPLE_ROOT_CA_DER_SHA256:
        raise InstallerError("Bundled Apple Root CA fingerprint mismatch")

    candidates: list[Path] = []
    if os.environ.get("SSL_CERT_FILE"):
        candidates.append(Path(os.environ["SSL_CERT_FILE"]).expanduser())
    try:
        default = ssl.get_default_verify_paths().cafile
        if default:
            candidates.append(Path(default))
    except Exception:
        pass
    try:
        import certifi  # type: ignore

        candidates.append(Path(certifi.where()))
    except Exception:
        pass
    candidates.extend(
        [
            Path("/etc/ssl/certs/ca-certificates.crt"),
            Path("/etc/ssl/cert.pem"),
            Path("/etc/pki/tls/certs/ca-bundle.crt"),
        ]
    )
    system_bundle = None
    for candidate in candidates:
        try:
            if candidate.is_file() and candidate.stat().st_size > 0:
                system_bundle = candidate
                break
        except OSError:
            continue
    if system_bundle is None:
        raise InstallerError(
            "Could not locate a system CA bundle; set SSL_CERT_FILE to your distro CA bundle"
        )
    combined = system_bundle.read_bytes().rstrip() + b"\n" + apple_pem
    dest = runtime / "ca-bundle.pem"
    tmp = runtime / "ca-bundle.pem.tmp"
    tmp.write_bytes(combined)
    os.chmod(tmp, 0o600)
    os.replace(tmp, dest)
    return dest


def latest_ipa() -> Path:
    build_dir = REPO_ROOT / "build"
    candidates = list(build_dir.glob("0x1Break-*.ipa"))

    def version_key(path: Path) -> tuple[int, ...]:
        match = re.fullmatch(r"0x1Break-(\d+(?:\.\d+)*)\.ipa", path.name)
        if not match:
            return (-1,)
        return tuple(int(part) for part in match.group(1).split("."))

    if not candidates:
        raise InstallerError(f"No 0x1Break-*.ipa found in {build_dir}; pass an IPA path")
    return max(candidates, key=version_key)


def inspect_ipa(path: Path) -> tuple[Path, str, str, str]:
    path = path.expanduser().resolve()
    if not path.is_file():
        raise InstallerError(f"IPA not found: {path}")
    if path.suffix.lower() != ".ipa":
        raise InstallerError(f"Not an .ipa file: {path}")
    try:
        with zipfile.ZipFile(path) as zf:
            names = zf.namelist()
            info_candidates = [
                n
                for n in names
                if n.startswith("Payload/")
                and n.endswith(".app/Info.plist")
                and len(Path(n).parts) == 3
            ]
            if len(info_candidates) != 1:
                raise InstallerError(f"IPA does not contain exactly one Payload/*.app/Info.plist: {path}")
            plist_data = zf.read(info_candidates[0])
    except zipfile.BadZipFile as exc:
        raise InstallerError(f"Not a valid IPA/zip: {path}") from exc
    try:
        plist = plistlib.loads(plist_data)
    except Exception as exc:
        raise InstallerError(f"Could not parse IPA Info.plist: {exc}") from exc
    app_name = info_candidates[0].split("/")[1]
    version = str(plist.get("CFBundleShortVersionString", "?"))
    build = str(plist.get("CFBundleVersion", "?"))
    bundle_id = str(plist.get("CFBundleIdentifier", "?"))
    return path, app_name, version, f"{bundle_id} (build {build})"


class Redactor:
    """Streaming output redactor that also handles secrets split across reads."""

    def __init__(self, stream, secrets: list[str]):
        self.stream = stream
        self.secrets: set[str] = set()
        self.decoder = codecs.getincrementaldecoder("utf-8")("replace")
        self.pending = ""
        for secret in secrets:
            self.add_secret(secret)

    def add_secret(self, secret: str) -> None:
        if secret:
            self.secrets.add(secret)

    def _redact(self, text: str) -> str:
        for secret in sorted(self.secrets, key=len, reverse=True):
            text = text.replace(secret, "[REDACTED]")
        return text

    def feed_text(self, text: str) -> None:
        self.pending += text
        keep = max((len(s) for s in self.secrets), default=1) - 1
        if keep < 0:
            keep = 0
        if len(self.pending) > keep:
            if keep:
                emit, self.pending = self.pending[:-keep], self.pending[-keep:]
            else:
                emit, self.pending = self.pending, ""
            self._write(self._redact(emit))

    def feed_bytes(self, data: bytes) -> str:
        text = self.decoder.decode(data)
        if text:
            self.feed_text(text)
        return text

    def finish(self) -> None:
        tail = self.decoder.decode(b"", final=True)
        if tail:
            self.pending += tail
        if self.pending:
            self._write(self._redact(self.pending))
            self.pending = ""

    def _write(self, text: str) -> None:
        if not text:
            return
        try:
            self.stream.write(text.encode("utf-8", "replace"))
            self.stream.flush()
        except BrokenPipeError:
            pass


class PromptHandler:
    APPLE_ID_PROMPT = "Apple ID: "
    PASSWORD_PROMPT = "Password: "
    TWOFA_PROMPT = (
        "A code has been sent to your devices, please type it here "
        "(type `resend` to resend one): "
    )
    TEAM_RE = re.compile(r"Enter a number between (\d+) and (\d+): ")

    def __init__(
        self,
        apple_id: str,
        password: str,
        redactor: Redactor,
        twofa_fifo: Path | None = None,
    ):
        self.apple_id = apple_id
        self.password = password
        self.redactor = redactor
        self.twofa_fifo = twofa_fifo
        self.recent = ""
        self.cursor = 0
        self.sent_apple_id = False
        self.sent_password = False

    def _trim(self) -> None:
        if len(self.recent) > 131072:
            cut = len(self.recent) - 65536
            self.recent = self.recent[cut:]
            self.cursor = max(0, self.cursor - cut)

    def feed(self, text: str, master_fd: int) -> None:
        self.recent += text
        while True:
            events: list[tuple[int, str, str, re.Match[str] | None]] = []
            for prompt, kind in (
                (self.APPLE_ID_PROMPT, "apple_id"),
                (self.PASSWORD_PROMPT, "password"),
                (self.TWOFA_PROMPT, "twofa"),
            ):
                idx = self.recent.find(prompt, self.cursor)
                if idx >= 0:
                    events.append((idx, kind, prompt, None))
            match = self.TEAM_RE.search(self.recent, self.cursor)
            if match:
                events.append((match.start(), "team", match.group(0), match))
            if not events:
                break
            idx, kind, matched, match = min(events, key=lambda item: item[0])
            self.cursor = idx + len(matched)
            if kind == "apple_id":
                if not self.sent_apple_id:
                    self._send(master_fd, self.apple_id)
                    self.sent_apple_id = True
                    info("Sending Apple ID and password from credential file (hidden)...")
            elif kind == "password":
                if not self.sent_password:
                    self._send(master_fd, self.password)
                    self.sent_password = True
            elif kind == "twofa":
                self._handle_twofa(master_fd)
            elif kind == "team" and match is not None:
                self._handle_team(master_fd, int(match.group(1)), int(match.group(2)))
        self._trim()

    @staticmethod
    def _send(master_fd: int, value: str) -> None:
        try:
            os.write(master_fd, (value + "\n").encode("utf-8", "surrogateescape"))
        except OSError as exc:
            raise InstallerError("Splice exited while waiting for input") from exc

    def _handle_twofa(self, master_fd: int) -> None:
        while True:
            if self.twofa_fifo is not None:
                note(
                    "Apple verification: Apple sent a code; waiting for 6-digit code "
                    "on the private 2FA FIFO..."
                )
                try:
                    with open(self.twofa_fifo, "r", encoding="utf-8") as fifo:
                        value = fifo.readline()
                except (OSError, KeyboardInterrupt) as exc:
                    raise UserAbort() from exc
            else:
                try:
                    value = getpass.getpass(
                        "Apple verification: enter 6-digit code (input hidden; `resend` to resend): "
                    )
                except (EOFError, KeyboardInterrupt) as exc:
                    raise UserAbort() from exc
            value = value.strip()
            if value == "resend":
                self._send(master_fd, value)
                return
            if not re.fullmatch(r"\d{6}", value):
                note("  Code must be exactly 6 digits (or type `resend`).")
                continue
            self.redactor.add_secret(value)
            self._send(master_fd, value)
            return

    def _handle_team(self, master_fd: int, low: int, high: int) -> None:
        while True:
            try:
                value = input(f"Select development team [{low}-{high}]: ").strip()
            except EOFError:
                note("No team selection input available; selecting the first team.")
                self._send(master_fd, str(low))
                return
            except KeyboardInterrupt as exc:
                raise UserAbort() from exc
            if value.isdigit() and low <= int(value) <= high:
                self._send(master_fd, value)
                return
            note(f"  Enter a number between {low} and {high}.")


class NetmuxdManager:
    def __init__(self, runtime: Path, binary: Path, plist_storage: Path):
        self.runtime = runtime
        self.binary = binary
        self.plist_storage = plist_storage
        self.socket = runtime / "netmuxd.sock"
        self.pidfile = runtime / "netmuxd.pid"
        self.logfile = runtime / "netmuxd.log"
        self.proc: subprocess.Popen[bytes] | None = None

    def socket_address(self) -> str:
        return f"UNIX:{self.socket}"

    def _read_managed_pid(self) -> int | None:
        try:
            pid = int(self.pidfile.read_text().strip())
            cmdline = Path(f"/proc/{pid}/cmdline").read_bytes().split(b"\0")
        except (OSError, ValueError):
            return None
        args = [part.decode("utf-8", "replace") for part in cmdline if part]
        if not args or "netmuxd" not in Path(args[0]).name:
            return None
        if str(self.socket) not in args:
            return None
        try:
            os.kill(pid, 0)
        except OSError:
            return None
        return pid

    def _stop_managed(self) -> None:
        pid = self._read_managed_pid()
        if pid is not None:
            try:
                os.kill(pid, signal.SIGTERM)
            except OSError:
                pass
            deadline = time.monotonic() + 2.0
            while time.monotonic() < deadline:
                try:
                    os.kill(pid, 0)
                except OSError:
                    break
                time.sleep(0.05)
            else:
                try:
                    os.kill(pid, signal.SIGKILL)
                except OSError:
                    pass
        for path in (self.pidfile, self.socket):
            try:
                path.unlink()
            except FileNotFoundError:
                pass
            except OSError:
                pass
        self.proc = None

    def _idevice_id(self, timeout: float = 2.0) -> set[str] | None:
        executable = shutil.which("idevice_id")
        if not executable:
            return None
        env = os.environ.copy()
        env["USBMUXD_SOCKET_ADDRESS"] = self.socket_address()
        try:
            proc = subprocess.run(
                [executable, "-n"],
                env=env,
                capture_output=True,
                text=True,
                timeout=timeout,
            )
        except (subprocess.TimeoutExpired, OSError):
            return None
        if proc.returncode != 0:
            return None
        return {line.strip() for line in proc.stdout.splitlines() if line.strip()}

    def _devices_from_log(self) -> set[str]:
        try:
            text = self.logfile.read_text(encoding="utf-8", errors="replace")
        except OSError:
            return set()
        return set(re.findall(r"Adding network device (\S+)", text))

    def _devices(self) -> set[str]:
        devices = self._idevice_id()
        if devices is None:
            return self._devices_from_log()
        return devices

    def _log_tail(self, lines: int = 12) -> str:
        try:
            text = self.logfile.read_text(encoding="utf-8", errors="replace")
        except OSError:
            return ""
        return "\n".join(text.splitlines()[-lines:])

    def _wait_for_devices(self, timeout: float) -> set[str]:
        deadline = time.monotonic() + timeout
        while True:
            if self.proc is not None and self.proc.poll() is not None:
                raise InstallerError(
                    "netmuxd exited unexpectedly. Log tail:\n" + self._log_tail()
                )
            devices = self._devices()
            if devices:
                return devices
            if time.monotonic() >= deadline:
                return set()
            time.sleep(0.3)

    def ensure_started(self, timeout: float) -> set[str]:
        if not self.plist_storage.is_dir():
            raise InstallerError(
                f"Lockdown pairing directory not found: {self.plist_storage} "
                "(pass --lockdown-dir if yours lives elsewhere)"
            )
        pid = self._read_managed_pid()
        if pid is not None and self.socket.exists():
            devices = self._wait_for_devices(3.0)
            if devices:
                info("Reusing running netmuxd and discovering network device(s)...")
                return devices
            self._stop_managed()
        elif pid is not None or self.socket.exists() or self.pidfile.exists():
            self._stop_managed()

        upstream = Path("/run/usbmuxd")
        upstream_arg = str(upstream) if upstream.exists() else str(self.runtime / "no-usbmuxd.sock")
        cmd = [
            str(self.binary),
            "--plist-storage",
            str(self.plist_storage),
            "--socket-path",
            str(self.socket),
            "--upstream-usbmuxd",
            upstream_arg,
        ]
        env = os.environ.copy()
        env["RUST_LOG"] = "info"
        with self.logfile.open("wb") as logf:
            os.chmod(self.logfile, 0o600)
            self.proc = subprocess.Popen(
                cmd,
                stdin=subprocess.DEVNULL,
                stdout=logf,
                stderr=subprocess.STDOUT,
                env=env,
                start_new_session=True,
            )
        tmp_pid = self.pidfile.with_suffix(".tmp")
        tmp_pid.write_text(f"{self.proc.pid}\n")
        os.chmod(tmp_pid, 0o600)
        os.replace(tmp_pid, self.pidfile)

        info("Starting netmuxd (Wi-Fi discovery, shim mode)...")
        devices = self._wait_for_devices(timeout)
        if not devices:
            raise InstallerError(
                "No iPhone appeared over Wi-Fi via netmuxd. Check that the iPhone is on the "
                "same network, unlocked, paired/trusted with this computer, and that Wi-Fi sync "
                "is enabled (Finder/Devices or `idevicepair`).\nnetmuxd log tail:\n"
                + self._log_tail()
            )
        return devices


def scrub_state_identifier(config_dir: Path, apple_id: str) -> None:
    """Remove the Apple ID from Splice's non-secret state.json after a run."""
    state_path = config_dir / "state.json"
    try:
        state = json.loads(state_path.read_text(encoding="utf-8"))
    except (OSError, ValueError):
        return
    changed = False

    def scrub(value):
        nonlocal changed
        if isinstance(value, dict):
            return {key: scrub(item) for key, item in value.items()}
        if isinstance(value, list):
            return [scrub(item) for item in value]
        if isinstance(value, str) and value.lower() == apple_id.lower():
            changed = True
            return ""
        return value

    new_state = scrub(state)
    if changed:
        tmp = state_path.with_suffix(".tmp")
        tmp.write_text(json.dumps(new_state, indent=2), encoding="utf-8")
        os.chmod(tmp, 0o600)
        os.replace(tmp, state_path)


def run_splice(
    command: list[str],
    env: dict[str, str],
    apple_id: str,
    password: str,
    twofa_fifo: Path | None = None,
) -> int:
    master, slave = pty.openpty()
    attrs = termios.tcgetattr(slave)
    attrs[3] &= ~(termios.ECHO | termios.ECHONL)
    termios.tcsetattr(slave, termios.TCSANOW, attrs)
    try:
        size = shutil.get_terminal_size((100, 30))
        fcntl.ioctl(slave, termios.TIOCSWINSZ, struct.pack("HHHH", size.lines, size.columns, 0, 0))
    except OSError:
        pass

    def child_setup() -> None:
        os.setsid()
        fcntl.ioctl(0, termios.TIOCSCTTY, 0)

    proc = subprocess.Popen(
        command,
        stdin=slave,
        stdout=slave,
        stderr=slave,
        env=env,
        preexec_fn=child_setup,
        close_fds=True,
    )
    os.close(slave)

    secrets = [apple_id, apple_id.lower(), password]
    redactor = Redactor(sys.stdout.buffer, secrets)
    prompts = PromptHandler(apple_id, password, redactor, twofa_fifo)
    decoder = codecs.getincrementaldecoder("utf-8")("replace")

    def consume(data: bytes) -> None:
        text = decoder.decode(data)
        if text:
            redactor.feed_text(text)
            prompts.feed(text, master)

    def terminate_child() -> None:
        if proc.poll() is not None:
            return
        try:
            os.killpg(proc.pid, signal.SIGTERM)
        except OSError:
            pass
        try:
            proc.wait(timeout=2)
        except subprocess.TimeoutExpired:
            try:
                os.killpg(proc.pid, signal.SIGKILL)
            except OSError:
                pass
            try:
                proc.wait(timeout=2)
            except subprocess.TimeoutExpired:
                pass

    try:
        while True:
            readable, _, _ = select.select([master], [], [], 0.1)
            if readable:
                try:
                    data = os.read(master, 4096)
                except OSError as exc:
                    if exc.errno == errno.EIO:
                        data = b""
                    else:
                        raise
                if not data:
                    break
                consume(data)
            if proc.poll() is not None:
                # Drain any remaining output after the child exits.
                deadline = time.monotonic() + 0.5
                while time.monotonic() < deadline:
                    readable, _, _ = select.select([master], [], [], 0.05)
                    if not readable:
                        break
                    try:
                        data = os.read(master, 4096)
                    except OSError as exc:
                        if exc.errno == errno.EIO:
                            break
                        raise
                    if not data:
                        break
                    consume(data)
                break
    except KeyboardInterrupt as exc:
        raise UserAbort() from exc
    finally:
        try:
            os.close(master)
        except OSError:
            pass
        if proc.poll() is None:
            terminate_child()

    redactor.finish()
    return proc.wait()


def parse_args(argv: list[str]) -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description=(
            "Sign and install a 0x1Break IPA over Wi-Fi using Splice CLI and an Apple ID "
            "stored in login.txt (plus interactive 6-digit 2FA)."
        ),
        epilog=(
            "Credential file format (two lines, chmod 600):\n"
            "  line 1: Apple ID email\n"
            "  line 2: Apple ID password\n"
            "Tested remote anisette servers: " + ", ".join(TESTED_ANISETTE_SERVERS)
        ),
        formatter_class=argparse.RawDescriptionHelpFormatter,
    )
    parser.add_argument("ipa", nargs="?", help="IPA to install (default: newest build/0x1Break-*.ipa)")
    parser.add_argument(
        "--credentials",
        default=str(DEFAULT_CREDENTIALS),
        help=f"private two-line Apple ID/password file (default: {DEFAULT_CREDENTIALS})",
    )
    parser.add_argument(
        "--udid",
        default=DEFAULT_UDID,
        help="device UDID visible over Wi-Fi (default: $OX1BREAK_UDID or the sole visible device)",
    )
    parser.add_argument("--team", help="Apple developer team ID (skips team picker)")
    parser.add_argument(
        "--anisette-server",
        default=(
            os.environ.get("OX1BREAK_ANISETTE_SERVER")
            or os.environ.get("ISRACE_ANISETTE_SERVER")
            or DEFAULT_ANISETTE
        ),
        help=(
            "remote anisette server URL, or 'local' to use Splice's built-in "
            f"anisette emulation (default: {DEFAULT_ANISETTE})"
        ),
    )
    parser.add_argument(
        "--lockdown-dir",
        default=DEFAULT_LOCKDOWN_DIR,
        help=f"directory containing pairing plists (default: {DEFAULT_LOCKDOWN_DIR})",
    )
    parser.add_argument(
        "--wait",
        type=float,
        default=20.0,
        help="seconds to wait for the iPhone to appear over Wi-Fi (default: 20)",
    )
    parser.add_argument("--splice-cli", default="", help="use a specific splice-cli binary (skips download)")
    parser.add_argument("--netmuxd", default="", help="use a specific netmuxd binary (skips download)")
    parser.add_argument(
        "--twofa-fifo",
        default="",
        help="read the 6-digit 2FA code from a private FIFO (advanced/non-TTY use)",
    )
    parser.add_argument(
        "--singlethread",
        action="store_true",
        help="pass --singlethread to Splice signing",
    )
    parser.add_argument(
        "--splice-log-level",
        default=os.environ.get("OX1BREAK_SPLICE_LOG_LEVEL", "info"),
        choices=("trace", "debug", "info", "warn", "error"),
        help="Splice --log-level (default: info; trace for aegis/anisette debugging)",
    )
    return parser.parse_args(argv)


def main(argv: list[str]) -> int:
    os.umask(0o077)
    args = parse_args(argv)

    ipa_arg = Path(args.ipa) if args.ipa else latest_ipa()
    ipa_path, _app_name, version, bundle_desc = inspect_ipa(ipa_arg)
    info(
        f"IPA: {ipa_path.name} — 0x1Break {version}, {bundle_desc}, "
        f"{ipa_path.stat().st_size:,} bytes"
    )

    credentials_path = Path(args.credentials).expanduser()
    apple_id, password = load_credentials(credentials_path)
    info(f"Loaded Apple ID and password from private file {credentials_path} (values hidden)")

    if args.udid and not re.fullmatch(r"[0-9A-Fa-f-]{16,64}", args.udid):
        raise InstallerError(f"Invalid UDID: {args.udid!r}")
    use_local_anisette = args.anisette_server.lower() == "local"
    if not use_local_anisette and not re.match(r"^https?://", args.anisette_server):
        raise InstallerError(f"Invalid anisette server URL: {args.anisette_server}")

    arch = host_arch()
    cache = cache_root()
    splice_cli = ensure_splice_cli(args, arch, cache)
    netmuxd = ensure_netmuxd(args, arch, cache)
    shim_dir, shim_so = ensure_libsecret_shim(cache)

    runtime = runtime_dir()
    ca_bundle = build_ca_bundle(runtime)
    config_dir = state_dir() / "sideloader"
    config_dir.mkdir(parents=True, exist_ok=True, mode=0o700)
    os.chmod(config_dir, 0o700)

    twofa_fifo: Path | None = None
    if args.twofa_fifo:
        twofa_fifo = Path(args.twofa_fifo).expanduser()
        try:
            st = os.lstat(twofa_fifo)
        except OSError as exc:
            raise InstallerError(f"Cannot access 2FA FIFO {twofa_fifo}: {exc.strerror}") from exc
        if not stat.S_ISFIFO(st.st_mode) or st.st_uid != os.getuid():
            raise InstallerError(f"2FA input must be a FIFO owned by you: {twofa_fifo}")
        if stat.S_IMODE(st.st_mode) & 0o077:
            raise InstallerError(f"2FA FIFO {twofa_fifo} must be private (chmod 600)")

    manager = NetmuxdManager(runtime, netmuxd, Path(args.lockdown_dir).expanduser())
    devices = manager.ensure_started(args.wait)
    if not args.udid:
        if len(devices) == 1:
            args.udid = next(iter(devices))
        else:
            listing = ", ".join(sorted(devices)) or "(none)"
            raise InstallerError(
                f"No --udid given and {len(devices)} device(s) visible ({listing}); "
                "pass --udid to select one."
            )
    if args.udid not in devices:
        listing = ", ".join(sorted(devices)) or "(none)"
        raise InstallerError(
            f"UDID {args.udid} is not visible over Wi-Fi through netmuxd. "
            f"Network device(s) seen: {listing}. Use --udid to select a listed device."
        )
    info(f"Network device ready over Wi-Fi: {args.udid}")

    cmd = [
        str(splice_cli),
        "--no-color",
        "--log-level",
        args.splice_log_level,
    ]
    if not use_local_anisette:
        cmd += ["--anisette-server", args.anisette_server]
    cmd += [
        "install",
        "-i",
        "--wifi",
        "--udid",
        args.udid,
    ]
    if args.team:
        cmd += ["--team", args.team]
    if args.singlethread:
        cmd.append("--singlethread")
    cmd.append(str(ipa_path))

    env = os.environ.copy()
    env["SIDELOADER_CONFIG_DIR"] = str(config_dir)
    env["USBMUXD_SOCKET_ADDRESS"] = manager.socket_address()
    env["SSL_CERT_FILE"] = str(ca_bundle)
    env["NO_COLOR"] = "1"
    env["LC_ALL"] = "C.UTF-8"
    existing_ld_path = env.get("LD_LIBRARY_PATH", "")
    env["LD_LIBRARY_PATH"] = str(shim_dir) + ((":" + existing_ld_path) if existing_ld_path else "")
    existing_preload = env.get("LD_PRELOAD", "")
    env["LD_PRELOAD"] = str(shim_so) + ((":" + existing_preload) if existing_preload else "")

    info(f"Signing locally and installing over Wi-Fi with Splice CLI v{SPLICE_VERSION}...")
    info(f"Anisette server: {'local (built-in emulation)' if use_local_anisette else args.anisette_server}")
    rc = 1
    try:
        rc = run_splice(cmd, env, apple_id, password, twofa_fifo)
    except UserAbort:
        note("\nInstall aborted.")
        return 130
    finally:
        scrub_state_identifier(config_dir, apple_id)

    if rc == 0:
        info("Install finished successfully.")
    else:
        print(
            f"\n[0x1break-install] Splice failed (exit {rc}). If the error mentions TLS/anisette, "
            "retry with --anisette-server <url> from the tested list; otherwise check the "
            "messages above and the iPhone's Wi-Fi/trust pairing.",
            file=sys.stderr,
            flush=True,
        )
    return rc


if __name__ == "__main__":
    try:
        raise SystemExit(main(sys.argv[1:]))
    except InstallerError as exc:
        print(f"[0x1break-install] ERROR: {exc}", file=sys.stderr)
        raise SystemExit(1)
    except KeyboardInterrupt:
        print("\n[0x1break-install] Aborted.", file=sys.stderr)
        raise SystemExit(130)
