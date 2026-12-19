> [!WARNING]
> **THIS PROJECT DOES NOT WORK.** There is no working exploit, kernel read/write (KRW), KASLR leak, SPTM bypass, jailbreak, or usable payload in this repository. Everything here is unfinished security research, diagnostic code, and static/live evidence. Crashes and panics are not exploitation. Check `STATUS.md` for details.

# Static analysis summary

## Scope and target

This document summarizes static facts extracted from the supplied firmware
images. Nothing in this analysis was measured on a live device. All addresses
are link-time static virtual addresses unless explicitly marked otherwise.

Target identity used throughout the evidence bundle:

- Device: iPhone 15 Pro Max, Apple model `iPhone16,2`, board `D84AP`
- SoC: A17 Pro (`H15.h`); MTE is not modeled for this target
- Baseline: iOS 27.0.1 (`24A446`), SPTM `820.0.22`, AppleAVE2 `913.43.1`
- Comparison build: iOS 27.2.1 (`24B119`) D84AP images where supplied

## Verified input images

All paths are relative to the `sptm/` directory. `tools/gen_evidence.py`
asserts these hashes and sizes before parsing; `tools/verify_evidence.py`
re-hashes the files independently.

| Input | Path | Size | SHA-256 | Mach-O UUID |
| --- | --- | ---: | --- | --- |
| SPTM 27.0.1 | `inputs/d84ap/v2701/sptm.t8122.release.bin` | 1,212,448 | `057ebf185f43c6eee453f868cee4791a1ae2076497d1bc4bf73c0f837ca0e839` | `ECD42FC1-59A0-3594-ABD1-9755A0A5D2DA` |
| SPTM 27.2.1 | `inputs/d84ap/v2721/sptm.t8122.release.bin` | 1,212,448 | `d96bd1c8f454235051b9cca7802f6415c1838febe460a68f190888f029c7af55` | `1A61BD1C-B182-305B-AF5B-7BF1DF6A584C` |
| SmartIO 27.0.1 | `inputs/d84ap/v2701/SmartIOFirmware_ASCv6.bin` | 1,140,592 | `3ae134fd6465d40bb2fe67a41fec22a13a6dd1ad7b4d692f9418762cc6e66a39` | `B45CBA9A-0ABA-3339-88EC-9C01E59C7976` |
| SmartIO 27.2.1 | `inputs/d84ap/v2721/SmartIOFirmware_ASCv6.bin` | 1,140,592 | `a89c6534ba5509e41368b342404ad8d1f2203dab932fe20e7dbaac9ea4c7585f` | `9556A6F5-789E-370C-B507-2787255C8D39` |
| DeviceTree 27.0.1 | `inputs/d84ap/v2701/DeviceTree.d84ap.bin` | 293,568 | `684df728dd257c2e9a11c422277b1066c26b066b89aa8e539b06abcd5d17168b` | n/a (Apple DT payload) |
| DeviceTree 27.2.1 | `inputs/d84ap/v2721/DeviceTree.d84ap.bin` | 293,528 | `567a4398cb92946f5597b998926ceb5d42afd459acebb7d588c1aa4fca2999d4` | n/a (Apple DT payload) |
| Kernelcache 27.0.1 | `../inputs/27.0.1_24A446.kernelcache.decoded` | 73,023,488 | `71d3232aff357cf0e26d7252230cbcbc366b1f48d902de3d7fa5c13feea6f243` | `4060C064-49CF-CA7A-653B-8AE3B2524400` |
| Kernelcache 27.2.1 | `../inputs/27.2_24B119.kernelcache.decoded` | 73,351,168 | `81d0d980adc3d05bbcfb013f2d2e676ef0ceea1974f664dc4f9d59c6dc01a254` | `527E5CB5-555D-8E6C-5355-296208968DE6` |
| Kernel symbols 27.0.1 | `../inputs/27.0.1_24A446.kernelcache.decoded.symbols.json` | 3,217,920 | `528c5033e32a5da68220a8e7968e8950deaf48f4fdccbe7b1181d99491a27f51` | n/a (42,860 symbols) |
| Kernel symbols 27.2.1 | `../inputs/27.2_24B119.kernelcache.decoded.symbols.json` | 3,253,081 | `33080df8c65d5381c434e989b5b5153e677ddfbec79614db3553143d80147fb5` | n/a (43,287 symbols) |

Method notes:

- SPTM and SmartIO Mach-O parsing and instruction disassembly use the
  Mach-O/section helpers and LLVM `llvm-objdump` (LLVM 21 toolchain).
- Kernelcache text is disassembled with GNU `aarch64-linux-gnu-objdump` 2.47
  over raw Mach-O segment/range extraction (`tools/kdisasm.py` helpers), with
  symbols loaded from the flat JSON symbol maps.
- DeviceTree properties are parsed directly from the Apple DeviceTree payload
  (`tools/dtparse.py`), not from a live runtime registry.

## SPTM GAPF function anchors and layout

Both SPTM images have Mach-O `__TEXT` base `0xfffffff027004000`.

