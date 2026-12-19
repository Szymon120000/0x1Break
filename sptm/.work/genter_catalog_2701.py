#!/usr/bin/env python3
"""Complete 4-byte-aligned GENTER (0x00201420) wrapper catalog for 27.0.1.

Read-only static analysis of the local decoded kernelcache.  Finds every
aligned GENTER#0 instruction (plus any non-zero imm5 encodings and unaligned
byte-pattern false positives), reconstructs each generated wrapper's x16
selector from movz/movk/mov w16,w0 sequences, classifies full/light/dynamic/
trap wrappers, and maps direct branch callers (B/BL/conditional) plus raw
data-qword references.

Output is deterministic; no runtime values are inferred.
"""
import bisect
import json
import struct
import sys
from collections import Counter, defaultdict

sys.path.insert(0, 'tools')
from macho import MachO

KC = '../inputs/27.0.1_24A446.kernelcache.decoded'
SYMS = '../inputs/27.0.1_24A446.kernelcache.decoded.symbols.json'
SPTM_BIN = 'inputs/d84ap/v2701/sptm.t8122.release.bin'
m = MachO(KC)
sptm = MachO(SPTM_BIN)
sptm_base = sptm.segments[0].vmaddr
syms = {int(k): v for k, v in json.load(open(SYMS)).items()}
sym_addrs = sorted(syms)


def sptm_qword(va):
    off = sptm.vm_to_fileoff(va)
    return struct.unpack_from('<Q', sptm.data, off)[0]


def sptm_decrypt_ptr(v):
    """Decode a dyld-chained authenticated rebase pointer qword."""
    if not v:
        return None
    off = v & 0xffffffff
    return {
        'target': sptm_base + off,
        'offset': off,
        'auth': (v >> 63) & 1,
        'bind': (v >> 62) & 1,
        'next': (v >> 51) & 0x7ff,
        'key': (v >> 49) & 3,
        'addrdiv': (v >> 48) & 1,
        'diversity': (v >> 32) & 0xffff,
    }


# SPTM dispatcher handler table: 5 rows x 7 columns at 0xfffffff02701f460.
# Rows are selected by template+0x20 (calling domain, runtime FILL: in file);
# columns are selected by token bits63:56 (top byte, must be < 7).
HANDLER_TABLE_ADDR = 0xfffffff02701f460
handler_table = []
for row in range(5):
    r = []
    for col in range(7):
        q = sptm_qword(HANDLER_TABLE_ADDR + row * 0x38 + col * 8)
        r.append(sptm_decrypt_ptr(q))
    handler_table.append(r)
TEMPLATE_TABLE_ADDR = 0xfffffff027091fb0
template_domain_file = [sptm.data[sptm.vm_to_fileoff(TEMPLATE_TABLE_ADDR + row * 0x40 + 0x20)]
                       for row in range(8)]


def nearest_sym(va):
    i = bisect.bisect_right(sym_addrs, va)
    if i == 0:
        return None
    a = sym_addrs[i - 1]
    return a, syms[a], va - a


def symstr(va):
    r = nearest_sym(va)
    if not r:
        return '?'
    return f'{r[1]}+{r[2]:#x}'


def word(va):
    off = m.vm_to_fileoff(va)
    if off is None:
        return None
    return struct.unpack_from('<I', m.data, off)[0]


def decode_branch(w, pc):
    if (w & 0xfc000000) == 0x14000000:
        imm = w & 0x3ffffff
        if imm & (1 << 25):
            imm -= 1 << 26
        return 'b', (pc + (imm << 2)) & 0xffffffffffffffff
    if (w & 0xfc000000) == 0x94000000:
        imm = w & 0x3ffffff
        if imm & (1 << 25):
            imm -= 1 << 26
        return 'bl', (pc + (imm << 2)) & 0xffffffffffffffff
    # B.cond
    if (w & 0xff000010) == 0x54000000:
        imm = (w >> 5) & 0x7ffff
        if imm & (1 << 18):
            imm -= 1 << 19
        return 'b.cond', (pc + (imm << 2)) & 0xffffffffffffffff
    # CBZ/CBNZ 64-bit/32-bit
    if (w & 0x7e000000) == 0x34000000:
        imm = (w >> 5) & 0x7ffff
        if imm & (1 << 18):
            imm -= 1 << 19
        return 'cbz/cbnz', (pc + (imm << 2)) & 0xffffffffffffffff
    # TBZ/TBNZ
    if (w & 0x7e000000) == 0x36000000:
        imm = (w >> 5) & 0x3fff
        if imm & (1 << 13):
            imm -= 1 << 14
        return 'tbz/tbnz', (pc + (imm << 2)) & 0xffffffffffffffff
    return None


