#!/usr/bin/env python3
"""Enumerate kalloc_type_view entries from a decoded fileset kernelcache.

Parses Mach-O section headers inside every fileset entry and decodes the
chained data pointers in __DATA_CONST,__kalloc_type / __kalloc_var views.
"""
from __future__ import annotations

import struct
import sys
from collections import Counter, defaultdict

from kern import Kernel

BASE = 0xfffffff007004000
LC_SEGMENT_64 = 0x19
LC_FILESET_ENTRY = 0x80000035


def chained_ptr(raw: int) -> int:
    # arm64e chained pointer: high 32 bits carry auth/next info, low 32 are
    # target - fileset base.
    return BASE + (raw & 0xFFFFFFFF)


def read_cstr(k: Kernel, va: int, limit: int = 96) -> str:
    try:
        b = k.read(va, limit)
    except Exception:
        return "?"
    return b.split(b"\0", 1)[0].decode("latin1", "replace")


def sections_of_entry(buf: bytes, base: int) -> list[dict]:
    magic, _ct, _cst, _ft, ncmds, _sz, _fl, _rs = struct.unpack_from("<IiiIIIII", buf, base)
    if magic != 0xFEEDFACF:
        return []
    off = base + 32
    out = []
    for _ in range(ncmds):
        cmd, cmdsize = struct.unpack_from("<II", buf, off)
        if cmd == LC_SEGMENT_64:
            segname = buf[off + 8 : off + 24].split(b"\0", 1)[0].decode()
            vmaddr, vmsize, fileoff, filesize = struct.unpack_from("<QQQQ", buf, off + 24)
            nsects = struct.unpack_from("<I", buf, off + 64)[0]
            soff = off + 72
            for _s in range(nsects):
                sectname = buf[soff : soff + 16].split(b"\0", 1)[0].decode()
                sseg = buf[soff + 16 : soff + 32].split(b"\0", 1)[0].decode()
                addr, size = struct.unpack_from("<QQ", buf, soff + 32)
                out.append({"segname": sseg, "sectname": sectname, "addr": addr, "size": size})
                soff += 80
        off += cmdsize
    return out


def enumerate_views(k: Kernel):
    buf = k.buf
    # find all fileset entries by re-walking outer load commands
    _m, _ct, _cst, _ft, ncmds, _sz, _fl, _rs = struct.unpack_from("<IiiIIIII", buf, 0)
    entries = [{"id": "<fileset>", "fileoff": 0}]
    off = 32
    for _ in range(ncmds):
        cmd, cmdsize = struct.unpack_from("<II", buf, off)
        if cmd == LC_FILESET_ENTRY:
            fileoff = struct.unpack_from("<Q", buf, off + 16)[0]
            eid_off = struct.unpack_from("<I", buf, off + 24)[0]
            end = buf.find(b"\0", off + eid_off)
            eid = buf[off + eid_off : end].decode()
            entries.append({"id": eid, "fileoff": fileoff})
        off += cmdsize

    views = []
    var_views = []
    for ent in entries:
        secs = sections_of_entry(buf, ent["fileoff"])
        for s in secs:
            if s["sectname"] == "__kalloc_type" and s["segname"] == "__DATA_CONST" and s["size"]:
                start = s["addr"]
                n = s["size"] // 0x40
                for i in range(n):
                    va = start + i * 0x40
                    try:
                        raw = k.read(va, 0x40)
                    except Exception:
                        continue
                    q0, q1, q2, q3, q4, q5, q6, q7 = struct.unpack("<8Q", raw)
                    name_p = chained_ptr(q2)
                    sig_p = chained_ptr(q4)
                    flags = q5 & 0xFFFFFFFF
                    size = (q5 >> 32) & 0xFFFFFFFF
                    if not (0 < size <= 0x10000):
                        continue
                    name = read_cstr(k, name_p)
                    sig = read_cstr(k, sig_p)
                    if not name.startswith("site.") or len(sig) > 256:
                        continue
                    views.append({"va": va, "kext": ent["id"], "name": name, "sig": sig,
                                  "flags": flags, "size": size})
            elif s["sectname"] == "__kalloc_var" and s["segname"] == "__DATA_CONST" and s["size"]:
                # record raw location for possible later parsing
                var_views.append({"va": s["addr"], "size": s["size"]})
    return views, var_views


def main():
    k = Kernel(sys.argv[1])
    views, var_views = enumerate_views(k)
    print(f"fixed views: {len(views)}, var section bytes: {sum(v['size'] for v in var_views)}")
    by_bucket = defaultdict(list)
    for v in views:
        # kalloc bucket function approximate: size rounded to class
        bucket = None
        for b in (0x10, 0x20, 0x30, 0x40, 0x60, 0x80, 0xc0, 0x100, 0x180, 0x200, 0x300, 0x400,
                  0x600, 0x800, 0xc00, 0x1000, 0x1800, 0x2000, 0x3000, 0x4000, 0x6000, 0x8000,
                  0xc000, 0x10000):
            if v["size"] <= b:
                bucket = b
                break
        if bucket is None:
            continue
        v["bucket"] = bucket
        by_bucket[bucket].append(v)
    if len(sys.argv) > 2:
        want = int(sys.argv[2], 0)
        vs = by_bucket.get(want, [])
        print(f"bucket {want:#x}: {len(vs)} views, {len(set(x['sig'] for x in vs))} unique sigs")
        sigs = defaultdict(list)
        for v in vs:
            sigs[v["sig"]].append(v)
        for sig, items in sorted(sigs.items(), key=lambda kv: (-len(kv[1]), kv[0])):
            print(f"sig len={len(sig)} {sig}  ({len(items)} types)")
            for it in items:
                print(f"    {it['va']:#x} size={it['size']:#x} flags={it['flags']:#x} {it['kext']} {it['name']}")
    else:
        for b in sorted(by_bucket):
            print(f"bucket {b:#x}: views={len(by_bucket[b])} sigs={len(set(v['sig'] for v in by_bucket[b]))}")


if __name__ == "__main__":
    main()