| Item | 27.0.1 | 27.2.1 |
| --- | --- | --- |
| Enable range | `0xfffffff0270c5d34..0xfffffff0270c7334` (1,408 insns) | `0xfffffff0270c68f8..0xfffffff0270c8078` (1,504 insns) |
| Disable range | `0xfffffff0270c7620..0xfffffff0270c80c4` (681 insns) | `0xfffffff0270c8364..0xfffffff0270c8fc4` (792 insns) |
| Map entry stride | `0x10` | `0x18` |
| Entry max u16 | `entry + 0xc` | `entry + 0xc` |
| Entry active u16 | `entry + 0xe` | `entry + 0xe` |
| Entry lock byte | absent | `entry + 0x10` |
| Per-state lock byte | `state + 0xbf7` | `state + 0xbf7` |
| State config gate byte | `state + 0xc10` bit 0 | `state + 0xc10` bit 0 |
| State map index byte | `state + 0xc16` (`ldrb`) | `state + 0xc16` (`ldrb`) |
| Map global static pointer slot | `0xfffffff027101380` | `0xfffffff027101380` |

Anchor boundary raw words verified in `evidence/sptm_gapf.json` include the
function prologues (`7f2303d5`), epilogue BL words, and preceding/following
words. Selected verified instruction bytes:

- 27.0.1 enable: `mrs` at `0xfffffff0270c5d7c` (`08f83ed5`), state lock
  `casab` at `0xfffffff0270c5da4` (`097dea08`), global gate `ldrb [x8,#0x369]`
  at `0xfffffff0270c6024` (`08a54d39`), state gate `ldrb [x19,#0xc10]` at
  `0xfffffff0270c602c` (`68427039`), stride `lsl #4` at
  `0xfffffff0270c6040` (`0911098b`), active load at `0xfffffff0270c6044`,
  active store before limit check at `0xfffffff0270c604c`, max load at
  `0xfffffff0270c6050`.
- 27.2.1 enable: global gate read at `0xfffffff0270c6be8`, pre-entry state
  gate at `0xfffffff0270c6bf0`, entry-lock address arithmetic at
  `0xfffffff0270c6c54..0xfffffff0270c6c58`, entry-lock `casab` at
  `0xfffffff0270c6c34` (`487de908`), post-lock state gate at
  `0xfffffff0270c6c40`, `old >= limit` compare/branch at
  `0xfffffff0270c6c5c..0xfffffff0270c6c68`, active store at
  `0xfffffff0270c6c70`, entry unlock `caslb` at `0xfffffff0270c6cb4`.
- 27.2.1 disable: entry lock/unlock and post-lock gate recheck at
  `0xfffffff0270c88f8..0xfffffff0270c891c`, active load at
  `0xfffffff0270c8930`, zero-count branch at `0xfffffff0270c8934`
  (`292a0034`), decrement/store at `0xfffffff0270c8938..0xfffffff0270c893c`,
  entry unlock at `0xfffffff0270c8a6c`.
- The 27.2.1 violation-call site has `mov w0,#0x6000000` at
  `0xfffffff0270c7ffc` and a `bl` at `0xfffffff0270c8000` targeting
  `0xfffffff0270f59ac` (the 27.2.1 violation dispatch wrapper).

Both images contain an additional global gate byte read at static VA
`0xfffffff027101369` (`adrp`/`ldrb [x8,#0x369]`) before the `state + 0xc10`
gate. The file byte is zero in `__DATA,__bss`, but runtime semantics and value
are unresolved, so it is not modeled and must not be treated as a runtime zero.

### GAPF enable/disable patchdiff results

`tools/patchdiff.py` compares the disassembled ranges with branch targets and
ADR/ADRP operands normalized. The full instruction records are in
`evidence/patchdiff_enable_2701_vs_2721.json` and
`evidence/patchdiff_disable_2701_vs_2721.json`.

| Function | A insns | B insns | Changed blocks | Block kinds | Ratio |
| --- | ---: | ---: | ---: | --- | ---: |
| enable | 1,408 | 1,504 | 126 | 114 replace, 8 insert, 4 delete | 0.8173076923076923 |
| disable | 681 | 792 | 88 | 85 replace, 3 insert, 0 delete | 0.7970128988458928 |

The patchdiff is direct evidence of substantial code changes between the two
builds, not a standalone proof of what any branch does at runtime.

## State lifecycle, queue/controller, and TLB helper facts

These are static disassembly findings; they are not modeled by the host C11
model.

- **State lifecycle byte `state + 0xbf8`:** init requires `0`; successful init
  writes `1`; POWERUP success writes `3`; POWERDOWN success writes `2`; the
  controller takes a fast path when it reads `2`. The inline init block at
  `0xfffffff0270c5190` writes `1`, zeroes `c6a`/`c68`/`bfa`/`bf9` and the
  `0x50` bytes at `c18`, and checks CPU-private `S3_6_C15_C8_0` plus
  `[S3_6_C15_C11_1 + 0x14b8]` against `bf7`. The containing giant init/verify
  range `0xfffffff0270c46c8..0xfffffff0270c59ec` (1,225 insns) requires
  `bf8 == 0` and validates instances at stride `0x78` while `state+0xbbc != 0`.
