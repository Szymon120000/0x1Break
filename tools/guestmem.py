#!/usr/bin/env python3
"""Host-side access to the vphone guest RAM memfd (8 GiB) with VA translation."""
import os, struct, sys, json, time, mmap

MAGIC = 0x4F5241434C450001
PAGE = 0x4000  # 16 KiB
PTE_ADDR_MASK = 0x0000FFFFFFFFC000
RAM_BASE_DEFAULT = 0x70000000  # guest physical base of memfd offset 0

def find_memfd():
    for pid in os.listdir('/proc'):
        if not pid.isdigit():
            continue
        try:
            for fd in os.listdir(f'/proc/{pid}/fd'):
                try:
                    t = os.readlink(f'/proc/{pid}/fd/{fd}')
                    if 'vphone-ram' in t:
                        return f'/proc/{pid}/fd/{fd}'
                except OSError:
                    pass
        except OSError:
            pass
    return None

class GuestMem:
    def __init__(self, path=None):
        self.path = path or find_memfd() or "/proc/71287/fd/3"
        self.fd = os.open(self.path, os.O_RDWR)
        self.size = os.fstat(self.fd).st_size
        self.mm = mmap.mmap(self.fd, 0, prot=mmap.PROT_READ | mmap.PROT_WRITE)
        self.ram_base = None
        self.l1_phys = None
        self.l2_phys = None
        self.l3_phys = None

    # --- physical access ---
    def pread(self, off, n):
        return os.pread(self.fd, n, off)

    def pwrite(self, off, data):
        return os.pwrite(self.fd, data, off)

    def u64(self, off):
        return struct.unpack_from('<Q', self.mm, off)[0]

    def u32(self, off):
        return struct.unpack_from('<I', self.mm, off)[0]

    def scan_magic(self, magic=MAGIC):
        pat = struct.pack('<Q', magic)
        res = []
        pos = 0
        while True:
            i = self.mm.find(pat, pos)
            if i < 0:
                break
            if (i & 7) == 0:
                res.append(i)
            pos = i + 1
        return res

    def parse_node_phys(self, phys):
        b = self.mm[phys:phys+0x60]
        if len(b) < 0x60:
            return None
        q = struct.unpack('<12Q', b)
        return {
            'phys': phys, 'next': q[0], 'prev': q[1], 'async': q[2],
            'magic': q[3], 'key': q[4], 'q5': q[5], 'q6': q[6],
            'q7': q[7], 'q8': q[8], 'q9': q[9], 'in2': q[10], 'owner': q[11],
        }

    def nodes(self, magic=MAGIC):
        out = []
        for mp in self.scan_magic(magic):
            n = self.parse_node_phys(mp - 0x18)
            if n and n['magic'] == magic:
                out.append(n)
        return out

    # --- page tables ---
    def derive_pagemap_from_nodes(self, nodes):
        """Build VA-page -> phys-page map using sequential helper keys."""
        bykey = {}
        for n in nodes:
            if n['owner'] != 0:
                bykey[n['key']] = n
        live = [n for n in nodes if n['owner'] != 0]
        # find adjacent key pattern: next->key-1, prev->key+1
        best = None
        for direction in (-1, 1):
            va2pa = {}
            conflicts = 0
            for n in live:
                k = n['key']
                for ptr, dk in ((n['next'], direction), (n['prev'], -direction)):
                    if not (0xffff000000000000 <= ptr <= 0xffffffffffffffff):
                        continue
                    m = bykey.get(k + dk)
                    if m is None:
                        continue
                    if ptr in va2pa and va2pa[ptr] != m['phys']:
                        conflicts += 1
                    va2pa[ptr] = m['phys']
            score = len(va2pa) - conflicts
            if best is None or score > best['score']:
                best = {'score': score, 'va2pa': va2pa, 'conflicts': conflicts}
            if conflicts == 0 and len(va2pa) >= len(live) - 1:
                return self._pages_from_vamap(va2pa)
        return self._pages_from_vamap(best['va2pa'])

    def _pages_from_vamap(self, va2pa):
        pg = {}
        for va, ph in va2pa.items():
            pva = va & ~(PAGE - 1)
            pph = ph & ~(PAGE - 1)
            if pva in pg and pg[pva] != pph:
                continue
            pg[pva] = pph
        return pg

    def locate_tables(self, pagemap):
        """Given a few VA page->phys page mappings, locate L3/L2/L1 page tables.

        Entries sharing an L3 table must also share the L1/L2 indices, so group
        the candidate mappings by (l1, l2) and use only one group.
        """
        groups = {}
        for va, pa in sorted(pagemap.items()):
            key = ((va >> 36) & 0x7ff, (va >> 25) & 0x7ff)
            i = (va >> 14) & 0x7ff
            groups.setdefault(key, {})[i] = pa
        best_key, best = max(groups.items(), key=lambda kv: len(kv[1]))
        tests = [(i, pa) for i, pa in sorted(best.items())][:6]
        if len(tests) < 3:
            raise RuntimeError("need more mappings")
        mm = self.mm
        n_pages = self.size // PAGE
        l3_mem = None
        ram_base = None
        # First pass: locate L3 page containing all test entries with constant base delta
        for base in range(0, n_pages * PAGE, PAGE):
            v0 = struct.unpack_from('<Q', mm, base + tests[0][0] * 8)[0] & PTE_ADDR_MASK
            d0 = v0 - tests[0][1]
            if not (0 <= d0 < 0x200000000 and (d0 & (PAGE - 1)) == 0):
                continue
            ok = True
            for i, pa in tests[1:]:
                v = struct.unpack_from('<Q', mm, base + i * 8)[0] & PTE_ADDR_MASK
                if v - pa != d0:
                    ok = False
                    break
            if ok:
                l3_mem = base
                ram_base = d0
                break
        if l3_mem is None:
            raise RuntimeError("L3 table not found")
        self.ram_base = ram_base
        self.l3_phys = l3_mem
        # find L2: table page with entry at l2idx pointing to l3 in PTE address space
        l1_idx, l2_idx = best_key
        l3_target = l3_mem + ram_base
        l2_mem = None
        for base in range(0, n_pages * PAGE, PAGE):
            v = struct.unpack_from('<Q', mm, base + l2_idx * 8)[0]
            if (v & PTE_ADDR_MASK) == l3_target:
                l2_mem = base
                break
        if l2_mem is None:
            raise RuntimeError("L2 table not found")
        self.l2_phys = l2_mem
        l2_target = l2_mem + ram_base
        l1_mem = None
        for base in range(0, n_pages * PAGE, PAGE):
            v = struct.unpack_from('<Q', mm, base + l1_idx * 8)[0]
            if (v & PTE_ADDR_MASK) == l2_target:
                l1_mem = base
                break
        if l1_mem is None:
            raise RuntimeError("L1 table not found")
        self.l1_phys = l1_mem
        return (l1_mem, l2_mem, l3_mem, ram_base)

    def translate(self, va):
        if self.l1_phys is None:
            raise RuntimeError("tables not located")
        if not (0xffff000000000000 <= va <= 0xffffffffffffffff):
            # allow identity-ish low addresses? no
            return None
        mm = self.mm
        e1 = struct.unpack_from('<Q', mm, self.l1_phys + ((va >> 36) & 0x7ff) * 8)[0]
        if not (e1 & 1):
            return None
        l2 = (e1 & PTE_ADDR_MASK) - self.ram_base
        e2 = struct.unpack_from('<Q', mm, l2 + ((va >> 25) & 0x7ff) * 8)[0]
        if not (e2 & 1):
            return None
        if (e2 & 3) == 1:
            # block descriptor at L2: 32MB block
            return (e2 & PTE_ADDR_MASK) - self.ram_base + (va & 0x1ffffff)
        l3 = (e2 & PTE_ADDR_MASK) - self.ram_base
        e3 = struct.unpack_from('<Q', mm, l3 + ((va >> 14) & 0x7ff) * 8)[0]
        if not (e3 & 1):
            return None
        return (e3 & PTE_ADDR_MASK) - self.ram_base + (va & 0x3fff)

    def read_va(self, va, n):
        p = self.translate(va)
        if p is None:
            return None
        return self.mm[p:p+n]

    def u64_va(self, va):
        p = self.translate(va)
        if p is None:
            return None
        return self.u64(p)

    # --- registry list introspection ---
    def setup(self, nodes=None):
        nodes = nodes if nodes is not None else self.nodes()
        pagemap = self.derive_pagemap_from_nodes(nodes)
        self.locate_tables(pagemap)
        # derive root: find a node whose prev points to a list head whose +0 is node's VA.
        # We know node VA from pagemap only for pages mapped; compute VA of nodes via next/prev map.
        va_of_phys = {}
        for i, n in enumerate(nodes):
            # match node phys to its VA using consecutive-key links: build from known pairs
            pass
        # Build phys->va by looking at next/prev pointers whose target phys known from pagemap.
        # Simpler: node's VA = its page's VA + offset, invert pagemap.
        inv = {}
        for va_pg, ph_pg in pagemap.items():
            inv[ph_pg] = va_pg
        for n in nodes:
            ph_pg = n['phys'] & ~(PAGE - 1)
            if ph_pg in inv:
                va_of_phys[n['phys']] = inv[ph_pg] + (n['phys'] & (PAGE - 1))
        # The helper prefill inserts keys 0..0x3fff sequentially; 0x3fff is the
        # newest node, so its prev is the head sentinel at root+0x188.
        root_va = None
        for n in nodes:
            if n['key'] == 0xA500444400003fff:
                v = va_of_phys.get(n['phys'])
                if v is None:
                    continue
                p = self.translate(n['prev'])
                if p is not None and self.u64(p) == v:
                    root_va = n['prev'] - 0x188
                    break
        # fallback: find a node whose prev is not a node (head sentinel has no magic)
        if root_va is None:
            for n in nodes:
                if n['owner'] == 0:
                    continue
                p = self.translate(n['prev'])
                if p is None:
                    continue
                if self.u64(p + 0x18) != MAGIC and self.u64(p + 0x58) == 0:
                    root_va = n['prev'] - 0x188
                    break
        return {'nodes': nodes, 'pagemap': pagemap, 'root_va': root_va, 'va_of_phys': va_of_phys}

    def walk_list(self, root_va, max_nodes=200000):
        head = root_va + 0x188
        out = []
        cur = self.u64_va(head)
        seen = set()
        while cur and cur != head and len(out) < max_nodes:
            if cur in seen:
                break
            seen.add(cur)
            p = self.translate(cur)
            if p is None:
                out.append({'va': cur, 'phys': None, 'unmapped': True})
                break
            q = struct.unpack_from('<12Q', self.mm, p)
            out.append({'va': cur, 'phys': p, 'next': q[0], 'prev': q[1],
                        'async': q[2], 'magic': q[3], 'key': q[4],
                        'in2': q[10], 'owner': q[11]})
            cur = q[0]
        return out

