#!/usr/bin/env python3
"""Autonomous build, Wi-Fi install, relaunch, and remote-check driver for 0x1Break.

The driver chains the existing pieces into one unattended loop:

  1. optional Theos rebuild and IPA packaging (``--build``)
  2. local signing + Wi-Fi installation through ``tools/0x1break-install.py``
  3. launch/relaunch through pymobiledevice3's DVT process control over an
     in-process userspace RSD tunnel (no reboot or manual reopen required)
  4. wait for the app's TCP control server and verify the running version
  5. optional sequential remote checks through ``tools/0x1break-ctl.py``

The Apple ID and password remain in the private file used by
``tools/0x1break-install.py`` (``login.txt`` by default) and are never handled,
read, or printed by this driver.  Installation output still goes through the
installer's redacting PTY, and interactive 2FA stays available on stdin when
Apple asks for it.

Examples:
    ./tools/0x1break-deploy.py --build --host <iphone-ip> \\
        --checks sanity,live,stale,v33

    ./tools/0x1break-deploy.py --skip-install --host <iphone-ip> \\
        --checks sanity

    ./tools/0x1break-deploy.py --skip-install --skip-launch --checks v33=64
"""

from __future__ import annotations

import argparse
import hashlib
import importlib.util
import json
import os
import plistlib
import re
import shutil
import socket
import stat
import subprocess
import sys
import time
import zipfile
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parent.parent
INSTALLER = REPO_ROOT / "tools" / "0x1break-install.py"
CTL = REPO_ROOT / "tools" / "0x1break-ctl.py"
APP_DIR = REPO_ROOT / "exploit" / "0x1break"
RESOURCE_PLIST = APP_DIR / "Resources" / "Info.plist"
BUILD_DIR = REPO_ROOT / "build"
DEFAULT_UDID = (
    os.environ.get("OX1BREAK_UDID")
    or os.environ.get("ISRACE_UDID")
    or ""
)
DEFAULT_PORT = int(
    os.environ.get("OX1BREAK_PORT")
    or os.environ.get("ISRACE_PORT")
    or "23230"
)
DEFAULT_PMD3_SPEC = (
    os.environ.get("OX1BREAK_PYMOBILEDEVICE3_SPEC")
    or os.environ.get("ISRACE_PYMOBILEDEVICE3_SPEC")
    or "pymobiledevice3==11.78.1"
)


class DeployError(RuntimeError):
    pass


def info(message: str) -> None:
    print(f"[0x1break-deploy] {message}", flush=True)


def warn(message: str) -> None:
    print(f"[0x1break-deploy] warning: {message}", file=sys.stderr, flush=True)


def sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def _prefer_legacy_dir(parent: Path, new_name: str, legacy_name: str) -> Path:
    """Match the installer's legacy-state fallback so tooling shares its files."""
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
        return _prefer_legacy_dir(Path(xdg_runtime), "0x1break-installer", "israce-installer")
    return _prefer_legacy_dir(Path("/tmp"), f"0x1break-installer-{os.getuid()}",
                              f"israce-installer-{os.getuid()}")


def netmuxd_socket() -> Path:
    return runtime_dir() / "netmuxd.sock"


def read_version_from_plist(path: Path) -> dict[str, str]:
    with path.open("rb") as f:
        plist = plistlib.load(f)
    return {
        "version": str(plist.get("CFBundleShortVersionString", "")),
        "build": str(plist.get("CFBundleVersion", "")),
        "bundle_id": str(plist.get("CFBundleIdentifier", "")),
    }


def read_version_from_ipa(ipa: Path) -> dict[str, str]:
    try:
        with zipfile.ZipFile(ipa) as zf:
            names = [
                n
                for n in zf.namelist()
                if n.startswith("Payload/") and n.endswith(".app/Info.plist")
            ]
            if not names:
                raise DeployError(f"{ipa} does not contain Payload/*.app/Info.plist")
            with zf.open(names[0]) as f:
                plist = plistlib.load(f)
    except (OSError, zipfile.BadZipFile, plistlib.InvalidFileException) as exc:
        raise DeployError(f"cannot read {ipa}: {exc}") from exc
    result = {
        "version": str(plist.get("CFBundleShortVersionString", "")),
        "build": str(plist.get("CFBundleVersion", "")),
        "bundle_id": str(plist.get("CFBundleIdentifier", "")),
    }
    if not result["version"] or not result["bundle_id"]:
        raise DeployError(f"{ipa} has no CFBundleShortVersionString/CFBundleIdentifier")
    return result