- **Queue/controller `0xfffffff0270c2640`:** uses `state+0xbfa` as a spin bit,
  `state+0xc6a` as in-service/ack bitmask, `state+0xc68` as pending bitmask,
  `state+0xc6c` as selected/current slot index, and `state+0xbf9` as the
  round-robin fairness toggle. Slots are `0x28` bytes at `state+0xc18` and
  `state+0xc40`; the slot word at `+0x20` encodes dispatch type in bits
  `8..10` and control bits 14/15. Submit paths use slot0/bit0 (`c18`/`c68`)
  and slot1/bit1 (`c40`/`c68`), call the controller as
  `0xfffffff0270c2640(state, 0|1)`, and loop while `w0 == 0`. Slot dispatch
  runs only when `state+0xbf8 == 3`; otherwise it skips to the completion
  path.
  - Type `0`/`4` writes the slot word to `instance+0x80` for all instances.
  - When bit14 is set, type `1` also writes `(slot+8)<<2` to `instance+0x98`
    and `(slot+0x10)<<2` to `instance+0xa0`; it writes the slot word to
    `instance+0x80`.
  - Type `2` validates target index `slot+0x1c < state+0xbbc`, writes
    `slot+0x18` to target `+0x84`, and writes the word to target `+0x80`.
  - Bit15 with `(word & 0x600) == 0` and `state+0xc06` bit0 set zeroes
    `instance+0x600` for all instances; other types branch to fatal
    `0xfffffff0270c2964`. The controller then clears the selected `c68` bit,
    sets the selected `c6a` bit, stores `c6c`, and clears `bfa`.
- **Poller `0xfffffff0270c298c`:** uses poller table `0xfffffff02701e638`
  (stride `0x20`, type `<3`), timeout `0x270f` polls, instance stride `0x78`,
  and instance count `state+0xbbc`. Per-type checks use `instance+0x80`
  bit31 for poller types 0 and 2 and `instance+0x604` bit0 for type 1.
  Busy-waits use `CNTVCTSS_EL0`/`CNTFRQ_EL0`, `dsb sy`, and `wfe`;
  timeout/fatal paths call `0xfffffff0270f47b4`.
- **Queue helpers:** `t8110dart_tlb_flush_unlock` `0xfffffff0270c2478`
  validates `(state+0xbf4 & 0xfffe) == 0x100` else fatal, takes `state+0xbf7`,
  fast-paths when `bf8 == 2`, submits slot0 at `c18`/bit0, calls the controller
  until nonzero, then unlocks. `sptm_t8110dart_query_tlb`
  `0xfffffff0270c3340` validates DART id through sentinel table
  `0xfffffff027090910` (`0xffff`), checks instance `< state+0xbbc`, reads
  registers `+0x88/+0x8c` or `+0x90/+0x94` under `bf7`, writes
  `S3_6_C15_C11_1+0x1630`, sets pending bit0, and calls the controller.
  `sptm_t8110dart_sk_tlbi_request` `0xfffffff0270cbbac` checks `bf4 >= 0x202`,
  sets slot word bit15, selects via `state+0xc0a` bit0, schedules slot1
  `c40`/bit1, and calls the controller. `t8110dart_invalidate_tlb_by_dva`
  `0xfffffff0270c8d8c` checks `state+0xc04` bit0 and uses the same controller
  loop.
- **27.2.1 analog ranges:** controller
  `0xfffffff0270c3204..0xfffffff0270c3550`, poller
  `0xfffffff0270c3550..0xfffffff0270c37c8`, POWERUP
  `0xfffffff0270c68f8..0xfffffff0270c8078`, POWERDOWN
  `0xfffffff0270c8364..0xfffffff0270c8fc4`, giant verify
  `0xfffffff0270c528c..0xfffffff0270c65b0`.

## Violation resolver and string tables

`evidence/sptm_violation.json` records both file images and verifies raw bytes
at each resolver anchor and table entry.

### Resolver and descriptor table

- Resolver entry: 27.0.1 `0xfffffff0270f46b0`, 27.2.1 `0xfffffff0270f5868`.
- Violation dispatch wrapper: 27.0.1 `0xfffffff0270f47f4`, 27.2.1
  `0xfffffff0270f59ac`.
- Logging wrapper: 27.0.1 `0xfffffff0270f47b4`, 27.2.1 `0xfffffff0270f596c`.
- Resolver guard instructions include `ldrb w12,[x11]` and `tbz w12,#0` at
  27.0.1 `0xfffffff0270f4754`/`0xfffffff0270f4758` and 27.2.1
  `0xfffffff0270f590c`/`0xfffffff0270f5910`. These test descriptor byte
  `[descriptor + 0]` bit 0 before using the descriptor pointer word.
- Resolver path details: bootstrap-stage word `0xfffffff0271061c0` bit 18
  selects the early-boot violation log before logging via noreturn
  `0xfffffff0270f47b4`. A class top byte of `0x00` selects table
  `0xfffffff02701e8b8`, `0xff` selects `0xfffffff02701ec40`, and otherwise
  `topbyte - 1 <= 8` selects descriptor table
  `0xfffffff0270913a0 + (topbyte - 1)*0x20`; a clear descriptor flag bit0 logs
  `IOMMU with id %d not supported`, while an unrecognized class resolves
  `table[index]` to a string pointer and logs through the noreturn wrapper.
