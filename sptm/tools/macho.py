#!/usr/bin/env python3
"""Minimal read-only Mach-O 64-bit parser for the SPTM research workspace.

Only the load-command subsets needed by the analysis tools are decoded:
LC_SEGMENT_64 (segments and sections) and LC_UUID.  Nothing is written back.
"""
from __future__ import annotations

import hashlib
import json
import struct
from dataclasses import dataclass
from pathlib import Path

MH_MAGIC_64 = 0xFEEDFACF
LC_SEGMENT_64 = 0x19
LC_UUID = 0x1B


@dataclass(frozen=True)
class Section:
    segname: str
    name: str
    addr: int
    size: int
    offset: int
    flags: int


@dataclass(frozen=True)
class Segment:
    name: str
    vmaddr: int
    vmsize: int
    fileoff: int
    filesize: int

    def contains_va(self, va: int) -> bool:
        return self.vmaddr <= va < self.vmaddr + self.vmsize

    def contains_fileoff(self, off: int) -> bool:
        return self.fileoff <= off < self.fileoff + self.filesize


class MachO:
    def __init__(self, path: str | Path):
        self.path = Path(path)
        self.data = self.path.read_bytes()
        if len(self.data) < 32:
            raise ValueError(f"{self.path}: file too small for Mach-O header")
        magic, _cputype, _cpusubtype, _filetype, ncmds, _sizeofcmds, _flags, _res = (
            struct.unpack_from("<IiiIIIII", self.data, 0)
        )
        if magic != MH_MAGIC_64:
            raise ValueError(f"{self.path}: not a little-endian 64-bit Mach-O ({magic:#x})")
        self.ncmds = ncmds
        self.segments: list[Segment] = []
        self.sections: list[Section] = []
        self.uuid: str | None = None
        off = 32
        for _ in range(ncmds):
            if off + 8 > len(self.data):
                raise ValueError(f"{self.path}: truncated load command at {off:#x}")
            cmd, cmdsize = struct.unpack_from("<II", self.data, off)
            if cmdsize < 8 or off + cmdsize > len(self.data):
                raise ValueError(f"{self.path}: invalid load command size at {off:#x}")
            if cmd == LC_SEGMENT_64:
                if cmdsize < 72:
                    raise ValueError(f"{self.path}: short LC_SEGMENT_64 at {off:#x}")
                segname = self.data[off + 8 : off + 24].split(b"\0", 1)[0].decode("latin1")
                vmaddr, vmsize, fileoff, filesize = struct.unpack_from("<QQQQ", self.data, off + 24)
                nsects = struct.unpack_from("<I", self.data, off + 64)[0]
                self.segments.append(Segment(segname, vmaddr, vmsize, fileoff, filesize))
                so = off + 72
                for _i in range(nsects):
                    if so + 80 > off + cmdsize:
                        raise ValueError(f"{self.path}: truncated section header")
                    sname = self.data[so : so + 16].split(b"\0", 1)[0].decode("latin1")
                    sseg = self.data[so + 16 : so + 32].split(b"\0", 1)[0].decode("latin1")
                    addr, size = struct.unpack_from("<QQ", self.data, so + 32)
                    offset = struct.unpack_from("<I", self.data, so + 48)[0]
                    flags = struct.unpack_from("<I", self.data, so + 64)[0]
                    self.sections.append(Section(sseg, sname, addr, size, offset, flags))
                    so += 80
            elif cmd == LC_UUID and cmdsize >= 24:
                raw = self.data[off + 8 : off + 24]
                h = raw.hex().upper()
                self.uuid = f"{h[0:8]}-{h[8:12]}-{h[12:16]}-{h[16:20]}-{h[20:32]}"
            off += cmdsize

    @classmethod
    def from_bytes(cls, data: bytes, name: str = "<memory>") -> "MachO":
        import tempfile

        with tempfile.NamedTemporaryFile(prefix="macho-", suffix=".bin") as tf:
            tf.write(data)
            tf.flush()
            obj = cls(tf.name)
            obj.path = Path(name)
            return obj

    @property
    def sha256(self) -> str:
        return hashlib.sha256(self.data).hexdigest()

    def vm_to_fileoff(self, va: int) -> int | None:
        for seg in self.segments:
            if seg.contains_va(va):
                delta = va - seg.vmaddr
                if delta < seg.filesize:
                    return seg.fileoff + delta
                return None
        return None

    def read_va(self, va: int, size: int) -> bytes:
        off = self.vm_to_fileoff(va)
        if off is None or off + size > len(self.data):
            raise ValueError(f"{self.path}: VA {va:#x}+{size:#x} is not backed by file data")
        return self.data[off : off + size]

    def read_cstr(self, va: int, max_len: int = 512) -> str | None:
        off = self.vm_to_fileoff(va)
        if off is None or off >= len(self.data):
            return None
        end = self.data.find(b"\0", off, min(len(self.data), off + max_len))
        if end <= off:
            return None
        raw = self.data[off:end]
        if all(0x20 <= b < 0x7F for b in raw):
            return raw.decode("ascii")
        return None

    def section(self, segname: str, name: str) -> Section | None:
        for sec in self.sections:
            if sec.segname == segname and sec.name == name:
                return sec
        return None

    def section_bytes(self, segname: str, name: str) -> bytes:
        sec = self.section(segname, name)
        if sec is None:
            raise KeyError(f"{self.path}: no section {segname},{name}")
        return self.data[sec.offset : sec.offset + sec.size]

    def contains_va(self, va: int) -> bool:
        return self.vm_to_fileoff(va) is not None

    def segment_for_va(self, va: int) -> Segment | None:
        for seg in self.segments:
            if seg.contains_va(va):
                return seg
        return None


def load_symbols(path: str | Path | None) -> dict[int, str]:
    """Load the flat {hex_address: name} symbol JSON shipped with the IPSW."""
    if not path:
        return {}
    obj = json.loads(Path(path).read_text())
    out: dict[int, str] = {}
    for k, v in obj.items():
        if isinstance(k, str):
            try:
                out[int(k, 0)] = str(v)
            except ValueError:
                continue
        elif isinstance(k, int):
            out[k] = str(v)
    return out


def load_labels(path: str | Path | None) -> dict[int, str]:
    """Load an optional {hex_address: label} annotation map."""
    return load_symbols(path)


def nearest_symbol(symbols: dict[int, str], addr: int) -> tuple[int, str, int] | None:
    if not symbols:
        return None
    lo, hi = 0, len(symbols)
    keys = sorted(symbols)
    # Called rarely; keep a tiny cache on the function object.
    import bisect

    i = bisect.bisect_right(keys, addr) - 1
    if i < 0:
        return None
    base = keys[i]
    return base, symbols[base], addr - base