def main():
    cmd = sys.argv[1] if len(sys.argv) > 1 else 'scan'
    g = GuestMem()
    if cmd == 'scan':
        nodes = g.nodes()
        info = g.setup(nodes)
        print('ram_base', hex(g.ram_base), 'L1', hex(g.l1_phys), 'L2', hex(g.l2_phys), 'L3', hex(g.l3_phys))
        print('root_va', hex(info['root_va']) if info['root_va'] else None)
        lst = g.walk_list(info['root_va'])
        from collections import Counter
        tags = Counter((n.get('key', 0) >> 32) & 0xffff for n in lst if 'key' in n)
        print('list len', len(lst), 'tags', {hex(k): v for k, v in tags.most_common(10)})
    elif cmd == 'list':
        data = json.load(open('/tmp/opencode/scan_state.json'))
        g.l1_phys = data['l1']; g.l2_phys = data['l2']; g.l3_phys = data['l3']; g.ram_base = data['ram_base']
        root = data['root']
        lst = g.walk_list(root)
        from collections import Counter
        tags = Counter((n.get('key', 0) >> 32) & 0xffff for n in lst if 'key' in n)
        print('list len', len(lst), 'tags', {hex(k): v for k, v in tags.most_common(10)})
    elif cmd == 'save':
        nodes = g.nodes()
        info = g.setup(nodes)
        json.dump({'l1': g.l1_phys, 'l2': g.l2_phys, 'l3': g.l3_phys,
                   'ram_base': g.ram_base, 'root': info['root_va']},
                  open('/tmp/opencode/scan_state.json', 'w'))
        print('saved', hex(g.l1_phys), hex(info['root_va']))
    elif cmd == 'va':
        data = json.load(open('/tmp/opencode/scan_state.json'))
        g.l1_phys = data['l1']; g.l2_phys = data['l2']; g.l3_phys = data['l3']; g.ram_base = data['ram_base']
        va = int(sys.argv[2], 0)
        n = int(sys.argv[3], 0) if len(sys.argv) > 3 else 0x100
        p = g.translate(va)
        print('phys', hex(p) if p else None)
        if p:
            b = g.mm[p:p+n]
            for i in range(0, n, 16):
                chunk = b[i:i+16]
                print(f"{va+i:012x}: " + ' '.join(f'{x:02x}' for x in chunk))
    elif cmd == 'read':
        off = int(sys.argv[2], 0)
        n = int(sys.argv[3], 0) if len(sys.argv) > 3 else 0x100
        b = g.pread(off, n)
        for i in range(0, n, 16):
            chunk = b[i:i+16]
            print(f"{off+i:012x}: " + ' '.join(f'{x:02x}' for x in chunk) + '  ' +
                  ''.join(chr(x) if 32 <= x < 127 else '.' for x in chunk))
    elif cmd == 'write':
        off = int(sys.argv[2], 0)
        data = bytes.fromhex(sys.argv[3])
        print("wrote", g.pwrite(off, data))

if __name__ == '__main__':
    main()
