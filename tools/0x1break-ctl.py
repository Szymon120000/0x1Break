#!/usr/bin/env python3
"""Remote control and log client for 0x1Break.

The app listens on TCP port 23230 while it is open in the foreground and
advertises ``_0x1break._tcp`` over Bonjour.  This client can run any of the
built-in checks and stream the app's log back to the workstation without
manual copy/paste.

Examples:
    ./tools/0x1break-ctl.py --host <iphone-ip> info
    ./tools/0x1break-ctl.py --host <iphone-ip> run sanity
    ./tools/0x1break-ctl.py --host <iphone-ip> run live
    ./tools/0x1break-ctl.py --host <iphone-ip> run stale
    ./tools/0x1break-ctl.py --host <iphone-ip> run v33 32
    ./tools/0x1break-ctl.py --host <iphone-ip> log --tail 2000

Without --host the client tries Bonjour/avahi discovery of _0x1break._tcp
(falling back to legacy _israce._tcp) and then $OX1BREAK_HOST (or $ISRACE_HOST).
"""

from __future__ import annotations

import argparse
import os
import re
import shutil
import socket
import subprocess
import sys
import time

DEFAULT_PORT = 23230
LOG_CHUNK = 262144


class CtlError(RuntimeError):
    pass


def log_size_from(host: str, port: int, timeout: float) -> int:
    return int(info(host, port, timeout).get("log_size", "0"))


def discover(timeout: float = 4.0) -> tuple[str, int] | None:
    """Resolve the first advertised _0x1break._tcp (or legacy _israce._tcp) service."""
    exe = shutil.which("avahi-browse")
    if not exe:
        return None
    for service in ("_0x1break._tcp", "_israce._tcp"):
        try:
            proc = subprocess.run(
                [exe, "-rt", service],
                capture_output=True,
                text=True,
                timeout=timeout,
            )
        except (OSError, subprocess.SubprocessError):
            continue
        records: list[dict[str, str]] = []
        cur: dict[str, str] = {}
        for raw in proc.stdout.splitlines():
            line = raw.strip()
            if line.startswith("="):
                if cur:
                    records.append(cur)
                cur = {}
                continue
            m = re.match(r"address = \[([^\]]+)\]", line)
            if m:
                cur["address"] = m.group(1)
                continue
            m = re.match(r"port = \[([^\]]+)\]", line)
            if m:
                cur["port"] = m.group(1)
                continue
            m = re.match(r"hostname = \[([^\]]+)\]", line)
            if m:
                cur["hostname"] = m.group(1)
        if cur:
            records.append(cur)
        if not records:
            continue
        # Prefer IPv4 when both A and AAAA records were returned.
        records.sort(key=lambda r: 1 if ":" in r.get("address", "") else 0)
        for rec in records:
            addr = rec.get("address")
            if not addr:
                continue
            try:
                port = int(rec.get("port", DEFAULT_PORT))
            except ValueError:
                port = DEFAULT_PORT
            return addr, port
    return None


def resolve_target(args: argparse.Namespace) -> tuple[str, int]:
    host = args.host or os.environ.get("OX1BREAK_HOST") or os.environ.get("ISRACE_HOST")
    port = args.port or int(
        os.environ.get("OX1BREAK_PORT") or os.environ.get("ISRACE_PORT") or DEFAULT_PORT
    )
    if host:
        return host, port
    found = discover()
    if found:
        return found
    raise CtlError(
        "no 0x1Break control server found; pass --host <iphone-ip> or set OX1BREAK_HOST"
    )


def open_socket(host: str, port: int, timeout: float, retries: int = 0) -> socket.socket:
    last: OSError | None = None
    for attempt in range(retries + 1):
        try:
            return socket.create_connection((host, port), timeout=timeout)
        except OSError as exc:
            last = exc
            if attempt < retries:
                time.sleep(0.4)
    raise CtlError(f"cannot connect to 0x1Break at {host}:{port}: {last}")


def read_all(sock: socket.socket) -> bytes:
    chunks: list[bytes] = []
    while True:
        try:
            data = sock.recv(65536)
        except socket.timeout as exc:
            raise CtlError("timed out reading response") from exc
        if not data:
            break
        chunks.append(data)
    return b"".join(chunks)


