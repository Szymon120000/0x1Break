#!/usr/bin/env python3
"""Pull Demo.log from a foreground Demo app on a trusted local network."""

from __future__ import annotations

import argparse
import os
import re
import socket
import sys
from pathlib import Path

DEFAULT_PORT = 8765
DEFAULT_MAX_BYTES = 64 * 1024 * 1024
HEADER_LIMIT = 128
TOKEN_PATTERN = re.compile(r"[0-9A-Fa-f]{32}\Z")


class PullError(RuntimeError):
    pass


def normalize_token(value: str) -> str:
    token = value.strip()
    if token.startswith("PULL "):
        token = token[5:].strip()
    if not TOKEN_PATTERN.fullmatch(token):
        raise PullError(
            "token must be 32 hexadecimal characters or the full PULL line"
        )
    return token


def receive_header(sock: socket.socket) -> tuple[str, bytes]:
    data = bytearray()
    while True:
        newline = data.find(b"\n")
        if newline >= 0:
            if newline > HEADER_LIMIT:
                raise PullError("response header is too long")
            try:
                header = bytes(data[:newline]).decode("ascii")
            except UnicodeDecodeError as error:
                raise PullError("response header is not ASCII") from error
            return header, bytes(data[newline + 1 :])
        if len(data) >= HEADER_LIMIT:
            raise PullError("response header is too long")
        chunk = sock.recv(min(256, HEADER_LIMIT + 1 - len(data)))
        if not chunk:
            raise PullError("device closed before sending a response header")
        data.extend(chunk)


def pull_log(
    host: str,
    token: str,
    output: Path,
    port: int = DEFAULT_PORT,
    timeout: float = 5.0,
    max_bytes: int = DEFAULT_MAX_BYTES,
    overwrite: bool = False,
) -> int:
    token = normalize_token(token)
    if not host:
        raise PullError("device IP/host is required")
    if not 1 <= port <= 65535:
        raise PullError("port must be between 1 and 65535")
    if timeout <= 0:
        raise PullError("timeout must be positive")
    if max_bytes < 0:
        raise PullError("maximum byte count cannot be negative")
    if output.exists() and not overwrite:
        raise PullError(f"output already exists: {output} (use --force to replace it)")

    with socket.create_connection((host, port), timeout=timeout) as conn:
        conn.settimeout(timeout)
        conn.sendall(f"PULL {token}\n".encode("ascii"))
        header, first_chunk = receive_header(conn)

        if header.startswith("ERR "):
            raise PullError(header[4:])
        match = re.fullmatch(r"OK ([0-9]+)", header)
        if not match:
            raise PullError("device returned an invalid response header")

        expected = int(match.group(1))
        if expected > max_bytes:
            raise PullError(
                f"log is {expected} bytes, above the {max_bytes}-byte limit"
            )
        if len(first_chunk) > expected:
            raise PullError("device sent more data than its byte count")

        chunks = [first_chunk] if first_chunk else []
        received = len(first_chunk)
        while received < expected:
            chunk = conn.recv(min(65536, expected - received))
            if not chunk:
                raise PullError(
                    f"incomplete log: received {received} of {expected} bytes"
                )
            chunks.append(chunk)
            received += len(chunk)

    payload = b"".join(chunks)
    try:
        with output.open("wb" if overwrite else "xb") as destination:
            destination.write(payload)
    except FileExistsError as error:
        raise PullError(
            f"output already exists: {output} (use --force to replace it)"
        ) from error
    return expected


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("device", help="device IP address or hostname")
    parser.add_argument(
        "--token",
        default=os.environ.get("DEMO_LOG_PULL_TOKEN"),
        help="PULL token shown in the app (or set DEMO_LOG_PULL_TOKEN)",
    )
    parser.add_argument("--port", type=int, default=DEFAULT_PORT)
    parser.add_argument("--timeout", type=float, default=5.0)
    parser.add_argument("--max-bytes", type=int, default=DEFAULT_MAX_BYTES)
    parser.add_argument("--output", type=Path, default=Path("Demo.log"))
    parser.add_argument(
        "--force", action="store_true", help="replace the local output file"
    )
    args = parser.parse_args(argv)
    if not args.token:
        parser.error("--token or DEMO_LOG_PULL_TOKEN is required")

    try:
        byte_count = pull_log(
            args.device,
            args.token,
            args.output,
            port=args.port,
            timeout=args.timeout,
            max_bytes=args.max_bytes,
            overwrite=args.force,
        )
    except (PullError, OSError) as error:
        print(f"pull failed: {error}", file=sys.stderr)
        return 1

    print(f"Saved {byte_count} bytes to {args.output}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