- Descriptor table base is `0xfffffff0270913a0`, stride `0x20`. Classes `1..9`
  use index `class - 1`. The class 6 descriptor is at
  `0xfffffff027091440` in both images; its pointer word at `+8` resolves with
  `+0x60` to the class 6 string table (`0xfffffff02701f268` in 27.0.1,
  `0xfffffff02701f270` in 27.2.1). The class 7 descriptor at
  `0xfffffff027091460` is all zero in both files.
- Descriptor pointer words `[descriptor + 8]` have file encodings such as
  `0x8000000001b208` (high 32 flag bits plus low 32 offset). The resolver
  tests flag bit0, loads `[desc+8]`, adds `0x60`, and indexes the low 24-bit
  violation index. The exact runtime relocation/fixup into canonical pointers
  is unresolved and must not be inferred from the file encoding.
- **All descriptor flag bytes `[descriptor + 0]` are zero in both file
  images.** Runtime initialization of those flags and the actual runtime
  dispatch path are unresolved. The class/index mapping is static resolver and
  string-table evidence only.
- Known noreturn call targets are 27.0.1 `0xfffffff0270f448c`,
  `0xfffffff0270f46b0`, `0xfffffff0270f47b4`, `0xfffffff0270f47d4`,
  `0xfffffff0270f47e4`, `0xfffffff0270f47f4` and 27.2.1 equivalents
  `0xfffffff0270f5644`, `0xfffffff0270f5868`, `0xfffffff0270f596c`,
  `0xfffffff0270f598c`, `0xfffffff0270f599c`, `0xfffffff0270f59ac`.
  Observed `0xfffffff0270f448c` paths end in an infinite `wfe; b .` at
  `0xfffffff0270f4688` or `brk #1` after `0xfffffff0270f46ac`; execution after
  these fatal calls is treated as unreachable unless a return mechanism is
  proven.

### String tables

| Table | 27.0.1 | 27.2.1 | Verified content |
| --- | --- | --- | --- |
| Class 0 | `0xfffffff02701e8b8` | `0xfffffff02701e8b8` | 54 entries, terminator `0xfffffff02701ea68`; entry 0 `VIOLATION_INVALID_PT`, entry 52 `VIOLATION_SIGN_ILLEGAL_KEY`, entry 53 `VIOLATION_AUTH_ILLEGAL_KEY` (`0x200000` flags; earlier entries `0x100000`) |
| Class 6 | `0xfffffff02701f268` | `0xfffffff02701f270` | 27.0.1: 41 entries, terminator `0xfffffff02701f3b0`, index 39 `VIOLATION_T8110_DART_SID_TRANSLATION_DISABLED`, index 40 `CPUTRACE` (`0x200000`), no `UNGANG_GAPF` string. 27.2.1: 42 entries, terminator `0xfffffff02701f3c0`, index 39 `VIOLATION_T8110_DART_SID_TRANSLATION_DISABLED`, index 40 `VIOLATION_T8110_DART_UNGANG_GAPF_RACE` (`0x100000`, string VA `0xfffffff02700b0b1`), index 41 `CPUTRACE` (`0x200000`) |
| Class `0xff` | `0xfffffff02701ec40` | `0xfffffff02701ec40` | 3 entries: `VIOLATION_INVALID_IO_PADDR`, `VIOLATION_INVALID_DT_RANGE`, `VIOLATION_INVALID_RESTRICTED_IO_PADDR`; following qword is nonzero data and is not an entry |

The 27.2.1 class 6 / index 40 mapping is therefore
`VIOLATION_T8110_DART_UNGANG_GAPF_RACE`. The 27.0.1 image lacks the
`VIOLATION_T8110_DART_UNGANG_GAPF_RACE` string entirely. The device skeleton
keeps 27.0.1 violation metadata as 0/NULL rather than borrowing the 27.2.1
mapping.

### GMMU/TLBI string evidence

Exact NUL-terminated string searches over the SPTM images verify:

| String | 27.0.1 present at | 27.2.1 present at |
| --- | --- | --- |
| `issue-gmmu-tlbis-at-retype` | `0xfffffff027005b25` | `0xfffffff027005c24` |
| `verify-gmmu-tlbis-at-sync` | absent | `0xfffffff027005c3f` |
| `gmmu-tlbi-verification-reg` | absent | `0xfffffff027005c59` |
| `gmmu-tlbi-verification-bit` | absent | `0xfffffff027005d04` |
| `enforce_iommu_id_valid` | `0xfffffff02701412b` | `0xfffffff0270145be` |

Both D84AP DeviceTrees lack `verify-gmmu-tlbis-at-sync`,
`gmmu-tlbi-verification-reg`, and `gmmu-tlbi-verification-bit`; only
`issue-gmmu-tlbis-at-retype = 1` is present at `/device-tree/arm-io/sgx`.
This is absence in firmware data, not a measured runtime value. Code in
27.2.1 is gated by a flag/string absent in 27.0.1 and likely disabled on D84AP,
but do not claim a runtime `= 0` value.