def request_text(
    cmd: str,
    host: str,
    port: int,
    timeout: float = 10.0,
    retries: int = 0,
) -> str:
    sock = open_socket(host, port, timeout, retries)
    try:
        sock.sendall(cmd.encode("utf-8") + b"\n")
        sock.shutdown(socket.SHUT_WR)
        raw = read_all(sock)
    finally:
        sock.close()
    return raw.decode("utf-8", "replace")


def request_log(
    offset: int,
    max_bytes: int,
    host: str,
    port: int,
    timeout: float = 15.0,
    retries: int = 0,
) -> tuple[dict[str, int], bytes]:
    sock = open_socket(host, port, timeout, retries)
    try:
        sock.sendall(f"LOG {offset} {max_bytes}\n".encode("ascii"))
        sock.shutdown(socket.SHUT_WR)
        header = bytearray()
        while b"\n" not in header:
            chunk = sock.recv(4096)
            if not chunk:
                break
            header.extend(chunk)
        line, sep, rest = bytes(header).partition(b"\n")
        text = line.decode("utf-8", "replace")
        if not text.startswith("OK LOG "):
            raw = rest + read_all(sock)
            raise CtlError(f"log request failed: {(text + ' ' + raw.decode('utf-8', 'replace')).strip()}")
        fields: dict[str, int] = {}
        for token in text.split()[2:]:
            if "=" in token:
                key, value = token.split("=", 1)
                fields[key] = int(value)
        length = fields.get("len", 0)
        data = bytearray(rest)
        while len(data) < length:
            try:
                chunk = sock.recv(min(65536, length - len(data)))
            except socket.timeout as exc:
                raise CtlError("timed out reading log payload") from exc
            if not chunk:
                break
            data.extend(chunk)
        if len(data) != length:
            raise CtlError(f"short log payload: got {len(data)} of {length} bytes")
        return fields, bytes(data)
    finally:
        sock.close()


def parse_info(raw: str) -> dict[str, str]:
    lines = raw.splitlines()
    if not lines or not lines[0].startswith("OK INFO"):
        raise CtlError(f"unexpected INFO response: {raw.strip()}")
    out: dict[str, str] = {}
    for line in lines[1:]:
        if line == "END":
            break
        if "=" in line:
            key, value = line.split("=", 1)
            out[key] = value
    return out


def info(host: str, port: int, timeout: float, retries: int = 0) -> dict[str, str]:
    return parse_info(request_text("INFO", host, port, timeout, retries))


def status(host: str, port: int, timeout: float = 5.0) -> dict[str, str]:
    raw = request_text("STATUS", host, port, timeout).strip()
    if not raw.startswith("OK STATUS "):
        raise CtlError(f"unexpected STATUS response: {raw}")
    out: dict[str, str] = {}
    for token in raw.split()[2:]:
        if "=" in token:
            key, value = token.split("=", 1)
            out[key] = value
    return out


def write_bytes(data: bytes) -> None:
    if not data:
        return
    sys.stdout.buffer.write(data)
    sys.stdout.buffer.flush()


def drain_log(
    offset: int,
    host: str,
    port: int,
    *,
    limit: int = 0,
    timeout: float = 15.0,
    retries: int = 0,
) -> tuple[int, int]:
    """Fetch and print all currently available log bytes from offset onward.

    Returns (new_offset, total_size).  limit==0 means no client-side limit.
    """
    written = 0
    total = offset
    while True:
        want = LOG_CHUNK
        if limit > 0:
            remaining = limit - written
            if remaining <= 0:
                break
            want = min(want, remaining)
        fields, data = request_log(offset, want, host, port, timeout, retries)
        total = fields.get("total", total)
        if not data:
            break
        write_bytes(data)
        offset += len(data)
        written += len(data)
        if len(data) < want:
            break
    return offset, total


def cmd_ping(args: argparse.Namespace, host: str, port: int) -> int:
    sys.stdout.write(request_text("PING", host, port, args.timeout, args.retries))
    return 0


def cmd_info(args: argparse.Namespace, host: str, port: int) -> int:
    data = info(host, port, args.timeout, args.retries)
    for key in ("version", "port", "ips", "log", "log_size", "busy", "running", "elapsed_ms", "bonjour"):
        if key in data:
            print(f"{key}={data[key]}")
    return 0


def cmd_status(args: argparse.Namespace, host: str, port: int) -> int:
    sys.stdout.write(request_text("STATUS", host, port, args.timeout, args.retries))
    return 0