def decode_adrp(w, pc):
    if (w & 0x9f000000) != 0x90000000:
        return None
    rd = w & 31
    imm = (((w >> 5) & 0x7ffff) << 2) | ((w >> 29) & 3)
    if imm & (1 << 20):
        imm -= 1 << 21
    return rd, (((pc & ~0xfff) + (imm << 12)) & 0xffffffffffffffff)


def decode_mov_x16(w):
    # MOVZ/MOVK x16 or w16.  sf=1 for x; sf=0 clears upper 32 bits.
    if (w & 0xff80001f) == 0xd2800010:
        hw = (w >> 21) & 3
        imm = (w >> 5) & 0xffff
        return 'movz64', imm << (16 * hw), hw
    if (w & 0xff80001f) == 0x52800000 | 16:
        hw = (w >> 21) & 3
        imm = (w >> 5) & 0xffff
        return 'movz32', imm << (16 * hw), hw
    if (w & 0xff80001f) == 0xf2800010:
        hw = (w >> 21) & 3
        imm = (w >> 5) & 0xffff
        return 'movk64', imm, hw
    if (w & 0xff80001f) == 0x72800010:
        hw = (w >> 21) & 3
        imm = (w >> 5) & 0xffff
        return 'movk32', imm, hw
    # mov x16, #imm aliases sometimes encode ORR with xzr, or MOVN.
    if (w & 0xff80001f) == 0x92800010:  # movn x16
        hw = (w >> 21) & 3
        imm = (w >> 5) & 0xffff
        return 'movn64', ~(imm << (16 * hw)) & 0xffffffffffffffff, hw
    return None


segs = list(m.segments)
exec_segs = [s for s in segs if s.name in ('__PRELINK_TEXT', '__TEXT_EXEC')]
data_segs = [s for s in segs if s.name not in ('__TEXT', '__TEXT_EXEC',
                                               '__PRELINK_TEXT', '__PRELINK_INFO')]

# 1. Scan all aligned/non-aligned GENTER#0 and GENTER#imm5 encodings.
aligned = []
unaligned = []
imm_nonzero = []
for seg in exec_segs:
    start = seg.fileoff
    end = seg.fileoff + seg.filesize
    # GENTER#imm5: base 0x00201420 with imm5 in low 5 bits.
    i = start
    while True:
        # scan word-aligned positions for base mask
        if i + 4 > end:
            break
        if i % 4:
            break
        i += 4
    for off in range(start, end - 3, 4):
        w = struct.unpack_from('<I', m.data, off)[0]
        if (w & 0xffffffe0) == 0x00201420:
            va = seg.vmaddr + (off - start)
            if w == 0x00201420:
                aligned.append((seg.name, va))
            else:
                imm_nonzero.append((seg.name, va, w & 0x1f))
    # byte-pattern scan for unaligned exact 0x00201420 (little-endian bytes)
    pat = b'\x20\x14\x20\x00'
    j = start
    while True:
        j = m.data.find(pat, j, end)
        if j < 0:
            break
        va = seg.vmaddr + (j - start)
        if (va & 3) != 0:
            unaligned.append((seg.name, va))
        j += 1

print('GENTER catalog for 27.0.1 24A446 kernelcache')
print(f'executable segments scanned: {[s.name for s in exec_segs]}')
print(f'aligned GENTER #0 instructions: {len(aligned)}')
print(f'aligned GENTER nonzero-imm5 instructions: {len(imm_nonzero)}')
for n, va, imm in imm_nonzero:
    print(f'  GENTER imm5={imm:#x} {n} {va:#x}')
print(f'unaligned GENTER byte-pattern false positives: {len(unaligned)}')
for n, va in unaligned:
    print(f'  false-positive {n} {va:#x}')

# 2. Reconstruct wrapper bounds/kind/token per site.
def find_start(gva):
    # nearest preceding pacibsp (d503237f) or bti c (d503245f) within 0x60
    for back in range(0, 0x64, 4):
        a = gva - back
        w = word(a)
        if w in (0xd503237f, 0xd503245f):
            return a, w
    return None, None