## Map-init, bootstrap-instance, and class-init static facts

These findings are static disassembly facts. They are not modeled by the host
C11 tests or device skeleton, and their runtime values remain `FILL:` items.

### Map-init globals and SecureDT paths

Map-init resolves runtime SecureDT through global pointer slot
`0xfffffff027090600` and first looks up `/chosen`. The supplied D84AP
DeviceTrees contain `/chosen/debug-enabled` but lack these keys:

- `dart-clock-protection`
- `dart-ps-wr-dis-entries`
- `dart-clock-gapf-ungang-count`
- `dart-gapf-sr-region`
- `dart-clock-gapf-ungang-entries`
- `clock-protection-slice-index`

Observed static writes (27.0.1; 27.2.1 map-init shifts by `+0xe5c`):

- `0xfffffff027101368`: written from `/chosen/debug-enabled` bit0 at
  `0xfffffff0270ccb10`.
- `0xfffffff027101369`: written at `0xfffffff0270ccb4c` (27.2.1
  `0xfffffff0270cd9a8`) when `dart-clock-protection` lookup succeeds.
- `0xfffffff02710136c`: receives the `count/6` quotient at
  `0xfffffff0270ccba4` for `dart-ps-wr-dis-entries`, requiring count `>5`,
  count `<0x4002`, and divisibility by 6 (`umull 0xaaaaaaab >> 34`).
- Arena globals `0xfffffff027101358` (base) and `0xfffffff027101360` (cursor)
  supply allocations. The `dart-ps-wr-dis-entries` copy buffer pointer is
  stored at `0xfffffff027101370`, byte `0xfffffff027101378` is zeroed, and
  `0xfffffff027101379` is written `1` at `0xfffffff0270ccc18` (27.2.1
  `0xfffffff0270cda74`) after parse/copy completion.
- `0xfffffff02710137c` receives the u32 from `dart-clock-gapf-ungang-count`.
  `dart-gapf-sr-region` requires length 8 and calls
  `0xfffffff0270e0544`. `dart-clock-gapf-ungang-entries` requires
  `count*0x10` bytes with count `<0x401`, allocates from the same arena, and
  stores the map pointer at global slot `0xfffffff027101380`.
- Sentinel table `0xfffffff027090910` has entries initialized to `0xffff`;
  map-init later scans `arm-io` compatible `dart,t8110` nodes and invokes
  bootstrap-instance `0xfffffff0270cd018`.

The global slot and gate bytes above are file-zero in `__DATA,__bss` or absent
from the supplied DeviceTree image. None may be treated as a runtime zero,
null pointer, or proof of runtime absence.

### Bootstrap-instance `0xfffffff0270cd018`

This function has exactly one normal return, `retab` at
`0xfffffff0270cf314`; all other exits are fatal/noreturn loggers, including
the canary-mismatch path `0xfffffff0270cf2e0` -> `0xfffffff0270a77e4` ->
noreturn `0xfffffff0270d0480..0xfffffff0270d04a4`. Helper
`0xfffffff0270d04a8` is a separate normal-return helper called at
`0xfffffff0270d0038` on the `vm-reserve` path with execution continuing at
`0xfffffff0270d003c`; it is not a tail-call exit.

Observed input validation and state setup (27.2.1 shifts by `+0xe64`):

- Requires nonzero context argument `x1`, parses `dart-options` with size 4,
  requires DART ID `< 0x100`, and requires sentinel
  `0xfffffff027090910[id] == 0xffff`.
- Parses the `instance` string, calls `0xfffffff0270e03c0`, stores the u16 id
  in the sentinel table, and allocates a `0xc80`-byte state object from arena
  `0xfffffff027101358`/`0xfffffff027101360`. State fields record name/id/
  context and computes `state+0xc0f` using `0xfffffff0270a7760` with length 8.
- Property lookup helper `0xfffffff0270b17d4` returns 1 on found with size and
  payload fields; SID properties are parsed via `0xfffffff0270d054c` into
  state fields `+0xa78`, `+0xa98`, `+0xab8`, `+0xad8`. Flags map as:
  `ignore-sid-count-mismatch` -> `state+0xc11`; `max-sids-in-mismatch` ->
  `state+0xbf0`; `remap`, `exclave-sids-only`, `sid`, and `exclave-sid` are
  validated with `0xfffffff0270d0678`. `sid-count` defaults to `0x10` with
  maximum `0x100` and lands at `state+0xbb0`; the SID mask loop
  `0xfffffff0270cf260..0xfffffff0270cf2dc` ORs `1 << i` into
  `state+8 + instance*0x78 + 0x2c + (i>>5)*4`.
- `dart-tunables-instance-%u` is parsed with the same helpers;
  `dual-vc-llt-workaround-%d` requires size 8 and writes `state+0xb88`/
  `state+0xb8c`.
