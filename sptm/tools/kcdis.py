#!/usr/bin/env python3
"""Small Mach-O / kernelcache annotation helper used by the SPTM project.

It can:
  * parse loadable segments from a 64-bit little-endian Mach-O;
  * map VM addresses to file offsets and extract bytes;
  * read NUL-terminated printable strings;
  * disassemble a VM range with GNU objdump (raw binary mode) and annotate
    direct BL targets with the symbol JSON shipped alongside the kernelcache.

Only read-only analysis is performed.  No Mach-O is modified.
"""
from __future__ import annotations

import argparse
import json
import re
import struct
import subprocess
import sys
import tempfile
from pathlib import Path
from typing import Iterable

MH_MAGIC_64 = 0xFEEDFACF
LC_SEGMENT_64 = 0x19


class MachO:
    def __init__(self, path: str | Path):
        self.path = Path(path)
        self.data = self.path.read_bytes()
        magic = struct.unpack_from("<I", self.data, 0)[0]
        if magic != MH_MAGIC_64:
            raise ValueError(f"not a 64-bit little-endian Mach-O: {magic:#x}")
        ncmds = struct.unpack_from("<I", self.data, 16)[0]
        off = 32
        self.segments: list[dict] = []
        self.sections: list[dict] = []
        for _ in range(ncmds):
            cmd, cmdsize = struct.unpack_from("<II", self.data, off)
            if cmd == LC_SEGMENT_64:
                name = self.data[off + 8 : off + 24].split(b"\0", 1)[0].decode("latin1")
                vmaddr, vmsize, fileoff, filesize = struct.unpack_from(
                    "<QQQQ", self.data, off + 24
                )
                nsects = struct.unpack_from("<I", self.data, off + 64)[0]
                self.segments.append(
                    dict(
                        name=name,
                        vmaddr=vmaddr,
                        vmsize=vmsize,
                        fileoff=fileoff,
                        filesize=filesize,
                    )
                )
                for i in range(nsects):
                    so = off + 72 + i * 80
                    sname = self.data[so : so + 16].split(b"\0", 1)[0].decode("latin1")
                    segname = self.data[so + 16 : so + 32].split(b"\0", 1)[0].decode("latin1")
                    addr, size = struct.unpack_from("<QQ", self.data, so + 32)
                    offset = struct.unpack_from("<I", self.data, so + 48)[0]
                    flags = struct.unpack_from("<I", self.data, so + 64)[0]
                    self.sections.append(
                        dict(
                            name=sname,
                            segname=segname,
                            addr=addr,
                            size=size,
                            offset=offset,
                            flags=flags,
                        )
                    )
            off += cmdsize

    def vm_to_file(self, va: int) -> int | None:
        for seg in self.segments:
            if seg["vmaddr"] <= va < seg["vmaddr"] + seg["vmsize"]:
                delta = va - seg["vmaddr"]
                if delta < seg["filesize"]:
                    return seg["fileoff"] + delta
        return None

    def read(self, va: int, size: int) -> bytes:
        off = self.vm_to_file(va)
        if off is None:
            raise ValueError(f"unmapped VA {va:#x}")
        return self.data[off : off + size]

    def read_cstr(self, va: int, max_len: int = 240) -> str | None:
        off = self.vm_to_file(va)
        if off is None:
            return None
        end = self.data.find(b"\0", off, off + max_len)
        if end < 0 or end == off:
            return None
        raw = self.data[off:end]
        if not all(0x20 <= b < 0x7F for b in raw):
            return None
        return raw.decode("ascii")

    def section(self, segname: str, name: str) -> dict | None:
        for sec in self.sections:
            if sec["segname"] == segname and sec["name"] == name:
                return sec
        return None


def load_symbols(path: str | Path | None) -> dict[int, str]:
    if not path:
        return {}
    obj = json.loads(Path(path).read_text())
    out: dict[int, str] = {}
    for k, v in obj.items():
        try:
            out[int(k)] = str(v)
        except ValueError:
            pass
    return out


def disassemble_raw(data: bytes, base: int) -> list[tuple[int, str]]:
    with tempfile.NamedTemporaryFile() as tf:
        tf.write(data)
        tf.flush()
        proc = subprocess.run(
            [
                "aarch64-linux-gnu-objdump",
                "-D",
                "-b",
                "binary",
                "-m",
                "aarch64",
                "--adjust-vma",
                hex(base),
                tf.name,
            ],
            check=True,
            capture_output=True,
            text=True,
        )
    insns: list[tuple[int, str]] = []
    pat = re.compile(r"^([0-9a-f]+):\t([0-9a-f]{8}) \t(.*)$")
    for line in proc.stdout.splitlines():
        m = pat.match(line)
        if m:
            insns.append((int(m.group(1), 16), m.group(3).strip()))
    return insns


def annotate(
    insns: Iterable[tuple[int, str]],
    macho: MachO,
    symbols: dict[int, str],
) -> Iterable[tuple[int, str, str]]:
    regs: dict[str, int] = {}
    for addr, text in insns:
        notes: list[str] = []
        m = re.match(r"adrp\s+(x\d+),\s*0x([0-9a-f]+)", text)
        if m:
            regs[m.group(1)] = int(m.group(2), 16)
        else:
            m = re.match(r"add\s+(x\d+),\s*(x\d+),\s*#(0x[0-9a-f]+|\d+)", text)
            if m and m.group(2) in regs:
                va = regs[m.group(2)] + int(m.group(3), 0)
                regs[m.group(1)] = va
                s = macho.read_cstr(va)
                if s:
                    notes.append(f'STR "{s[:120]}" @{va:#x}')
                else:
                    notes.append(f"ADDR {va:#x}")
        m = re.match(r"(?:bl|b)\s+0x([0-9a-f]+)", text)
        if m:
            target = int(m.group(1), 16)
            notes.append(symbols.get(target, f"@{target:#x}"))
        # crude destination invalidation (only xN) so stale ADRP bases are not reused
        m = re.match(r"([a-z][a-z0-9.]*)\s+(x\d+)", text)
        if m and m.group(1) not in {
            "cmp", "cmn", "tst", "csel", "csinc", "csinv", "csneg", "ccmp",
            "ccmn", "stp", "str", "stur", "stlr", "stxr", "stlxr", "stadd",
            "staddl", "cas", "casal", "casa", "casl", "casab", "caslb", "bl",
            "b", "cbz", "cbnz", "tbz", "tbnz",
        }:
            if m.group(1) != "adrp":
                # An instruction writing to xN invalidates all aliases we can't track.
                regs.pop(m.group(2), None)
        yield addr, text, "; ".join(notes)


def main(argv: list[str]) -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("image", help="Mach-O path (kernelcache.decoded or firmware)")
    ap.add_argument("start", help="start VA (hex)")
    ap.add_argument("stop", help="stop VA (hex)")
    ap.add_argument("--symbols", help="symbols JSON (address -> name)")
    ap.add_argument("--raw", action="store_true", help="do not annotate")
    args = ap.parse_args(argv[1:])

    start, stop = int(args.start, 0), int(args.stop, 0)
    macho = MachO(args.image)
    symbols = load_symbols(args.symbols)
    data = macho.read(start, stop - start)
    insns = disassemble_raw(data, start)
    inc = insns if args.raw else list(annotate(insns, macho, symbols))
    for item in inc:
        if args.raw:
            addr, text = item
            print(f"{addr:016x}: {text}")
        else:
            addr, text, note = item
            if note:
                print(f"{addr:016x}: {text:56s} ; {note}")
            else:
                print(f"{addr:016x}: {text}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
