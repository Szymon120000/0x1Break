#!/usr/bin/env python3
"""Parser for Apple's flattened DeviceTree payload (D84AP *.d84ap.bin).

Format decoded empirically and consuming the complete D84AP images byte-for-byte:
  node    := u32 nprops, u32 nchildren, prop[nprops], node[nchildren]
  prop    := char name[32] (NUL padded), u32 len_flags,
             u8 value[len], pad0..3
  len_flags: bit 31 marks a string property; low 31 bits are byte length.
Values in memory are little-endian.  Boolean properties have length 0.
"""
from __future__ import annotations

import argparse
import struct
import sys
from dataclasses import dataclass, field
from pathlib import Path


@dataclass
class DTProp:
    name: str
    raw_len_field: int
    length: int
    is_string: bool
    value: bytes
    name_offset: int
    length_offset: int
    value_offset: int

    def as_u32(self) -> int:
        if self.length != 4:
            raise ValueError(f"{self.name}: value is {self.length} bytes, not u32")
        return struct.unpack("<I", self.value)[0]

    def as_u64(self) -> int:
        if self.length != 8:
            raise ValueError(f"{self.name}: value is {self.length} bytes, not u64")
        return struct.unpack("<Q", self.value)[0]

    def as_cstr(self) -> str:
        return self.value.split(b"\0", 1)[0].decode("latin1")


@dataclass
class DTNode:
    offset: int
    nprops: int
    nchildren: int
    props: list[DTProp] = field(default_factory=list)
    children: list["DTNode"] = field(default_factory=list)

    def prop_map(self) -> dict[str, DTProp]:
        return {p.name: p for p in self.props}

    def name(self) -> str:
        p = self.prop_map().get("name")
        return p.as_cstr() if p else "?"


class DeviceTreeError(ValueError):
    pass


class DeviceTree:
    def __init__(self, path: str | Path):
        self.path = Path(path)
        self.data = self.path.read_bytes()
        self.pos = 0
        self.root = self._parse_node()
        if self.pos != len(self.data):
            raise DeviceTreeError(
                f"{self.path}: tree ended at {self.pos:#x}, file length is {len(self.data):#x}"
            )

    def _u32(self) -> int:
        if self.pos + 4 > len(self.data):
            raise DeviceTreeError(f"truncated u32 at {self.pos:#x}")
        v = struct.unpack_from("<I", self.data, self.pos)[0]
        self.pos += 4
        return v

    def _parse_node(self) -> DTNode:
        start = self.pos
        nprops = self._u32()
        nchildren = self._u32()
        if nprops > 4096 or nchildren > 4096:
            raise DeviceTreeError(
                f"implausible node header at {start:#x}: nprops={nprops}, nchildren={nchildren}"
            )
        node = DTNode(start, nprops, nchildren)
        for _ in range(nprops):
            name_off = self.pos
            if self.pos + 32 > len(self.data):
                raise DeviceTreeError(f"truncated property name at {self.pos:#x}")
            raw_name = self.data[self.pos : self.pos + 32]
            self.pos += 32
            name = raw_name.split(b"\0", 1)[0].decode("latin1")
            if not name or not all(0x20 <= ord(c) < 0x7F for c in name):
                raise DeviceTreeError(f"bad property name at {name_off:#x}: {raw_name!r}")
            len_off = self.pos
            raw_len = self._u32()
            is_string = bool(raw_len & 0x8000_0000)
            length = raw_len & 0x7FFF_FFFF
            if length > len(self.data) - self.pos:
                raise DeviceTreeError(f"property {name} length {length:#x} exceeds file")
            val_off = self.pos
            value = self.data[self.pos : self.pos + length]
            self.pos += length
            pad = (4 - (self.pos & 3)) & 3
            self.pos += pad
            if self.pos > len(self.data):
                raise DeviceTreeError(f"property {name} padding exceeds file")
            node.props.append(
                DTProp(name, raw_len, length, is_string, value, name_off, len_off, val_off)
            )
        for _ in range(nchildren):
            node.children.append(self._parse_node())
        return node

    def walk(self, node: DTNode | None = None, path: str = ""):
        node = node or self.root
        name = node.name()
        cur = f"{path}/{name}" if name else path
        yield cur, node
        for child in node.children:
            yield from self.walk(child, cur)

    def find(self, suffix: str) -> list[tuple[str, DTNode]]:
        return [(p, n) for p, n in self.walk() if p.endswith(suffix)]


def main(argv: list[str]) -> int:
    ap = argparse.ArgumentParser(description="Dump/find Apple DeviceTree properties")
    ap.add_argument("image")
    ap.add_argument("--grep", help="only print paths/properties matching this substring")
    ap.add_argument("--node", help="only print nodes whose path ends with this suffix")
    args = ap.parse_args(argv[1:])
    dt = DeviceTree(args.image)
    needle = args.grep.lower() if args.grep else None
    for path, node in dt.walk():
        if args.node and not path.endswith(args.node):
            continue
        lines = []
        for p in node.props:
            if needle and needle not in path.lower() and needle not in p.name.lower():
                continue
            if p.is_string or (p.length and all(0x20 <= b < 0x7F or b == 0 for b in p.value)):
                val = repr(p.as_cstr())
            elif p.length in (4, 8):
                val = f"{int.from_bytes(p.value, 'little'):#x}"
            elif p.length == 0:
                val = "true(empty)"
            else:
                val = p.value.hex()
            lines.append(f"    {p.name} [{p.length}] = {val}")
        if lines or (not needle):
            print(path)
            for line in lines:
                print(line)
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