def latest_ipa() -> Path:
    candidates = list(BUILD_DIR.glob("0x1Break-*.ipa"))
    if not candidates:
        raise DeployError(f"No 0x1Break-*.ipa found in {BUILD_DIR}; run with --build or pass --ipa")

    def version_key(path: Path) -> tuple[int, ...]:
        match = re.fullmatch(r"0x1Break-(\d+(?:\.\d+)*)\.ipa", path.name)
        if not match:
            return ()
        return tuple(int(part) for part in match.group(1).split("."))

    candidates = [p for p in candidates if version_key(p)]
    if not candidates:
        raise DeployError(f"No versioned 0x1Break-X.Y.ipa found in {BUILD_DIR}")
    return max(candidates, key=version_key)


def build_and_package() -> Path:
    """Run the Theos build and package build/0x1Break-<version>.ipa."""
    meta = read_version_from_plist(RESOURCE_PLIST)
    theos = os.environ.get("THEOS")
    if not theos:
        candidate = Path.home() / "theos"
        if candidate.is_dir():
            theos = str(candidate)
    env = os.environ.copy()
    if theos:
        env["THEOS"] = theos
        env["PATH"] = f"{theos}/bin:" + env.get("PATH", "")
    info(f"Building 0x1Break {meta['version']} (build {meta['build']}) with Theos...")
    proc = subprocess.run(["make"], cwd=APP_DIR, env=env)
    if proc.returncode != 0:
        raise DeployError(f"Theos make failed with exit code {proc.returncode}")

    built_app = APP_DIR / ".theos" / "obj" / "debug" / "0x1Break.app"
    if not built_app.is_dir():
        raise DeployError(f"Built app not found: {built_app}")
    stage = BUILD_DIR / "ipa_stage"
    if stage.exists():
        shutil.rmtree(stage)
    payload = stage / "Payload"
    payload.mkdir(parents=True)
    shutil.copytree(built_app, payload / "0x1Break.app")

    ipa = BUILD_DIR / f"0x1Break-{meta['version']}.ipa"
    if ipa.exists():
        ipa.unlink()
    zip_bin = shutil.which("zip")
    if not zip_bin:
        raise DeployError("`zip` is required to package the IPA")
    proc = subprocess.run(
        [zip_bin, "-qry", f"../{ipa.name}", "Payload"], cwd=stage
    )
    if proc.returncode != 0:
        raise DeployError("zip failed while packaging IPA")
    info(f"Packaged {ipa.relative_to(REPO_ROOT)} ({ipa.stat().st_size:,} bytes, sha256 {sha256_file(ipa)})")
    return ipa


def resolve_pymobiledevice3(explicit: str | None) -> Path:
    if explicit:
        path = Path(explicit).expanduser()
        if not path.is_file():
            raise DeployError(f"pymobiledevice3 not found: {path}")
        return path
    env_path = os.environ.get("OX1BREAK_PYMOBILEDEVICE3") or os.environ.get("ISRACE_PYMOBILEDEVICE3")
    if env_path:
        path = Path(env_path).expanduser()
        if not path.is_file():
            raise DeployError(f"OX1BREAK_PYMOBILEDEVICE3/ISRACE_PYMOBILEDEVICE3 not found: {path}")
        return path

    cache = cache_root()
    venv = cache / "pymobiledevice3-venv"
    exe = venv / "bin" / "pymobiledevice3"
    if exe.is_file():
        return exe

    spec = DEFAULT_PMD3_SPEC
    info(f"Bootstrapping pymobiledevice3 ({spec}) in {venv}...")
    uv = shutil.which("uv")
    if not uv:
        candidate = Path.home() / ".local" / "bin" / "uv"
        if candidate.is_file():
            uv = str(candidate)
    logs: list[str] = []
    try:
        if uv:
            steps = [
                [uv, "venv", "--python", "3.12", str(venv)],
                [uv, "pip", "install", "--python", str(venv / "bin" / "python"), spec],
            ]
        else:
            steps = [
                [sys.executable, "-m", "venv", str(venv)],
                [str(venv / "bin" / "pip"), "install", spec],
            ]
        for cmd in steps:
            proc = subprocess.run(cmd, capture_output=True, text=True)
            logs.append(proc.stdout + proc.stderr)
            if proc.returncode != 0:
                tail = "\n".join("\n".join(logs).splitlines()[-20:])
                raise DeployError(f"pymobiledevice3 bootstrap failed:\n{tail}")
    except OSError as exc:
        raise DeployError(f"pymobiledevice3 bootstrap failed: {exc}") from exc
    if not exe.is_file():
        raise DeployError(f"pymobiledevice3 bootstrap did not produce {exe}")
    return exe