sites = []
for segname, gva in aligned:
    st, stw = find_start(gva)
    entry = {
        'seg': segname, 'genter': gva, 'start': st,
        'start_word': stw, 'token': None, 'pre': [], 'post': [],
        'guard': False, 'kind': 'unknown',
    }
    if st is not None:
        a = st
        token = None
        dynamic = False
        dyn_hi = 0
        pre_bls = []
        while a < gva:
            w = word(a)
            if w is None:
                break
            br = decode_branch(w, a)
            if br and br[0] == 'bl':
                pre_bls.append((a, br[1]))
            d = decode_adrp(w, a)
            if d and d[1] == 0xfffffff007d93000:
                entry['guard'] = True
            mv = decode_mov_x16(w)
            if mv:
                typ, imm, hw = mv
                if typ in ('movz64', 'movz32'):
                    token = imm
                elif typ in ('movk64', 'movk32'):
                    if token is None:
                        token = 0
                    mask = ~(0xffff << (16 * hw)) & 0xffffffffffffffff
                    token = (token & mask) | (imm << (16 * hw))
                elif typ == 'movn64':
                    token = imm
            if (w & 0xffffffe0) == 0x2a0003e0:  # mov w16,w0 (Rd=16)
                dynamic = True
                token = None
            if (w & 0xfffffff0) == 0xaa0003f0 and (w & 31) == 16:
                # mov x16,xN -- unexpected; record raw
                entry['mov_x16_other'] = True
            a += 4
        entry['pre'] = pre_bls
        if dynamic:
            # recover movk x16 high immediate directly from words
            hi = 0
            a = st
            while a < gva:
                w = word(a)
                if (w & 0xff80001f) == 0xf2800010:
                    hw = (w >> 21) & 3
                    imm = (w >> 5) & 0xffff
                    hi |= imm << (16 * hw)
                a += 4
            entry['token'] = ('dynamic_w0', hi)
        else:
            entry['token'] = ('const', token)
    # decode post-GENTER instructions until branch/tenter/return, then follow
    # an unconditional B to its target (standard stubs branch over tenter).
    a = gva + 4
    bls = []
    seq = []
    br_target = None
    for _ in range(8):
        w = word(a)
        if w is None:
            break
        br = decode_branch(w, a)
        seq.append((a, w, br))
        if br and br[0] == 'bl':
            bls.append((a, br[1]))
        if br and br[0] == 'b':
            br_target = br[1]
        if w in (0xd65f03c0, 0xd65f0fff):  # ret / retab
            break
        if w in (0xd4e00000,):  # tenter #0
            break
        a += 4
    post_target_words = []
    if br_target is not None:
        t = br_target
        # inspect first few instructions at branch target up to retab/tenter
        for _ in range(6):
            w = word(t)
            if w is None:
                break
            br = decode_branch(w, t)
            post_target_words.append((t, w, br))
            if br and br[0] == 'bl':
                bls.append((t, br[1]))
            if w in (0xd65f03c0, 0xd65f0fff, 0xd4e00000):
                break
            t += 4
    entry['post_seq'] = seq
    entry['post_target'] = br_target
    entry['post_target_words'] = post_target_words
    entry['post'] = bls
    # classify
    pre_targets = [t for _, t in entry['pre']]
    post_targets = [t for _, t in entry['post']]
    is_light_dyn = False
    if dynamic:
        entry['kind'] = 'dynamic'
    elif stw == 0xd503245f:
        entry['kind'] = 'fixed'
    elif 0xfffffff00a78f9e4 in pre_targets and 0xfffffff00a78fa50 in post_targets:
        entry['kind'] = 'full'
    elif (not pre_targets and not post_targets and stw == 0xd503237f
          and br_target is not None and word(br_target) == 0xd65f0fff):
        entry['kind'] = 'light'
    else:
        entry['kind'] = 'other'
    sites.append(entry)