- DAPF properties `dapf-instance-%d` and `allow-dram-apf-slices-%d` use the
  per-instance array at `state+8` (stride `0x78`): slice count at `+8`,
  descriptors at `+0x10` stride `0x40`, and allow-flag byte at `+0x38`.
  Fatal checks reference range/limit/DRAM-combination strings at
  `0xfffffff0270d032f`, `0xfffffff0270d0390`, `0xfffffff0270d04f6`,
  `0xfffffff0270d0d1`, `0xfffffff0270d01e`, and `0xfffffff0270d0429`.
- `piogw-ps-protection` requires nonzero size, multiple of `0xc`, and `<=0x3b`
  (up to 4 records); count is stored at `state+0xbcc`, and parsed u32 fields
  occupy `state+0xb58..0xb84` in 12-byte groups (`b58/b5c/b60`,
  `b64/b68/b6c`, `b70/b74/b78`, `b7c/b80/b84`).
- Clock-protection fields: `clock-protection-slice-index` requires
  `state+0xbbc * count * 4` bytes and scans global map table
  `0xfffffff027101380` entries of stride `0x10` (qword key `+0`, u32 slice
  `+8`, u16 count `+0xc`). A matching `(address, slice)` increments count,
  stores the entry index at `state+0xc16`, and writes `2` to the
  `state+0xc70` SR-region at the slice index under `dmb ish`.
  `clock-protection-wr-dis-id` requires `state+0xbbc * 2` bytes and
  `clock-protection-dart-state` requires `state+0xbbc` bytes; they fill
  per-instance bytes `+0x28/+0x29/+0x2a`, with optional entries mapped via
  `0xfffffff0270e2544` and `0xfffffff0270e0544(w1=1,w2=0)` into
  `[instance+0x228+i*8]`.
- `dart-ungang-shared-ps` sets `state+0xc10 = 1`. PIOGW/GAPF consistency checks
  couple global bytes and GAPF count: `0xfffffff027101379 == 1` with nonzero
  GAPF count fatals as `PS write disable: %s GAPF configuration` at
  `0xfffffff0270ceae8..0xfffffff0270ceb2c`; `0xfffffff027101379 != 1` plus
  clear `0xfffffff027101369` and nonzero count fatals as `Inconsistent` at
  `0xfffffff0270d0318`; set `0xfffffff027101369` with zero count fatals as
  `Missing` at `0xfffffff0270d03a8`.
- `vm-reserve` with `allow-vm-reserve-mapping` (`state+0xc13`) calls
  `0xfffffff0270d04a8` and copies qwords to `state+0xba0`/`state+0xba8`,
  requiring `start < end` else fatal `0xfffffff0270d0058`; without `c13` it
  zeroes `ba8`/`ba0`, and `retention`/`no-sleep` are mutually exclusive fatal
  at `0xfffffff0270d007c`.
- Other gates and fields: `0xfffffff027101368` gates
  `enable-perf-counters`; `ioa-parent` size `0x10` -> `+0xb30`; `vm-size`/
  `vm-base` range checks and stores at `b94`/`b90`; `vm-alignment` is
  normalized to a power of two; `ignore-secondary`, `allow-apf-sid-remap`,
  and `relaxed-rw-protections` map to `+0xc0c`/`+0xc0a`/`+0xc15`; `tz`
  (`0x38` bytes) maps to `+0xaf8`; `inclusive-tz-range` -> `+0xc0d`;
  `dart-options` bits map to `bfe` bit4, `c01` bits6/7, `c08`
  allow-pte-remap, `c09` pte-remap-carveout-only, `c03`/`c04` flush-by-dva,
  `c12` txm-secure-channel, `c14` avoid-tlbi-in-map, `c02` allow-mixed-bypass,
  `c05` noncompliant-dead-mappings, and `c07` clamp-tlimits; fields
  `bf6`/`bfb`/`bfc`/`bfd`/`bff` hold `dart-id`, `retention`, `no-sleep`,
  `enable-perf-counters`, and `real-time`.

### Big bootstrap init and class-init callback

- Big bootstrap init range `0xfffffff0270d9968..0xfffffff0270dcca0` (27.2.1
  `0xfffffff0270da804..0xfffffff0270ddb3c`, shift `+0xe9c`) checks bootstrap
  stage word `0xfffffff0271061c0` bits 9 and 11, validates argument `x1` page
  alignment (`x1 & 0x3fff == 0`) and `x1 >> 46 == 0`, initializes the 8-slot
  table at `0xfffffff027091110` via `0xfffffff0270e0018`, performs `ldsetl`
  updates on `0xfffffff0271061c0`, and calls class-init `0xfffffff0270e236c`
  only from `0xfffffff0270dbc84`, `0xfffffff0270dbc8c`, `0xfffffff0270dbc94`,
  `0xfffffff0270dbc9c`, and `0xfffffff0270dbca4` (27.2.1
  `0xfffffff0270dcb20/28/30/38/40`) with descriptor indexes `1,2,3,5,7`
  (classes `2,3,4,6,8`).
