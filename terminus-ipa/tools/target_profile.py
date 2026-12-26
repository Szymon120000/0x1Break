#!/usr/bin/env python3
"""Derive the small exact-build address profile from a raw fileset kernelcache."""

from __future__ import annotations

import argparse
import hashlib
import json
import pathlib
import re
import struct
from dataclasses import dataclass

MH_MAGIC_64 = 0xFEEDFACF
LC_SEGMENT_64 = 0x19
LC_FILESET_ENTRY = 0x80000035
HOST_STATS_LEGACY_SIGNATURE = bytes.fromhex("08058052e97ea89b")

# arm64e.x1 replaces the ordinary multiply/add address calculation with
# MADDPT. The ADRP/ADD immediates between these fixed instructions vary by
# build, so match the surrounding register/data-flow shape explicitly.
HOST_STATS_X1_HEAD = 0x2A1703E8  # mov w8, w23
HOST_STATS_X1_STRIDE = 0x5280050A  # mov w10, #0x28
HOST_STATS_X1_MADDPT = 0x9B6A2508  # maddpt x8, x8, x10, x9


@dataclass(frozen=True)
class Segment:
    name: str
    vmaddr: int
    vmsize: int
    fileoff: int
    filesize: int


@dataclass(frozen=True)
class Image:
    name: str
    fileoff: int
    vmaddr: int
    segments: tuple[Segment, ...]

    def segment(self, name: str) -> Segment:
        matches = [segment for segment in self.segments if segment.name == name]
        if len(matches) != 1:
            raise ValueError(f"{self.name}: expected one {name}, got {len(matches)}")
        return matches[0]


def u32(blob: bytes, offset: int) -> int:
    return struct.unpack_from("<I", blob, offset)[0]


def cstring(blob: bytes, offset: int, limit: int) -> str:
    end = blob.find(b"\0", offset, limit)
    if end < 0:
        raise ValueError("unterminated load-command string")
    return blob[offset:end].decode("utf-8")


def load_commands(blob: bytes, fileoff: int):
    if fileoff < 0 or fileoff + 32 > len(blob):
        raise ValueError(f"Mach-O header outside file: 0x{fileoff:x}")
    magic, _, _, _, ncmds, sizeofcmds, _, _ = struct.unpack_from(
        "<IiiIIIII", blob, fileoff
    )
    if magic != MH_MAGIC_64:
        raise ValueError(f"not a little-endian 64-bit Mach-O at 0x{fileoff:x}")
    cursor = fileoff + 32
    commands_end = cursor + sizeofcmds
    if commands_end > len(blob):
        raise ValueError("truncated Mach-O load commands")
    for _ in range(ncmds):
        cmd, cmdsize = struct.unpack_from("<II", blob, cursor)
        if cmdsize < 8 or cursor + cmdsize > commands_end:
            raise ValueError("invalid Mach-O load command")
        yield cursor, cmd, cmdsize
        cursor += cmdsize


def segments(blob: bytes, fileoff: int) -> tuple[Segment, ...]:
    result: list[Segment] = []
    for cursor, cmd, _ in load_commands(blob, fileoff):
        if cmd != LC_SEGMENT_64:
            continue
        name_raw, vmaddr, vmsize, segment_fileoff, filesize = struct.unpack_from(
            "<16sQQQQ", blob, cursor + 8
        )
        name = name_raw.split(b"\0", 1)[0].decode("ascii")
        result.append(Segment(name, vmaddr, vmsize, segment_fileoff, filesize))
    return tuple(result)


def images(blob: bytes) -> dict[str, Image]:
    result: dict[str, Image] = {}
    for cursor, cmd, cmdsize in load_commands(blob, 0):
        if cmd != LC_FILESET_ENTRY:
            continue
        vmaddr, fileoff, name_offset, _ = struct.unpack_from(
            "<QQII", blob, cursor + 8
        )
        name = cstring(blob, cursor + name_offset, cursor + cmdsize)
        result[name] = Image(name, fileoff, vmaddr, segments(blob, fileoff))
    if "com.apple.kernel" not in result:
        raise ValueError("kernelcache has no com.apple.kernel fileset entry")
    return result


def sign_extend(value: int, bits: int) -> int:
    sign = 1 << (bits - 1)
    return (value ^ sign) - sign


def adrp_add_address(pc: int, adrp: int, add: int) -> int:
    if adrp & 0x9F000000 != 0x90000000:
        raise ValueError(f"expected ADRP, got 0x{adrp:08x}")
    if add & 0xFF000000 != 0x91000000:
        raise ValueError(f"expected 64-bit ADD immediate, got 0x{add:08x}")
    rd = adrp & 0x1F
    if (add & 0x1F) != rd or ((add >> 5) & 0x1F) != rd:
        raise ValueError("ADRP/ADD register mismatch")
    imm21 = ((adrp >> 29) & 0x3) | (((adrp >> 5) & 0x7FFFF) << 2)
    page = (pc & ~0xFFF) + (sign_extend(imm21, 21) << 12)
    immediate = (add >> 10) & 0xFFF
    if add & (1 << 22):
        immediate <<= 12
    return (page + immediate) & 0xFFFFFFFFFFFFFFFF