def runner_env(sock: Path) -> dict[str, str]:
    env = os.environ.copy()
    env["USBMUXD_SOCKET_ADDRESS"] = str(sock)
    return env


def run_checked(cmd: list[str], *, env: dict[str, str] | None = None,
                timeout: float = 90.0, what: str = "") -> subprocess.CompletedProcess[str]:
    try:
        proc = subprocess.run(cmd, env=env, capture_output=True, text=True, timeout=timeout)
    except subprocess.TimeoutExpired as exc:
        raise DeployError(f"{what or cmd[0]} timed out after {timeout:.0f}s") from exc
    except OSError as exc:
        raise DeployError(f"failed to run {cmd[0]}: {exc}") from exc
    if proc.returncode != 0:
        output = (proc.stdout + proc.stderr).strip()
        tail = "\n".join(output.splitlines()[-20:])
        raise DeployError(f"{what or cmd[0]} failed (exit {proc.returncode}):\n{tail}")
    return proc


def list_devices(pmd3: Path, sock: Path) -> list[dict]:
    proc = run_checked(
        [str(pmd3), "--no-color", "usbmux", "list"],
        env=runner_env(sock),
        timeout=20,
        what="usbmux list",
    )
    try:
        devices = json.loads(proc.stdout)
    except json.JSONDecodeError as exc:
        raise DeployError(f"could not parse usbmux list output: {exc}") from exc
    if not isinstance(devices, list):
        raise DeployError("unexpected usbmux list output")
    return devices


def choose_device(pmd3: Path, sock: Path, requested: str | None) -> str:
    if requested:
        # Let the subsequent device-specific command verify reachability; this
        # avoids an extra usbmux round-trip that can race Wi-Fi discovery.
        return requested
    deadline = time.monotonic() + 15.0
    last_error: Exception | None = None
    while time.monotonic() < deadline:
        try:
            devices = list_devices(pmd3, sock)
        except DeployError as exc:
            last_error = exc
            time.sleep(0.5)
            continue
        if len(devices) == 1:
            dev = devices[0]
            return str(dev.get("UniqueDeviceID") or dev.get("Identifier") or "")
        if len(devices) > 1:
            listing = ", ".join(
                str(d.get("UniqueDeviceID") or d.get("Identifier") or "?") for d in devices
            )
            raise DeployError(f"multiple devices visible ({listing}); pass --udid")
        time.sleep(0.5)
    if last_error:
        raise DeployError(f"could not list devices: {last_error}")
    raise DeployError("no device visible through netmuxd")


