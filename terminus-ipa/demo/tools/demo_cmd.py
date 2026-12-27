#!/usr/bin/env python3
"""Send token-authenticated commands to a foreground Demo app (1.0.14+).

The app listens on TCP port 8765 while foregrounded and shows a
per-launch token on screen.  Commands act through the app itself:

  STATUS                                        device/KRW status lines
  KRW_INIT <token>                              run the one-button init
  SPTM_OBSERVE <token> <slide> <state> [peer]   read-only SPTM discovery
  SPTM_WRITE_TEST <token> <slide> <state> [peer]
                                                observe + counter
                                                write/readback/restore test

For pulling Demo.log, use pull_demo_log.py.  Trusted private LAN only:
the channel is unencrypted; the token is a bearer secret per launch.
"""

from __future__ import annotations

import argparse
import os
import re
import socket
import sys
from pathlib import Path

TOKEN_PATTERN = re.compile(r"[0-9A-Fa-f]{32}\Z")


def normalize_token(value: str) -> str:
    token = value.strip()
    if token.startswith("PULL "):
        token = token[5:].strip()
    if not TOKEN_PATTERN.fullmatch(token):
        raise ValueError(
            "token must be 32 hexadecimal characters or the full PULL line")
    return token


def send_command(host: str, line: str, port: int = 8765,
                 timeout: float = 60.0, max_bytes: int = 16 * 1024 * 1024) -> str:
    with socket.create_connection((host, port), timeout=timeout) as conn:
        conn.settimeout(timeout)
        conn.sendall(line.encode("ascii") + b"\n")
        chunks: list[bytes] = []
        received = 0
        while True:
            chunk = conn.recv(65536)
            if not chunk:
                break
            received += len(chunk)
            if received > max_bytes:
                raise ValueError(f"response exceeds {max_bytes} bytes")
            chunks.append(chunk)
    return b"".join(chunks).decode("utf-8", errors="replace")


def build_line(args: argparse.Namespace, token: str) -> tuple[str, float]:
    if args.command == "status":
        return f"STATUS {token}", args.timeout
    if args.command == "krw-init":
        return f"KRW_INIT {token}", max(args.timeout, 300.0)
    verb = ("SPTM_WRITE_TEST" if args.command == "sptm-write-test"
            else "SPTM_OBSERVE")
    parts = [verb, token, args.slide, args.state]
    if args.peer:
        parts.append(args.peer)
    return " ".join(parts), max(args.timeout, 120.0)


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("command", choices=(
        "status", "krw-init", "sptm-observe", "sptm-write-test"))
    parser.add_argument("device", help="device IP address or hostname")
    parser.add_argument(
        "--token", default=os.environ.get("DEMO_LOG_PULL_TOKEN"),
        help="PULL token shown in the app (or set DEMO_LOG_PULL_TOKEN)")
    parser.add_argument("--port", type=int, default=8765)
    parser.add_argument("--timeout", type=float, default=60.0)
    parser.add_argument("--slide", help="SPTM slide hex (sptm commands)")
    parser.add_argument("--state", help="target state VA hex (sptm commands)")
    parser.add_argument("--peer", help="optional peer state VA hex")
    parser.add_argument("--output", type=Path,
                        help="also write the response to this file")
    args = parser.parse_args(argv)

    if not args.token:
        parser.error("--token or DEMO_LOG_PULL_TOKEN is required")
    try:
        token = normalize_token(args.token)
    except ValueError as error:
        parser.error(str(error))
    if args.command in ("sptm-observe", "sptm-write-test") and not (
            args.slide and args.state):
        parser.error("--slide and --state are required for sptm commands")

    line, timeout = build_line(args, token)
    try:
        response = send_command(args.device, line, port=args.port,
                                timeout=timeout)
    except (OSError, ValueError) as error:
        print(f"command failed: {error}", file=sys.stderr)
        return 1

    if args.output:
        args.output.write_text(response, encoding="utf-8")
    print(response, end="" if response.endswith("\n") else "\n")
    return 1 if response.lstrip().startswith("ERR") else 0


if __name__ == "__main__":
    raise SystemExit(main())