def find_host_stats(blob: bytes, text: Segment) -> tuple[int, int, int, str]:
    code = blob[text.fileoff : text.fileoff + text.filesize]
    hits: list[tuple[int, int, int, str]] = []
    cursor = 0
    while True:
        cursor = code.find(HOST_STATS_LEGACY_SIGNATURE, cursor)
        if cursor < 0:
            break
        if cursor >= 20 and cursor + 16 <= len(code):
            pc = text.vmaddr + cursor
            cache = adrp_add_address(
                pc + 8, u32(code, cursor + 8), u32(code, cursor + 12)
            )
            lock = adrp_add_address(
                pc - 20, u32(code, cursor - 20), u32(code, cursor - 16)
            )
            hits.append((pc, cache + 0x28, lock + 8, "umull"))
        cursor += 4

    for offset in range(20, len(code) - 20, 4):
        if (u32(code, offset) != HOST_STATS_X1_HEAD or
                u32(code, offset + 12) != HOST_STATS_X1_STRIDE or
                u32(code, offset + 16) != HOST_STATS_X1_MADDPT):
            continue
        pc = text.vmaddr + offset
        cache = adrp_add_address(
            pc + 4, u32(code, offset + 4), u32(code, offset + 8)
        )
        lock = adrp_add_address(
            pc - 20, u32(code, offset - 20), u32(code, offset - 16)
        )
        hits.append((pc, cache + 0x28, lock + 8, "maddpt"))

    if len(hits) != 1:
        raise ValueError(f"HOST_VM_INFO64 signature count is {len(hits)}, expected 1")
    return hits[0]


def hash_file(path: pathlib.Path) -> dict[str, object]:
    data = path.read_bytes()
    return {
        "name": path.stem,
        "size": len(data),
        "sha256": hashlib.sha256(data).hexdigest(),
    }


def derive(blob: bytes, machine: str, build: str,
           template_dir: pathlib.Path | None) -> dict[str, object]:
    members = images(blob)
    kernel = members["com.apple.kernel"]
    graphics = members.get("com.apple.iokit.IOMobileGraphicsFamily")
    if not graphics:
        raise ValueError("kernelcache has no IOMobileGraphicsFamily")
    ane_names = sorted(name for name in members
                       if re.fullmatch(r"com\.apple\.driver\.AppleH\d+ANEInterface", name))
    if len(ane_names) != 1:
        raise ValueError(f"expected one AppleH*ANEInterface, got {ane_names}")

    kernel_text = kernel.segment("__TEXT")
    kernel_exec = kernel.segment("__TEXT_EXEC")
    linkinfo = kernel.segment("__LINKINFO")
    graphics_data = graphics.segment("__DATA")
    if graphics_data.vmsize < 0x1CA30:
        raise ValueError("IOMobileGraphicsFamily.__DATA is too small for the ring")
    trace_ring = graphics_data.vmaddr + 0x4A28
    trace_counter = graphics_data.vmaddr + 0x1CA28
    if trace_counter != trace_ring + 0x18000:
        raise ValueError("trace-ring layout invariant failed")

    signature, host_control, host_data, host_variant = find_host_stats(
        blob, kernel_exec
    )
    writable = [segment for segment in kernel.segments
                if segment.name in {"__DATA", "__BOOTDATA", "__KLDDATA"}]
    for label, address in (("host control", host_control),
                           ("host data", host_data)):
        if not any(segment.vmaddr <= address < segment.vmaddr + segment.vmsize
                   for segment in writable):
            raise ValueError(f"{label} is outside writable kernel segments")

    result: dict[str, object] = {
        "schema": 1,
        "status": "candidate",
        "machine": machine,
        "build": build,
        "kernel_sha256": hashlib.sha256(blob).hexdigest(),
        "ane_interface": ane_names[0],
        "addresses": {
            "static_kernel_base": f"0x{kernel_text.vmaddr:016x}",
            "image_size": f"0x{linkinfo.vmaddr - kernel_text.vmaddr:x}",
            "trace_ring_base": f"0x{trace_ring:016x}",
            "trace_ring_counter": f"0x{trace_counter:016x}",
            "text_exec_base": f"0x{kernel_exec.vmaddr:016x}",
            "text_exec_probe_size": f"0x{min(kernel_exec.vmsize, 0x100000):x}",
            "host_vm_info64_control_base": f"0x{host_control:016x}",
            "host_vm_info64_data_base": f"0x{host_data:016x}",
            "host_vm_info64_size": "0x1a0",
        },
        "evidence": {
            "host_stats_signature": f"0x{signature:016x}",
            "host_stats_variant": host_variant,
            "graphics_data_base": f"0x{graphics_data.vmaddr:016x}",
            "graphics_data_size": f"0x{graphics_data.vmsize:x}",
            "trace_ring_offset": "0x4a28",
            "trace_counter_offset": "0x1ca28",
        },
        "templates_validated": False,
    }
    if template_dir:
        names = ("read_template.hwx", "write_max_template.hwx",
                 "write_exact6_template.hwx", "zero_template.hwx")
        result["templates"] = [hash_file(template_dir / name) for name in names]
    return result


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("kernelcache", type=pathlib.Path,
                        help="raw, decompressed fileset kernelcache")
    parser.add_argument("--machine", required=True)
    parser.add_argument("--build", required=True)
    parser.add_argument("--templates", type=pathlib.Path,
                        help="optional directory whose four templates are hashed")
    args = parser.parse_args()
    blob = args.kernelcache.read_bytes()
    result = derive(blob, args.machine, args.build, args.templates)
    print(json.dumps(result, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