def find_break_app(pmd3: Path, sock: Path, udid: str, base_bundle: str) -> tuple[str, str]:
    last_error: Exception | None = None
    proc: subprocess.CompletedProcess[str] | None = None
    for _ in range(3):
        try:
            proc = run_checked(
                [
                    str(pmd3), "--no-color", "apps", "list",
                    "--udid", udid, "--usbmux", str(sock),
                ],
                env=runner_env(sock),
                timeout=30,
                what="apps list",
            )
            break
        except DeployError as exc:
            last_error = exc
            time.sleep(0.5)
    if proc is None:
        raise last_error or DeployError("apps list failed")
    text = proc.stdout
    start = text.find("{")
    if start < 0:
        raise DeployError("apps list did not return a JSON object")
    try:
        apps, _ = json.JSONDecoder().raw_decode(text[start:])
    except json.JSONDecodeError as exc:
        raise DeployError(f"could not parse apps list JSON: {exc}") from exc
    if not isinstance(apps, dict):
        raise DeployError("unexpected apps list structure")
    candidates: list[tuple[str, dict]] = []
    exact = apps.get(base_bundle)
    if isinstance(exact, dict):
        candidates.append((base_bundle, exact))
    for key, value in apps.items():
        if key != base_bundle and key.startswith(base_bundle + ".") and isinstance(value, dict):
            candidates.append((key, value))
    if not candidates:
        raise DeployError(
            f"installed app not found (looked for {base_bundle} or {base_bundle}.*)"
        )
    # Prefer the team-suffixed install when Splice renamed the bundle, else exact.
    candidates.sort(key=lambda item: (item[0] != base_bundle and "0x1Break" not in str(item[1].get("CFBundleDisplayName", "")), len(item[0])))
    bundle_id, meta = candidates[0]
    version = str(meta.get("CFBundleShortVersionString", "") or "")
    return bundle_id, version


def launch_break(pmd3: Path, sock: Path, udid: str, bundle_id: str) -> None:
    cmd = [
        str(pmd3), "--no-color", "developer", "dvt", "launch",
        "--udid", udid, "--usbmux", str(sock), "--userspace", bundle_id,
    ]
    proc = run_checked(cmd, env=runner_env(sock), timeout=90, what="DVT launch")
    output = (proc.stdout + proc.stderr).strip()
    if output:
        info(output.replace("\n", " | "))


def load_ctl_module():
    spec = importlib.util.spec_from_file_location("ox1break_ctl", CTL)
    if spec is None or spec.loader is None:
        raise DeployError(f"could not load {CTL}")
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def discover_host(port: int, timeout: float) -> tuple[str, int]:
    ctl = load_ctl_module()
    found = ctl.discover(timeout)
    if not found:
        raise DeployError("no 0x1Break control service found; pass --host <iphone-ip>")
    host, found_port = found
    return host, found_port or port


def ping_version(host: str, port: int, timeout: float = 2.0) -> str:
    with socket.create_connection((host, port), timeout=timeout) as sock:
        sock.settimeout(timeout)
        sock.sendall(b"PING\n")
        data = b""
        while b"\n" not in data and len(data) < 4096:
            chunk = sock.recv(1024)
            if not chunk:
                break
            data += chunk
    line = data.splitlines()[0].decode("utf-8", "replace").strip() if data else ""
    match = re.match(r"OK PONG version=(\S+)", line)
    if not match:
        raise DeployError(f"unexpected PING response from {host}:{port}: {line!r}")
    return match.group(1)


def wait_for_control(host: str, port: int, expected: str, timeout: float) -> str:
    deadline = time.monotonic() + timeout
    last: str | None = None
    while time.monotonic() < deadline:
        try:
            version = ping_version(host, port)
            if not expected or version == expected:
                return version
            last = f"control server reports version {version}, waiting for {expected}"
        except (OSError, DeployError) as exc:
            last = str(exc)
        time.sleep(0.4)
    raise DeployError(f"0x1Break control server did not become ready at {host}:{port}: {last}")


def parse_checks(spec: str) -> list[tuple[str, int | None]]:
    checks: list[tuple[str, int | None]] = []
    for token in (part.strip() for part in spec.split(",")):
        if not token:
            continue
        if "=" in token:
            name, arg_text = token.split("=", 1)
            try:
                arg = int(arg_text)
            except ValueError as exc:
                raise DeployError(f"invalid check argument in {token!r}") from exc
        else:
            name, arg = token, None
        if not re.fullmatch(r"[a-z0-9_-]+", name):
            raise DeployError(f"invalid check name {name!r}")
        checks.append((name, arg))
    return checks