def cmd_run(args: argparse.Namespace, host: str, port: int) -> int:
    initial = info(host, port, args.timeout, args.retries)
    offset = int(initial.get("log_size", "0"))
    if initial.get("busy") == "1":
        print(
            f"[0x1break-ctl] run already active: {initial.get('running', '?')} "
            f"({initial.get('elapsed_ms', '?')} ms); not starting another",
            file=sys.stderr,
        )
        return 1
    command = f"RUN {args.name}"
    if args.arg is not None:
        command += f" {args.arg}"
    if getattr(args, "profile", None):
        command += f" {args.profile}"
    resp = request_text(command, host, port, args.timeout, args.retries).strip()
    if not resp.startswith("OK STARTED"):
        print(f"[0x1break-ctl] {resp}", file=sys.stderr)
        return 1
    print(f"[0x1break-ctl] {resp}", file=sys.stderr, flush=True)

    started = time.monotonic()
    deadline = started + args.run_timeout
    idle_seen = False
    while time.monotonic() < deadline:
        offset, _ = drain_log(offset, host, port, timeout=min(15.0, args.timeout), retries=args.retries)
        st = status(host, port, min(5.0, args.timeout))
        if st.get("busy") != "1":
            idle_seen = True
            # Drain anything written between the log fetch and status check.
            offset, total = drain_log(
                offset, host, port, timeout=min(15.0, args.timeout), retries=args.retries
            )
            if offset < total:
                continue
            break
        time.sleep(args.interval)
    if not idle_seen:
        print(f"[0x1break-ctl] timed out after {args.run_timeout:.0f}s waiting for {args.name}", file=sys.stderr)
        return 2
    elapsed = time.monotonic() - started
    print(f"[0x1break-ctl] {args.name} finished after {elapsed:.2f}s (log offset={offset})", file=sys.stderr)
    return 0


def cmd_log(args: argparse.Namespace, host: str, port: int) -> int:
    if args.tail is not None:
        inf = info(host, port, args.timeout, args.retries)
        size = int(inf.get("log_size", "0"))
        offset = max(0, size - args.tail)
        limit = args.tail
    else:
        offset = args.offset
        limit = args.max_bytes
    drain_log(offset, host, port, limit=limit, timeout=args.timeout, retries=args.retries)
    return 0


def cmd_watch(args: argparse.Namespace, host: str, port: int) -> int:
    if args.offset is not None:
        offset = args.offset
    else:
        offset = int(info(host, port, args.timeout, args.retries).get("log_size", "0"))
    print(f"[0x1break-ctl] following log from offset {offset} (Ctrl-C to stop)", file=sys.stderr)
    try:
        while True:
            offset, _ = drain_log(offset, host, port, timeout=args.timeout, retries=args.retries)
            time.sleep(args.interval)
    except KeyboardInterrupt:
        return 0


def cmd_raw(args: argparse.Namespace, host: str, port: int) -> int:
    sys.stdout.write(request_text(" ".join(args.words), host, port, args.timeout, args.retries))
    return 0


def cmd_probe(args: argparse.Namespace, host: str, port: int) -> int:
    cmd = "PROBE"
    if args.service:
        cmd += f" {args.service}"
    sys.stdout.write(request_text(cmd, host, port, args.timeout, args.retries))
    return 0


def cmd_services(args: argparse.Namespace, host: str, port: int) -> int:
    cmd = "SERVICES"
    if args.filter:
        cmd += f" {args.filter}"
    sys.stdout.write(request_text(cmd, host, port, args.timeout, args.retries))
    return 0


def cmd_script(args: argparse.Namespace, host: str, port: int) -> int:
    if args.file:
        with open(args.file, "r", encoding="utf-8") as f:
            text = f.read()
    else:
        text = sys.stdin.read()
    lines = text.splitlines()
    if args.clear:
        resp = request_text("SCRIPT CLEAR", host, port, args.timeout, args.retries).strip()
        if not resp.startswith("OK SCRIPT CLEAR"):
            raise CtlError(f"SCRIPT CLEAR failed: {resp}")
    uploaded = 0
    for lineno, line in enumerate(lines, 1):
        if not line.strip() or line.lstrip().startswith("#"):
            continue
        if any(ch in line for ch in ("\r", "\n")):
            raise CtlError(f"script line {lineno} contains a newline")
        raw = line.encode("utf-8")
        if len(raw) > 900:
            raise CtlError(
                f"script line {lineno} is {len(raw)} bytes; control lines are limited to 900 bytes"
            )
        resp = request_text(f"SCRIPT ADD {line}", host, port, args.timeout, args.retries).strip()
        if not resp.startswith("OK SCRIPT ADD"):
            raise CtlError(f"upload line {lineno} failed: {resp}")
        uploaded += 1
    print(f"[0x1break-ctl] uploaded {uploaded} script line(s)", file=sys.stderr, flush=True)
    if args.no_run:
        return 0
    run_args = argparse.Namespace(
        name="script",
        arg=None,
        profile=None,
        timeout=args.timeout,
        retries=args.retries,
        run_timeout=args.run_timeout,
        interval=args.script_interval,
    )
    return cmd_run(run_args, host, port)