def stub_bounds(st, gva, all_starts):
    """Exact static stub bounds by CFG walk, honoring branches/guard fallback.

    Stops at ret/retab/brk, self-loop, or a new bti/pacibsp/pacibsp function
    start distinct from the wrapper start.  Also never crosses a later
    aligned GENTER wrapper start.
    """
    if st is None:
        return st, gva
    next_site = [x for x in all_starts if x > st]
    limit = (next_site[0] - 4) if next_site else (st + 0x200)
    limit = min(limit, st + 0x200)
    pending = [st]
    seen = set()
    end = st
    while pending:
        pc = pending.pop()
        if pc < st or pc > limit or pc in seen:
            continue
        seen.add(pc)
        w = word(pc)
        if w is None:
            continue
        if pc != st and w in (0xd503245f, 0xd503237f):
            continue
        end = max(end, pc)
        if w in (0xd65f03c0, 0xd65f0fff, 0xd4200020):
            continue
        br = decode_branch(w, pc)
        if br:
            typ, tgt = br
            if typ == 'bl':
                pass
            elif typ == 'b':
                if tgt == pc:
                    continue
                if st <= tgt <= limit:
                    pending.append(tgt)
                continue
            else:
                if st <= tgt <= limit:
                    pending.append(tgt)
        pending.append(pc + 4)
    return st, end


all_starts = sorted({s['start'] for s in sites if s['start'] is not None})
for s in sites:
    s['end'] = stub_bounds(s['start'], s['genter'], all_starts)[1]


def token_fields(tok):
    if tok is None:
        return None
    if tok[0] == 'const':
        v = tok[1]
        if v is None:
            return None
        # low32 is the selector for fixed constant tokens
        return {'kind': 'const', 'value': v, 'topbyte': (v >> 56) & 0xff,
                'byte6': (v >> 48) & 0xff, 'byte4': (v >> 32) & 0xff,
                'low32': v & 0xffffffff}
    # dynamic wrapper: high prefix | w0; w0 supplies bits31:0 only
    hi = tok[1]
    return {'kind': 'dynamic', 'hi': hi, 'topbyte': (hi >> 56) & 0xff,
            'byte6': (hi >> 48) & 0xff, 'byte4': (hi >> 32) & 0xff,
            'low32': 'w0'}


def token_row_targets(tok):
    f = token_fields(tok)
    if f is None:
        return None
    tb, dom = f['topbyte'], f['byte6']
    out = []
    for row in range(5):
        if tb >= 7 or dom > 4:
            out.append('INVALID')
        elif row == 1 and tb == 2:
            out.append('SPECIAL:0x270e4168->0x2709a528')
        elif tb >= 7:
            out.append('INVALID_TOPBYTE')
        else:
            e = handler_table[row][tb]
            out.append(f'{e["target"]:#x}' if e else 'NULL')
    return out


print('\nkind counts:', dict(Counter(s['kind'] for s in sites)))
print('wrapper bounds:')
for s in sorted(sites, key=lambda x: (x['start'] or 0)):
    tok = s['token']
    if tok is None:
        tstr = 'NONE'
    elif tok[0] == 'const':
        tstr = f'{tok[1]:#018x}' if tok[1] is not None else 'NONE'
    else:
        tstr = f'({tok[1]:#x} | w0)'
    f = token_fields(tok)
    fstr = (f' tb={f["topbyte"]:#x} b6={f["byte6"]:#x} b4={f["byte4"]:#x} '
            f'low={f["low32"] if isinstance(f["low32"], str) else hex(f["low32"])}') if f else ''
    rows = token_row_targets(tok)
    rstr = (' rows=' + ','.join(rows)) if rows else ''
    print(f"SITE start={s['start']:#x} end={s['end']:#x} size={s['end']-s['start']+4:#x} "
          f"genter={s['genter']:#x} kind={s['kind']:7s} "
          f"token={tstr}{fstr}{rstr} guard={s['guard']} "
          f"pre={[hex(t) for _, t in s['pre']]} "
          f"post={[hex(t) for _, t in s['post']]}")

print('\nSPTM handler table 0xfffffff02701f460 (5x7, chained auth-rebase, div=0xc231):')
for row in range(5):
    cells = []
    for col in range(7):
        e = handler_table[row][col]
        cells.append(f'c{col}={e["target"]:#x}' if e else f'c{col}=-')
    print(f'  row{row}: ' + ' '.join(cells))
print('template+0x20 file bytes (runtime FILL:):',
      [f'{b:#x}' for b in template_domain_file])