- Class-init callback `0xfffffff0270e236c` (27.2.1 `0xfffffff0270e3230`,
  shift `+0xec4`) checks bootstrap-stage bit 7 (fatal if set), derives
  descriptor `0xfffffff0270913a0 + index*0x20`, loads the callback at
  `[[desc+8]+8]`, and invokes it with `blraa` modifier `0xa51f`. It stores the
  return byte at `[desc+0]` or stores `1` when no callback exists. If flag bit0
  is clear it logs the `enforce_iommu_id_valid` path; if set it treats
  `[desc+8]` as a metadata pointer (`+0x50` u16, `+0x58` u64, `+0x10`
  callback, `+0x40` dispatch table, `+0x48`, `+0x38`, and helper
  `0xfffffff0270e3748`), and uses CPU-private `S3_6_C15_C8_0`/
  `S3_6_C15_C11_1` token bytes (`TPIDR_EL2` fallback when `C8_0` is zero) to
  write `[C11_1+0xb08]` and `[C11_1+0xa]`. Fatal log strings include
  `iommu_init_driver`, `IOMMU "%s" does not provide an XNU-facing dispatch table`,
  `IOMMU "%s" bootstrap failure`, and `Unexpected bootstrap stages...`.
- The 24 `ldsetl` writers to `0xfffffff0271061c0` per build were verified,
  including dynamic leaf writers `0xfffffff0270d38f8`/`0xfffffff0270d4794`
  called with mask `0x1000` from `0xfffffff0270b585c`/`0xfffffff0270b5860` and
  `0xfffffff0270b62ec`/`0xfffffff0270b62f0`. The runtime bit pattern remains
  `FILL: bootstrap stage word`.

None of these queue/bootstrap/map-init/class-init findings is represented in
the host model. See [theoretical-bypass.md](theoretical-bypass.md) for the
falsifiable hypothesis and exact runtime `FILL:` derivation procedures.

## DeviceTree static facts

Both D84AP DeviceTrees parse to 379 nodes and 95 string-flagged properties.
27.0.1 has 4,703 properties with raw length-field sum `0x2f8001d2a6`; 27.2.1
has 4,702 properties with sum `0x2f8001d2a2`. Identity properties resolve to
target type `D84`, sub-type/compatible `D84AP`, model `iPhone16,2`, product
name/description `iPhone 15 Pro Max`.

Selected static topology:

- `/device-tree/arm-io/sio`: 16 properties, 1 child, phandle `0x67`,
  compatible `iop,ascwrap-v6`, `iommu-parent = 0x6b`.
- `/device-tree/arm-io/sio/iop-sio-nub`: 6 properties, 1 child, phandle
  `0x68`; contains an empty `no-firmware-service` boolean property.
- `/device-tree/arm-io/sio/iop-sio-nub/sio-dma`: 4 properties, 0 children,
  phandle `0x69`, compatible `sio-dma-controller`.
- `/device-tree/arm-io/dart-sio`: 16 properties, 3 children, phandle `0x6a`,
  compatible `dart,t8110`, `instance = TRAD`, `dart-options = 0x25`,
  `page-size = 0x4000`, `sid-count = 0x10`, `vm-base = 0x10000000000`,
  `vm-size = 0x30000000000`.
- Mapper children under `dart-sio`: `mapper-sio` phandle `0x6b`,
  `mapper-aes` phandle `0x6c`, `mapper-admac` phandle `0x6d` (each 6
  properties, 0 children).
- `/device-tree/arm-io/admac-sio`: phandle `0xef`, `iommu-parent = 0x6d`.
- Phandle resolution verifies `sio` `iommu-parent 0x6b` ->
  `/device-tree/arm-io/dart-sio/mapper-sio` and `admac-sio` `0x6d` ->
  `/device-tree/arm-io/dart-sio/mapper-admac`.
- `/device-tree/arm-io/sgx`: 65 properties, `issue-gmmu-tlbis-at-retype = 1`.

Property differences between the two D84AP DeviceTrees are exactly four:

| Node | Property | Difference |
| --- | --- | --- |
| `/device-tree` | `device-tree-tag` | changed |
| `/device-tree` | `time-stamp` | changed |
| `/device-tree/baseband` | `imeisv` | changed (`0x19` in 27.0.1 vs `0x1a` in 27.2.1) |
| `/device-tree/product` | `has-virtualization` | present only in 27.0.1 |

Static topology shows a `dart,t8110` instance and mapper phandles behind the
SmartIO node. It does not prove runtime driver binding, which mapper is
registered at runtime, or that SmartIO DMA validation reaches SPTM.

## SmartIO firmware image static diff

`SmartIOFirmware_ASCv6.bin` is a standalone RTKit SmartIO firmware Mach-O. It
is distinct from the kernelcache `AppleSmartIOControl` and `AppleT8110DART`
driver code.

Both images are 1,140,592 bytes, with segments `__TEXT` (`vmaddr 0`, size
`0x1c000`, fileoff `0x1000`) and `__DATA` (`vmaddr 0x1c000`, size `0xf8000`,
fileoff `0x1d000`). Symbol table shape is identical: 154 symbols, 65 text
symbols, 60 unique text function ranges; aliases at `0x8634` (`bzero`),
`0x86ac` (`memset`), `0x87c8` (`memmove`). `_RTK_abort` is at `0x19740`
(27.0.1) / `0x19744` (27.2.1); `_RTK_thread_create` is at `0xc2a8`.