def main(argv: list[str]) -> int:
    parser = argparse.ArgumentParser(description="0x1Break remote control/log client")
    parser.add_argument("-H", "--host", default=None, help="iPhone IPv4/hostname (default: Bonjour discover or $OX1BREAK_HOST / legacy $ISRACE_HOST)")
    parser.add_argument("-p", "--port", type=int, default=None, help=f"control port (default {DEFAULT_PORT})")
    parser.add_argument("--timeout", type=float, default=15.0, help="per-request network timeout in seconds (default 15)")
    parser.add_argument("--run-timeout", type=float, default=600.0, help="maximum seconds for 'run' to finish (default 600)")
    parser.add_argument("--retries", type=int, default=0, help="connection retries per request")
    sub = parser.add_subparsers(dest="command", required=True)

    sub.add_parser("ping", help="check connectivity")
    sub.add_parser("info", help="show server info and log size")
    sub.add_parser("status", help="show busy/running state")

    p_run = sub.add_parser("run", help="start a check and stream its log until idle")
    p_run.add_argument("name", help="sanity, live, stale, nosenders, nosenders-base, timing, sweep, hold, early, v33, ave, script, race, retain, preempt")
    p_run.add_argument("arg", nargs="?", type=int, default=None, help="optional integer argument (attempts/iterations)")
    p_run.add_argument("profile", nargs="?", default=None, help="optional profile string for 'run ave'")
    p_run.add_argument("--interval", type=float, default=0.15, help="poll interval in seconds")

    p_log = sub.add_parser("log", help="print log (all, from offset, or tail bytes)")
    p_log.add_argument("--offset", type=int, default=0, help="byte offset (default 0)")
    p_log.add_argument("--max-bytes", type=int, default=0, help="maximum bytes to print (0 = all)")
    p_log.add_argument("--tail", type=int, default=None, help="print the last N bytes instead")

    p_watch = sub.add_parser("watch", help="follow live log output until Ctrl-C")
    p_watch.add_argument("--offset", type=int, default=None, help="start byte offset (default current end)")
    p_watch.add_argument("--interval", type=float, default=0.25, help="poll interval in seconds")

    p_raw = sub.add_parser("raw", help="send a raw control command and print response")
    p_raw.add_argument("words", nargs="+")

    p_probe = sub.add_parser("probe", help="probe IOServiceOpen for an IOKit service (default AppleAVE2)")
    p_probe.add_argument("service", nargs="?", default=None)

    p_services = sub.add_parser("services", help="list IOKit services matching a substring")
    p_services.add_argument("filter", nargs="?", default=None)

    p_script = sub.add_parser("script", help="upload a lab script and run it with streaming logs")
    p_script.add_argument("file", nargs="?", default=None, help="script file (default stdin)")
    p_script.add_argument("--no-run", action="store_true", help="upload only; do not run")
    p_script.add_argument("--no-clear", dest="clear", action="store_false", help="append to the existing script instead of clearing it")
    p_script.add_argument("--interval", dest="script_interval", type=float, default=0.15, help="poll interval in seconds")

    args = parser.parse_args(argv)
    if args.timeout <= 0:
        parser.error("--timeout must be positive")
    try:
        host, port = resolve_target(args)
        handlers = {
            "ping": cmd_ping,
            "info": cmd_info,
            "status": cmd_status,
            "run": cmd_run,
            "log": cmd_log,
            "watch": cmd_watch,
            "raw": cmd_raw,
            "probe": cmd_probe,
            "services": cmd_services,
            "script": cmd_script,
        }
        return handlers[args.command](args, host, port)
    except CtlError as exc:
        print(f"[0x1break-ctl] error: {exc}", file=sys.stderr)
        return 1
    except BrokenPipeError:
        return 0
    except KeyboardInterrupt:
        return 130


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