# 3. Direct branch callers to wrapper start.
func_starts = {s['start']: s for s in sites if s['start'] is not None}
callers = defaultdict(list)
branch_refs = defaultdict(list)
for seg in exec_segs:
    off = seg.fileoff
    for idx in range(seg.filesize // 4):
        pc = seg.vmaddr + idx * 4
        w = struct.unpack_from('<I', m.data, off + idx * 4)[0]
        br = decode_branch(w, pc)
        if not br:
            continue
        typ, tgt = br
        if tgt in func_starts:
            branch_refs[typ].append((tgt, pc))
            if typ == 'bl':
                callers[tgt].append(pc)

# 4. Raw qword data references to wrapper starts.
data_refs = defaultdict(list)
for seg in data_segs:
    off = seg.fileoff
    for idx in range(seg.filesize // 8):
        v = struct.unpack_from('<Q', m.data, off + idx * 8)[0]
        if v in func_starts:
            data_refs[v].append(seg.vmaddr + idx * 8)

print('\nBranch-type reference counts to wrapper starts:',
      {k: len(v) for k, v in sorted(branch_refs.items())})
print('Wrapper starts with conditional/cbz/tbz references (potential jumps):')
for typ in ('b.cond', 'cbz/cbnz', 'tbz/tbnz'):
    for tgt, pc in sorted(branch_refs.get(typ, [])):
        print(f'  {typ} {pc:#x} {symstr(pc)} -> {tgt:#x}')

print('\nWrapper callers (direct BL):')
for s in sorted(sites, key=lambda x: (x['start'] or 0)):
    st = s['start']
    tok = s['token']
    if tok is None:
        tstr = 'NONE'
    elif tok[0] == 'const':
        tstr = f'{tok[1]:#x}' if tok[1] is not None else 'NONE'
    else:
        tstr = f'({tok[1]:#x}|w0)'
    cs = sorted(callers.get(st, []))
    refs = sorted(data_refs.get(st, []))
    print(f'  start={st:#x} end={s["end"]:#x} kind={s["kind"]} token={tstr} '
          f'callers={len(cs)} datarefs={len(refs)}')
    for c in cs:
        print(f'    bl {c:#x} in {symstr(c)}')
    for r in refs:
        print(f'    data {r:#x}')
    for typ in ('b', 'b.cond', 'cbz/cbnz', 'tbz/tbnz'):
        for tgt, pc in branch_refs.get(typ, []):
            if tgt == st:
                print(f'    {typ} {pc:#x} in {symstr(pc)}')

# 5. Token-group summary for constant tokens, with dispatcher field decode.
by_tok = defaultdict(list)
for s in sites:
    if s['token'] and s['token'][0] == 'const':
        by_tok[s['token'][1]].append(s)
print('\nDistinct constant tokens:', len(by_tok))
print('Dynamic token templates:')
for s in sites:
    if s['token'] and s['token'][0] != 'const':
        f = token_fields(s['token'])
        print(f'  start={s["start"]:#x} token=({f["hi"]:#x}|w0) '
              f'tb={f["topbyte"]:#x} b6={f["byte6"]:#x} b4={f["byte4"]:#x} '
              f'rows={",".join(token_row_targets(s["token"]))}')
print('Token field family groups (topbyte/byte6/byte4):')
fam = defaultdict(list)
for t in sorted(by_tok):
    f = token_fields(('const', t))
    fam[(f['topbyte'], f['byte6'], f['byte4'])].append(t)
for key in sorted(fam):
    ts = fam[key]
    print(f'  topbyte={key[0]:#x} byte6={key[1]:#x} byte4={key[2]:#x}: '
          f'count={len(ts)} values={",".join(hex(x) for x in ts[:12])}'
          f'{"..." if len(ts)>12 else ""}')
low = sorted(t for t in by_tok if 0 <= t <= 0x3f)
print('Low small tokens (0x0..0x3f):', [f'{t:#x}' for t in low])
for t in sorted(by_tok):
    ss = by_tok[t]
    f = token_fields(('const', t))
    cs = sorted({c for s in ss for c in callers.get(s['start'], [])})
    rts = token_row_targets(('const', t))
    print(f'TOKEN {t:#x}: sites={len(ss)} tb={f["topbyte"]:#x} '
          f'dom={f["byte6"]:#x} b4={f["byte4"]:#x} lo={f["low32"]:#x} '
          f'rows={",".join(rts)} callers={len(cs)} '
          f'{" ".join(sorted({symstr(c).split("+")[0] for c in cs}))}')