def run_checks(checks: list[tuple[str, int | None]], host: str, port: int,
               run_timeout: float) -> list[tuple[str, int, float]]:
    results: list[tuple[str, int, float]] = []
    for name, arg in checks:
        token = f"{name}={arg}" if arg is not None else name
        cmd = [
            sys.executable, str(CTL),
            "--host", host,
            "--port", str(port),
            "--run-timeout", str(run_timeout),
            "run", name,
        ]
        if arg is not None:
            cmd.append(str(arg))
        info(f"Running remote check {token}...")
        started = time.monotonic()
        try:
            proc = subprocess.run(cmd, timeout=run_timeout + 30)
            rc = proc.returncode
        except subprocess.TimeoutExpired:
            rc = 124
            warn(f"check {token} timed out")
        elapsed = time.monotonic() - started
        results.append((token, rc, elapsed))
        info(f"Check {token} finished rc={rc} in {elapsed:.2f}s")
        if rc != 0:
            break
    return results


def parse_args(argv: list[str]) -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description=(
            "Build, sign, install over Wi-Fi, relaunch 0x1Break without manual "
            "interaction, and optionally run remote checks."
        ),
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog=(
            "Examples:\n"
            "  ./tools/0x1break-deploy.py --build --host <iphone-ip> --checks sanity,live,stale,v33\n"
            "  ./tools/0x1break-deploy.py --skip-install --host <iphone-ip> --checks v33=64\n"
            "  ./tools/0x1break-deploy.py --skip-install --skip-launch --checks sanity\n\n"
            "Credentials are read only by tools/0x1break-install.py from login.txt "
            "(or --credentials) and are never touched by this wrapper."
        ),
    )
    parser.add_argument("--ipa", help="IPA to deploy (default: newest build/0x1Break-*.ipa)")
    parser.add_argument("--build", action="store_true", help="rebuild with Theos and repackage the IPA first")
    parser.add_argument("--credentials", help="passed to 0x1break-install.py (default: login.txt)")
    parser.add_argument("--udid", default=DEFAULT_UDID, help="device UDID (default: $OX1BREAK_UDID or auto-discover)")
    parser.add_argument("--host", default=os.environ.get("OX1BREAK_HOST"), help="iPhone IP/hostname for the control server (default: $OX1BREAK_HOST or Bonjour)")
    parser.add_argument("--port", type=int, default=DEFAULT_PORT, help=f"control port (default: {DEFAULT_PORT})")
    parser.add_argument("--team", help="passed to 0x1break-install.py (skips team picker)")
    parser.add_argument("--anisette-server", help="passed to 0x1break-install.py")
    parser.add_argument("--twofa-fifo", help="passed to 0x1break-install.py for non-interactive 2FA")
    parser.add_argument("--singlethread", action="store_true", help="passed to 0x1break-install.py")
    parser.add_argument("--pymobiledevice3", help="use a specific pymobiledevice3 binary")
    parser.add_argument("--skip-install", action="store_true", help="do not install/resign; relaunch what is already on the device")
    parser.add_argument("--skip-launch", action="store_true", help="do not launch/relaunch the app")
    parser.add_argument("--checks", default="", help="comma-separated checks to run after relaunch, e.g. sanity,live,stale,v33=64")
    parser.add_argument("--run-timeout", type=float, default=600.0, help="per-check timeout passed to 0x1break-ctl.py (default: 600)")
    parser.add_argument("--wait", type=float, default=30.0, help="seconds to wait for the control server after launch (default: 30)")
    return parser.parse_args(argv)


