#!/usr/bin/env python3
"""Minimal read-only view of a decoded Apple fileset kernelcache.

Maps virtual addresses to file offsets through the parsed Mach-O segment table
so disassembly and byte comparisons can target any kext in the cache.
"""
from __future__ import annotations

import struct
import sys
from pathlib import Path

LC_SEGMENT_64 = 0x19
LC_FILESET_ENTRY = 0x80000035
MH_FILESET = 12


class Kernel:
    def __init__(self, path: str | Path):
        self.path = Path(path)
        self.buf = self.path.read_bytes()
        magic, _ct, _cst, filetype, ncmds, _szcmds, _flags, _res = struct.unpack_from(
            "<IiiIIIII", self.buf, 0
        )
        if magic != 0xFEEDFACF or filetype != MH_FILESET:
            raise ValueError(f"{path}: not an ARM64 fileset kernelcache")
        self.segments: list[dict] = []
        entries = []
        off = 32
        for _ in range(ncmds):
            cmd, cmdsize = struct.unpack_from("<II", self.buf, off)
            if cmd == LC_SEGMENT_64:
                segname = self.buf[off + 8 : off + 24].split(b"\0", 1)[0].decode()
                vmaddr, vmsize, fileoff, filesize = struct.unpack_from("<QQQQ", self.buf, off + 24)
                self.segments.append(
                    {"kext": "<fileset>", "seg": segname, "vmaddr": vmaddr, "vmsize": vmsize,
                     "fileoff": fileoff, "filesize": filesize}
                )
            elif cmd == LC_FILESET_ENTRY:
                vmaddr, fileoff = struct.unpack_from("<QQ", self.buf, off + 8)
                eid_off = struct.unpack_from("<I", self.buf, off + 24)[0]
                end = self.buf.find(b"\0", off + eid_off)
                entries.append({"id": self.buf[off + eid_off : end].decode(), "vmaddr": vmaddr,
                                 "fileoff": fileoff})
            off += cmdsize
        self.entries = entries
        for ent in entries:
            base = ent["fileoff"]
            m, _ct, _cst, _ft, en_ncmds, _sz, _fl, _rs = struct.unpack_from("<IiiIIIII", self.buf, base)
            if m != 0xFEEDFACF:
                raise ValueError(f"entry {ent['id']} bad magic")
            eoff = base + 32
            ent["segments"] = []
            for _ in range(en_ncmds):
                cmd, cmdsize = struct.unpack_from("<II", self.buf, eoff)
                if cmd == LC_SEGMENT_64:
                    segname = self.buf[eoff + 8 : eoff + 24].split(b"\0", 1)[0].decode()
                    vmaddr, vmsize, fileoff, filesize = struct.unpack_from("<QQQQ", self.buf, eoff + 24)
                    ent["segments"].append(
                        {"kext": ent["id"], "seg": segname, "vmaddr": vmaddr, "vmsize": vmsize,
                         "fileoff": fileoff, "filesize": filesize}
                    )
                eoff += cmdsize
            self.segments.extend(ent["segments"])

    def find(self, vaddr: int) -> dict | None:
        for s in self.segments:
            if s["vmaddr"] <= vaddr < s["vmaddr"] + s["filesize"]:
                return s
        return None

    def read(self, vaddr: int, n: int) -> bytes:
        s = self.find(vaddr)
        if s is None:
            raise KeyError(f"{vaddr:#x} unmapped")
        off = s["fileoff"] + (vaddr - s["vmaddr"])
        return self.buf[off : off + n]

    def u64(self, vaddr: int) -> int:
        return struct.unpack("<Q", self.read(vaddr, 8))[0]


if __name__ == "__main__":
    k = Kernel(sys.argv[1])
    for e in k.entries:
        if len(sys.argv) > 2 and sys.argv[2] not in e["id"]:
            continue
        print(e["id"], hex(e["vmaddr"]), hex(e["fileoff"]))