Key layout-aware findings:

- `__TEXT,__text` size changes from `0x1a4dc` to `0x1a4e0`; the inserted code
  is a 4-byte instruction at VA `0xc918` inside `_RTK_thread_create` (function
  offset `0x670`), raw bits `97fff222`, disassembling to `bl ADDR:0x91a0`.
- The helper at `0x91a0` is 28 identical bytes:
  `484238d51f057ef2a0000054084238d51f0140f2e0179f1ac0035fd6`.
  The immediately following 4 bytes are `9e420014` (27.0.1) / `9f420014`
  (27.2.1). The helper has 9 direct BL call sites in 27.0.1 and 10 in 27.2.1;
  the extra site is `0xc918` (`22f2ff97` in file byte order).
- Section moves from 27.2.1 to 27.0.1: `__TEXT,__cstring` `-0x4`,
  `__TEXT,__const` `-0x10`, `__TEXT,_rtk_mtab` `-0x20`. Qword deltas in
  data sections are consistent with moved pointers/offsets: `_rtk_mtab`
  74/82 qwords differ (all `+4`), `__DATA,__const` 26/139 differ (all `+4`),
  `__DATA,__data` 286/746 differ (274 `+4`, 12 `+0x20`; 292 differing bytes).
- Embedded metadata blob `[0x1204,0x1294)` is data, not code; a linear
  disassembler misreads it as instructions, so it is excluded from semantic
  comparison. Its 0x90 bytes differ in 17 positions (`+8` and `0x10..0x1f`,
  including the UUID field).
- `__TEXT,__const` version string changes from
  `RTKit_release-3514.0.15.release` to
  `RTKit_armv8_chinook_Oz_flto-3514.40.18.release`. Tail strings `tTxEhTTR` /
  `tTDPhTTR` shift in the section as recorded in
  `evidence/smartio_firmware.json`.

The layout-aware semantic diff (`tools/smartio_semantic.py`) canonicalizes
PC-relative data/branch references across the moved sections and excludes the
embedded blob. Result:

- Paired instructions: 26,097; equal instructions: 26,097; residual: 0.
- Sole insertion: `INSERT@0xc918`, `_RTK_thread_create` offset `0x670`,
  `bl ADDR:0x91a0`, raw bits `97fff222`.
- A naive `patchdiff.normalize_for_diff` comparison over the same text
  falsely reports 22 changed functions, 303 changed blocks, and 341 differing
  instructions (for example `_RTK_thread_create` 5 blocks/6 insns and
  `_RTK_abort` 9 blocks/11 insns). That method alone is insufficient for the
  shifted SmartIO layout.

The runtime security significance of the `_RTK_thread_create` call insertion
is not established by this static comparison.

## Kernel SmartIO DMA path summary

The kernelcache trace in `evidence/smartio_dma.json` and
`.work/smartio_trace.md` verifies direct BL call sites and symbol names for
the kernel `AppleSmartIOControl` and `AppleT8110DART` methods in both builds
(21 direct call sites each). It also verifies static strings (`map-range`,
`dmashim`, `device-type`, `enable-shim-power-gating`, `shim-power-gate`) and a
16-byte global data table sample at `0xfffffff0080904d8` (27.0.1) /
`0xfffffff0080a2ac8` (27.2.1); runtime semantics of that table are unresolved.

The primary `_getDARTMapping` implementation at 27.0.1
`0xfffffff0096575a8` / 27.2.1 `0xfffffff00969d9f8` carries only the synthetic
symbol `_OUTLINED_FUNCTION_0_3`; the matching `.cold.1` symbol carries the
C++ `_getDARTMapping` name. Call context and cold path support the identity
but do not make the primary symbol name directly exported.

See [smartio-dma-path.md](smartio-dma-path.md) for the full path discussion
and explicit limits.

## Explicit static-analysis limits

- Static disassembly and byte checks do not prove runtime reachability,
  branch behavior under data-dependent inputs, or hardware concurrency.
- All SPTM addresses require an unknown KASLR slide to become runtime VAs.
- The global gate byte `0xfffffff027101369`, completion byte
  `0xfffffff027101379`, map global pointer slot `0xfffffff027101380`,
  map-init counters/pointers, descriptor flag bytes, SecureDT property
  presence, bootstrap-stage word, state lifecycle/queue fields, and heap/state
  pointers are file-zero or absent runtime values and remain `FILL:` unknowns.
- State lifecycle/queue/controller/poller, map-init, bootstrap-instance, big
  bootstrap init, and class-init findings are static-only. Host tests simulate
  GAPF enable/disable ordering for the 27.0.1/27.2.1 profiles over synthetic
  memory, not these systems.
- Observed paths after noreturn/fatal helpers are treated as unreachable
  unless a return mechanism is proven; no security effect may be inferred
  past such a call.
- No claim is made that the T8110 GAPF race is externally triggerable, that
  runtime configuration and descriptor dispatch reach the relevant paths, or
  that any counter anomaly yields a protection bypass. The theoretical bypass
  hypothesis and falsification criteria are in
  [theoretical-bypass.md](theoretical-bypass.md).