def main(argv: list[str]) -> int:
    args = parse_args(argv)
    t0 = time.monotonic()
    checks = parse_checks(args.checks)

    ipa: Path | None = None
    ipa_meta: dict[str, str] | None = None
    if args.build:
        ipa = build_and_package()
    elif args.ipa:
        ipa = Path(args.ipa).expanduser().resolve()
    if ipa is not None:
        if not ipa.is_file():
            raise DeployError(f"IPA not found: {ipa}")
        ipa_meta = read_version_from_ipa(ipa)
        info(
            f"IPA: {ipa.name} — 0x1Break {ipa_meta['version']} (build {ipa_meta['build']}), "
            f"{ipa_meta['bundle_id']}, {ipa.stat().st_size:,} bytes, sha256 {sha256_file(ipa)}"
        )

    if not args.skip_install:
        if ipa is None:
            ipa = latest_ipa()
            ipa_meta = read_version_from_ipa(ipa)
        info(f"Installing {ipa.name} over Wi-Fi through tools/0x1break-install.py...")
        cmd = [sys.executable, str(INSTALLER), str(ipa)]
        if args.udid:
            cmd += ["--udid", args.udid]
        if args.credentials:
            cmd += ["--credentials", args.credentials]
        if args.team:
            cmd += ["--team", args.team]
        if args.anisette_server:
            cmd += ["--anisette-server", args.anisette_server]
        if args.twofa_fifo:
            cmd += ["--twofa-fifo", args.twofa_fifo]
        if args.singlethread:
            cmd.append("--singlethread")
        rc = subprocess.run(cmd).returncode
        if rc != 0:
            raise DeployError(f"0x1break-install.py failed with exit code {rc}")
        info("Install finished.")
    elif ipa is None:
        # Needed to know which bundle/version to look for after relaunch.
        try:
            ipa = latest_ipa()
        except DeployError:
            ipa = None
        if ipa is not None:
            ipa_meta = read_version_from_ipa(ipa)

    sock = netmuxd_socket()
    if not sock.exists():
        raise DeployError(
            f"netmuxd socket not found: {sock}; run tools/0x1break-install.py once "
            "or omit --skip-install so the installer starts netmuxd"
        )

    pmd3 = resolve_pymobiledevice3(args.pymobiledevice3)
    udid = choose_device(pmd3, sock, args.udid or None)
    info(f"Device: {udid} via {sock}")

    base_bundle = ipa_meta["bundle_id"] if ipa_meta else "com.nottelling.israce"
    bundle_id, installed_version = find_break_app(pmd3, sock, udid, base_bundle)
    info(f"Installed bundle: {bundle_id} version={installed_version or '?'}")
    if (
        not args.skip_install
        and ipa_meta is not None
        and installed_version
        and installed_version != ipa_meta["version"]
    ):
        raise DeployError(
            f"installed version {installed_version} does not match IPA version {ipa_meta['version']}"
        )

    launched = False
    if not args.skip_launch:
        info("Launching/relaunching 0x1Break via pymobiledevice3 DVT...")
        launch_break(pmd3, sock, udid, bundle_id)
        launched = True

    host: str
    port = args.port
    if args.host:
        host = args.host
    elif not args.skip_launch:
        # Relaunch verification needs the control endpoint; discover via Bonjour.
        host, port = discover_host(port, 4.0)
    else:
        host = ""

    control_version = ""
    if not args.skip_launch:
        if not host:
            raise DeployError("control host unknown; pass --host <iphone-ip>")
        expected = installed_version or (ipa_meta["version"] if ipa_meta else "")
        control_version = wait_for_control(host, port, expected, args.wait)
        info(f"Control server ready at {host}:{port} version={control_version}")

    check_results: list[tuple[str, int, float]] = []
    if checks:
        if not host:
            if args.skip_launch:
                host = args.host or ""
            if not host:
                host, port = discover_host(port, 4.0)
        check_results = run_checks(checks, host, port, args.run_timeout)

    failed = [(token, rc) for token, rc, _ in check_results if rc != 0]
    info(
        f"Done in {time.monotonic() - t0:.1f}s: bundle={bundle_id} "
        f"version={control_version or installed_version or '?'} "
        f"launched={'yes' if launched else 'no'} checks={len(check_results)}"
    )
    if failed:
        info("FAILED checks: " + ", ".join(f"{name}(rc={rc})" for name, rc in failed))
        return 1
    info("DEPLOY OK")
    return 0


if __name__ == "__main__":
    try:
        raise SystemExit(main(sys.argv[1:]))
    except DeployError as exc:
        print(f"[0x1break-deploy] error: {exc}", file=sys.stderr)
        raise SystemExit(1)
    except KeyboardInterrupt:
        raise SystemExit(130)
