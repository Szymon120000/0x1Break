> [!WARNING]
> **THIS PROJECT DOES NOT WORK.** There is no working exploit, kernel read/write (KRW), KASLR leak, SPTM bypass, jailbreak, or usable payload in this repository. Everything here is unfinished security research, diagnostic code, and static/live evidence. Crashes and panics are not exploitation. Check `STATUS.md` for details.

# Theoretical SPTM bypass: static facts, host-model limits, and falsifiable criteria

## Status and claim boundary

This document describes a **falsifiable theoretical hypothesis** derived from
the supplied D84AP firmware. It is not a working exploit, not a demonstrated
bypass, and not a live-device report.

- Target: iPhone 15 Pro Max (`iPhone16,2`), `D84AP`, A17 Pro, iOS 27.0.1
  (`24A446`), SPTM `820.0.22`.
- Comparison target: D84AP iOS 27.2.1 (`24B119`).
- No live kernel read/write/call primitive, SPTM KASLR slide, runtime state
  address, heap pointer, or device-side validation exists in this project.
- A future integration may assume only an abstract `kread64`/`kwrite64`/`kcall`
  boundary supplied by 0x1Break after that boundary is independently validated.
  The 0x1Break placeholder in this repository implements none of those
  operations.
- Every runtime-unknown value or offset is a `FILL:` item with an exact
  derivation procedure in [Runtime FILL residue](#runtime-fill-residue).
- A18 Pro / `iPhone17,2` observations are not available locally and are
  **secondary hypotheses only**; nothing from another SoC/device may substitute
  for D84AP evidence.

Labels used below:

- **STATIC**: re-derived from supplied D84AP images and disassembly extracts.
- **MODEL**: observed only in the host semantic model or skeleton tests.
- **HYPOTHESIS**: unvalidated interpretation or proposed causal step.
- **FILL:** unknown at runtime; must be derived as specified before use.

## What is statically established

All addresses are link-time static VAs; runtime VAs require
`FILL: SPTM KASLR slide`.

### Core locking-scope defect (**STATIC**)

The 27.0.1 GAPF enable range `0xfffffff0270c5d34..0xfffffff0270c7334` and
disable range `0xfffffff0270c7620..0xfffffff0270c80c4` use:

| Item | 27.0.1 | 27.2.1 |
| --- | --- | --- |
| Per-state lock | `state + 0xbf7` | `state + 0xbf7` |
| State config gate | `state + 0xc10` bit 0 | `state + 0xc10` bit 0 |
| Per-state map index | `state + 0xc16` | `state + 0xc16` |
| Shared map pointer slot | `0xfffffff027101380` (file zero) | `0xfffffff027101380` (file zero) |
| Entry stride | `0x10` | `0x18` |
| Entry max u16 | `entry + 0xc` | `entry + 0xc` |
| Entry active u16 | `entry + 0xe` | `entry + 0xe` |
| Per-entry lock | absent | `entry + 0x10` |

27.0.1 enable reads the active count, adds one, stores the result, and only
then checks the max limit; disable subtracts one without a zero check and can
wrap `0 -> 0xffff`. The lock protects only one state object, while a map entry
reached through the shared global pointer could be used by more than one
state object.

27.2.1 adds a per-entry lock at `entry + 0x10`, checks `old >= limit` before
storing on enable, checks `active == 0` on disable, and treats a clear state
gate on the post-entry-lock recheck as a fatal configuration inconsistency. A
clear pre-entry-lock gate remains a benign skip. The violation call site
`0xfffffff0270c8000` targets `0xfffffff0270f59ac`, and static resolver/table
evidence maps class `6`, index `40` to
`VIOLATION_T8110_DART_UNGANG_GAPF_RACE` in 27.2.1.

Both builds also read global byte `0xfffffff027101369` before the
`state + 0xc10` gate. It is zero in the file image only; its runtime value is
`FILL: global gate 0xfffffff027101369`.

Static map-init evidence shows how multiple states can be associated with an
existing matching map entry: on key/field match (`entry+0 == x23`,
`entry+8 == w11`), the max field `entry+0xc` is incremented and a slot index
is written to `state+0xc16`. The runtime key values and resulting sharing are
`FILL: map entry contents` and `FILL: map index`.

### Shared-entry lifecycle and bootstrap gates (**STATIC**)

The static extracts add the following facts; these are not modeled by the host
tests:

- **State lifecycle:** `state+0xbf8` is `0` before init, becomes `1` on init
  success, `3` on POWERUP success, and `2` on POWERDOWN success. The controller
  fast-paths when it reads `2` and runs slot dispatch only when it reads `3`.
- **Queue/controller:** `0xfffffff0270c2640` uses `state+0xbfa` as a
  spin bit, `state+0xc6a` as an in-service/ack bitmask, `state+0xc68` as a
  pending bitmask, `state+0xc6c` as the selected slot index, and
  `state+0xbf9` as a fairness toggle. Two 0x28-byte slots sit at
  `state+0xc18` and `state+0xc40`; slot words at `+0x20` select dispatch types
  through bits `8..10`. Callers loop while controller returns `w0 == 0`.
- **Poller:** `0xfffffff0270c298c` uses poller table
  `0xfffffff02701e638` (stride `0x20`, type `<3`), timeout `0x270f` polls,
  instance stride `0x78`, and `state+0xbbc` instance count. Busy-waits use
  `dsb sy`, `CNTVCTSS_EL0`, `CNTFRQ_EL0`, and `wfe`; timeout/fatal paths call
  `0xfffffff0270f47b4`.
- **Map-init globals:** Map-init resolves SecureDT through runtime pointer
  slot `0xfffffff027090600` and looks up `/chosen` first. Supplied D84AP
  DeviceTrees contain `/chosen/debug-enabled`, but lack
  `dart-clock-protection`, `dart-ps-wr-dis-entries`,
  `dart-clock-gapf-ungang-count`, `dart-gapf-sr-region`,
  `dart-clock-gapf-ungang-entries`, and `clock-protection-slice-index`.
  Map-init writes globals `0xfffffff027101368` (from debug-enabled),
  `0xfffffff027101369` (at `0xfffffff0270ccb4c`), `0xfffffff02710136c`
  (count/6), `0xfffffff027101370`, `0xfffffff027101378`,
  `0xfffffff027101379` (completion at `0xfffffff0270ccc18`),
  `0xfffffff02710137c` (GAPF count), and `0xfffffff027101380` (map pointer).
  The `dart-ps-wr-dis-entries` path requires count `>5`, `<0x4002`, divisible
  by 6; `dart-clock-gapf-ungang-entries` requires `count*0x10` bytes with
  count `<0x401`. File-zero bytes are not runtime zeros.
- **Bootstrap-instance:** `0xfffffff0270cd018` has one normal return
  (`retab` at `0xfffffff0270cf314`); the other exits are fatal/noreturn. It
  validates `dart-options` size 4, DART id `<0x100`, sentinel table
  `0xfffffff027090910[id] == 0xffff`, allocates `0xc80` bytes per state from
  the arena `0xfffffff027101358`/`0xfffffff027101360`, parses SID, DAPF,
  PIOGW, clock-protection, vm-reserve, and option properties into state
  fields, and checks consistency between `0xfffffff027101379`,
  `0xfffffff027101369`, and the GAPF instance count.
- **Big bootstrap and class-init:** `0xfffffff0270d9968..0xfffffff0270dcca0`
  checks bootstrap-stage word `0xfffffff0271061c0` bits 9/11, validates its
  argument alignment/range, populates the 8-slot table at
  `0xfffffff027091110`, sets stage bits, and calls class-init
  `0xfffffff0270e236c` from `0xfffffff0270dbc84/8c/94/9c/a4` for descriptor
  indexes `1,2,3,5,7` (classes `2,3,4,6,8`). The callback inspects stage bit
  7 and descriptor table `0xfffffff0270913a0 + index*0x20`; descriptor file
  words are encoded values such as `0x8000000000000000 | offset`, and their
  runtime relocation is `FILL: descriptor runtime state`.
- **Resolver and fatal paths:** Resolver `0xfffffff0270f46b0` checks
  bootstrap-stage bit 18 to select the early-boot violation log, then resolves
  class 0 to `0xfffffff02701e8b8`, class `0xff` to `0xfffffff02701ec40`, and
  classes `1..9` through descriptor table `0xfffffff0270913a0` when
  descriptor flag bit 0 is set. All descriptor flag bytes are zero in both
  supplied file images, so runtime dispatch is
  `FILL: descriptor runtime state`. Known noreturn targets include
  `0xfffffff0270f448c`, `0xfffffff0270f46b0`, `0xfffffff0270f47b4`,
  `0xfffffff0270f47d4`, `0xfffffff0270f47e4`, and `0xfffffff0270f47f4`;
  observed paths after fatal calls are unreachable unless a return mechanism
  is proven.
- **Stage writers:** 24 `ldsetl` writers to `0xfffffff0271061c0` per build
  were verified; their runtime bit pattern in `FILL: bootstrap stage word`.

### SmartIO boundary (**STATIC**)

`SmartIOFirmware_ASCv6.bin` is the standalone RTKit SmartIO firmware image,
not the kernel driver code. Its layout-aware semantic diff shows only a 4-byte
`_RTK_thread_create` insertion at VA `0xc918` calling helper `0x91a0`. The
kernelcache contains `AppleSmartIOControl`/`AppleT8110DART` methods with 21
direct BL call sites per build, including primary `_getDARTMapping` at
`0xfffffff0096575a8` (27.0.1) / `0xfffffff00969d9f8` (27.2.1), and a static
DeviceTree topology linking SmartIO and ADMAC to `dart,t8110` mapper phandles.
These are separate static artifacts. Runtime binding, mapper selection,
DMA-to-SPTM reachability, and any firmware insertion security meaning remain
`FILL: SmartIO runtime reachability`.

## What the host model does and does not show (**MODEL**)

The host C11 model (346 checks normal, 346 sanitizer) simulates only the GAPF
enable/disable instruction order, synthetic lock bytes/tokens, gate/limit
checks, and a deterministic cooperative hook scheduler over simulated memory.
It demonstrates that under the modeled instruction ordering, 27.0.1 can lose
an update or underflow before the check, while 27.2.1's entry lock/checks
produce the modeled violation/error statuses.

It does **not** model bootstrap stages, `state+0xbf8` lifecycle, queue and
controller, poller, map-init globals, SecureDT properties, bootstrap-instance
parsing, arena allocation, big bootstrap init, class-init callback, violation
descriptor flags/dispatch, or real hardware concurrency. It cannot establish
runtime reachability, triggerability, or protection impact.

The device side now contains both the read-only probe and a 27.0.1-only
controlled exploit orchestrator (`sptm_exploit_*`; 2,781 total device checks
against synthetic FILL fixtures, a fake backend, and a fake trigger). It
captures a 15-read target/peer/shared-entry snapshot, cross-checks the six
exploit FILL expectations, requires gate/lifecycle/lock preconditions,
validates an explicit trigger capability contract, runs bounded sequential
baseline or concurrent-pair experiments, and classifies the active-counter
delta and post-run invariants. The driver issues only abstract read callbacks
and never writes live memory; actual enable/disable transitions must come from
an independently validated trigger boundary. No such live trigger exists, and
raw kernel `kcall` must not be assumed able to execute internal SPTM VAs.
Counter-anomaly outcomes observed with the fake trigger are orchestration
results only, not live anomalies or a bypass.

## Theoretical bypass hypothesis (falsifiable)

**TBP-1 (theoretical, unproven):** On D84AP iOS 27.0.1, a race on one shared
T8110 GAPF map entry can cause a counter anomaly that changes an actual T8110
DART protection outcome relative to a deterministic single-threaded baseline.
A successful demonstration requires all of the following causal chain:

1. **C0 — defect (STATIC):** per-state lock does not protect a shared map
   entry; 27.0.1 stores before the limit check and lacks a zero check on
   disable.
2. **C1 — shared-state precondition:** at least two distinct runtime state
   objects resolve to the same map entry, with active map entries and enabled
   gates (`FILL: map entry contents`, `FILL: map index`,
   `FILL: state configuration fields`, `FILL: global gate 0xfffffff027101369`).
3. **C2 — triggerability:** a non-SPTM actor or device path can cause the
   relevant two enable/disable paths to execute concurrently at the required
   boundaries on two CPUs (`FILL: runtime scheduling and triggerability`).
4. **C3 — counter anomaly:** the interleaving actually produces a lost update,
   underflow, or limit-check bypass on the shared entry, not merely a benign
   skip, fatal panic, or sequential-equivalent result
   (`FILL: runtime protection effect`).
5. **C4 — protection effect:** that counter anomaly changes a T8110 DART
   translation/permission result (for example a baseline-denied mapping or DMA
   access becomes allowed, or a required protection is removed), independent of
   test-harness artifacts (`FILL: runtime protection effect`).
6. **C5 — bypass:** the effect is reproducible on the target device and is not
   explained by a different established bug or an unvalidated assumption.

TBP-1 does not claim escalation to arbitrary SPTM/kernel execution. A separate
claim (TBP-2) would be required for that and is not implied by counter
corruption.

### Falsifiers and decision criteria

TBP-1 is **falsified** if any mandatory falsifier is observed:

| ID | Falsifier | Required evidence |
| --- | --- | --- |
| F1 | Runtime gates/config make the relevant map/state paths unreachable or benign-skip | Validated reads show gate state/absence such that both enable and disable paths cannot act on the shared entry |
| F2 | No reachable shared-entry configuration exists | Runtime map/bootstrap inspection shows every reachable state gets a disjoint entry/index or no entry is populated |
| F3 | Two-state concurrency is not attainable | Controlled live scheduling/trace shows the two paths cannot overlap at the counter boundaries or target SPTM calls never execute |
| F4 | The anomaly is only a counter inconsistency, panic, log, or noreturn path | Live observation shows no protection-state change and no usable post-race execution |
| F5 | Protection outcome equals baseline | Same operation under race vs baseline yields identical permission/DMA/translation result |
| F6 | Effect is not causally tied to the GAPF locking defect | The same protection change appears in a no-race or same-state control, persists under 27.2.1 entry-lock behavior, or another defect explains it |
| F7 | Effect is a harness/probe artifact | Repeating with independently validated primitive and new live state removes the effect |

A finding of any falsifier must be recorded as a negative result; it cannot be
relabeled as partial success. Only if all of C0–C5 pass on live D84AP 27.0.1
with validated primitives and documented controls does TBP-1 remain
unfalsified.

## Theoretical validation protocol (not executed here)

This is the future procedure required to test TBP-1. No step below has been
performed on a device, and no step may use synthetic fixtures in production
mode.

0. **Static and model recheck:** run `make validate`; confirm the static
   anchors, resolver tables, evidence hashes, and host-model scope. This does
   not satisfy any live criterion.
1. **Primitive and address gate:** independently validate the future
   0x1Break `kread64`/`kwrite64`/`kcall` boundary and derive
   `FILL: SPTM KASLR slide` and `FILL: target state VA`. If primitive,
   canonicality, or alignment checks fail, stop; TBP-1 is untested.
2. **Read-only observation stage:** use validated reads only to populate all
   `FILL:` runtime values relevant to C1 (map pointer, map index, entry fields,
   gates, state lifecycle, bootstrap stages, descriptor flags). Require
   cross-checks against observed bootstrap execution. Any mismatch aborts
   rather than defaulting to zero or a file byte.
3. **Shared-entry and reachability check:** confirm at least two distinct
   states/indexes reach the same map entry and the map/bootstrap path is live.
   If F1 or F2 is observed, stop and record falsification.
4. **Causal scheduling check:** under separately approved controlled live
   conditions, compare a deterministic baseline with a two-state interleaving
   at the exact counter boundaries, including same-state and 27.2.1 negative
   controls. Capture raw before/after state and lock/gate values. The
   host-tested `sptm_exploit_run` interface can structure this as bounded
   baseline/race attempts only after a concrete trigger adapter implements
   its `validate`/`invoke` boundary; it cannot trigger SPTM by itself. If F3,
   F4, or F6 is observed, stop; a panic/log-only result is not a bypass.
5. **Protection-impact check:** define a specific T8110 DART protection
   predicate measured on the baseline, then test the same predicate after the
   counter anomaly. Require a causal, reproducible difference matching C4/C5.
   Any unchanged result falsifies TBP-1; any panic or unrecoverable fatal path
   ends the run.
6. **Independent reproduction:** repeat across fresh boots/slides and document
   all residues and failures. Preserve raw evidence, do not synthesize missing
   values, and keep all non-claims explicit.

If a live run ever reaches a fatal noreturn path, no later instruction or
protection effect may be inferred; the run is a negative result for TBP-1.

## Runtime FILL residue

All values/offsets below remain unknown until a future validated mechanism
derives and checks them. For all state reads, first resolve
`FILL: target state VA`, verify the range `[state_va, state_va+0xc17]` is
readable, and use a validated `kread64`/width extraction at the stated static
offset; cross-check the observed byte/word against the corresponding
bootstrap/map-init path. Never substitute a file zero.

| FILL item | Static location / anchor | Exact derivation procedure and validity rule |
| --- | --- | --- |
| **FILL: SPTM KASLR slide** | static `__TEXT` base `0xfffffff027004000`; all static VAs | Obtain only from a future independently validated live SPTM base disclosure. Compute `runtime_va = static_va + slide` with overflow check; require page-aligned (4 KiB), canonical high-half result. Cross-check the map global slot address `0xfffffff027101380 + slide` and a known code anchor. |
| **FILL: target state VA** | runtime `x19`/`state` object; static offsets through `+0xc17` | Derive from a validated live `AppleT8110DART` `instance->state` pointer or equivalent live object-graph/trace after KASLR validation. Require nonzero, canonical, 8-byte aligned, and readable room through `state+0xc17`. |
| **FILL: map index** | `state + 0xc16` (`ldrb`) | Using the validated state read procedure, read one byte at `state_va + 0xc16`. Require it to index a populated entry in the runtime map; cross-check against bootstrap-instance `clock-protection-slice-index` match result. |
| **FILL: shared map pointer** | global slot `0xfffffff027101380 + slide` | Read 8 bytes with validated `kread64` after resolving the slide. Require nonzero, canonical, 8-byte-aligned heap VA. Re-read at operation time and require equality; do not treat file bytes as a pointer. |
| **FILL: map entry contents** | runtime `map_ptr + index*stride`; key `+0`, match `+8`, max `+0xc` u16, active `+0xe` u16, 27.2.1 lock `+0x10` | Read each field with validated width/alignment from the resolved `map_ptr` and index. Require max nonzero, index/entry consistency, `active <= max` at baseline, and record the 27.2.1 lock byte. Cross-check sharing across distinct states before any race test. |
| **FILL: state configuration fields** | `state+0x8` instance array (stride `0x78`), `+0x28/+0x29/+0x2a`, `+0x228`, `+0x238`, `+0xae8..+0xaf0`, `+0xaf8`, `+0xb58..+0xb84`, `+0xba0/+0xba8`, `+0xbb0`, `+0xbbc`, `+0xbcc`, `+0xbf0`, `+0xc70` | Resolve `state_va` then read each named field at its exact static offset and width (`u8/u16/u32/u64` as encoded by the bootstrap-instance paths). Validate counts/indices against array bounds and property lengths (for example `0xbbc` instance count, `0xbcc` PIOGW count, `0xc70` slice region) and cross-check against the observed bootstrap-instance setup. Any unreadable/out-of-range field aborts. |
| **FILL: state gate and lock fields** | `state+0xbf4` (u16), `+0xbf6`, `+0xbf7`, `+0xbf8`, `+0xbf9`, `+0xbfa`, `+0xbfb`, `+0xbfc`, `+0xc06`, `+0xc0a..+0xc15`, `+0xc0f`, `+0xc10` | Resolve `state_va`; read the exact field with validated `kread64`/byte/halfword extraction. Record `0xbf7` lock byte/token and `0xbf8` lifecycle state before/after operations; require valid lifecycle values (`0/1/2/3` observed on documented paths) and interpret gate bits only from observed bytes, not defaults. |
| **FILL: state queue/controller fields** | `state+0xc18`/`+0xc40` two 0x28-byte slots (slot word `+0x20`), `+0xc68` u16, `+0xc6a` u16, `+0xc6c` index, `+0xbf9`, `+0xbfa`, `+0xc06` | Read each field from the resolved `state_va` with validated widths; snapshot before/after TLB/controller calls. Validate slot bitmasks and index are within the two-slot table; verify pending/in-service transitions and lifecycle state. |
| **FILL: CPU-private token material** | `S3_6_C15_C8_0`; byte at `S3_6_C15_C11_1 + 0x14b8`; `TPIDR_EL2` fallback | Obtain only via a future validated in-SPTM/EL2 execution/observation context. Require `C8_0 != 0`; require token byte `0..255`; compute modeled token `(1 | (byte << 1)) & 0xff`. Validate lock CAS behavior live; never infer from host files. |
| **FILL: global gate 0xfffffff027101369** | static write `0xfffffff0270ccb4c` (27.2.1 `0xfffffff0270cd9a8`) | Derive from live map-init execution and runtime SecureDT lookup of `dart-clock-protection`, then read runtime byte `0xfffffff027101369 + slide` with validated `kread64`. Require agreement between trace and read; file zero is not a runtime value. |
| **FILL: global 0xfffffff027101379** | static write `0xfffffff0270ccc18` (27.2.1 `0xfffffff0270cda74`) | Derive from live `dart-ps-wr-dis-entries` parse/copy completion and read runtime byte `0xfffffff027101379 + slide`; validate against `0x101369` and GAPF count consistency checks (`PS write disable` / `Inconsistent` / `Missing` paths). |
| **FILL: map-init counters and globals** | `0xfffffff02710136c` (u32), `0xfffffff02710137c` (u32), `0xfffffff027101368`, `0xfffffff027101370`, `0xfffffff027101378`, `0xfffffff027101358`, `0xfffffff027101360` | Resolve slide, then read each global at `global_static_va + slide` with validated `kread64`/width; validate counts (`count/6>0`, `<0x4002`; GAPF count `<0x401`), canonical/alignment of pointers, and agreement with observed SecureDT property lengths/parse results. |
| **FILL: SecureDT and instance tables** | runtime pointer `0xfffffff027090600`, sentinel table `0xfffffff027090910`, 8-slot table `0xfffffff027091110` | Resolve slide; read pointer slot with `kread64`, require canonical/aligned object pointer, then inspect table entries with validated reads. Require sentinel/initialized state consistent with observed bootstrap paths; do not assume table contents from file bytes. |
| **FILL: runtime SecureDT properties** | `dart-clock-protection`, `dart-ps-wr-dis-entries`, `dart-clock-gapf-ungang-count`, `dart-gapf-sr-region`, `dart-clock-gapf-ungang-entries`, `clock-protection-slice-index`, `/chosen/debug-enabled` | Obtain from a live validated SecureDT/runtime property trace or equivalent read of the live registry. Record presence, raw length, and decoded value for each key. Supplied D84AP DeviceTree absence is static data, not proof of runtime absence or value. |
| **FILL: bootstrap stage word** | `0xfffffff0271061c0` (u64) | Resolve slide and read the runtime word with validated `kread64`; record transitions around arrival/bootstrap/class-init and checks at bits 7, 9, 11, 18, 20 (plus the full 24-writer bit map). Validate against observed stage announcements/checks and any fatal path. |
| **FILL: descriptor runtime state** | descriptor table `0xfffffff0270913a0 + index*0x20`; flags `[desc+0]`, word `[desc+8]`, metadata `+0x10/+0x38/+0x40/+0x48/+0x50/+0x58`; class-init return bytes | Resolve slide; only after runtime class-init, read descriptor table entries with validated `kread64`. Require flag bit 0 interpreted from the live byte, decode/relocate `[desc+8]` per observed runtime relocation (never from the file encoding alone), require canonical/callable pointers, and compare observed callback return byte/dispatch with live trace. |
| **FILL: SmartIO runtime reachability** | `SmartIOFirmware_ASCv6.bin` VA `0xc918`; kernelcache `0xfffffff0096575a8`/`0xfffffff00969d9f8` path and DeviceTree mapper phandles | Obtain only from a future validated live trace/observation: which driver binds, which mapper `0x6b/0x6c/0x6d` is selected, whether SmartIO DMA reaches SPTM T8110 helpers, and whether the firmware insertion executes. Static symbols/DeviceTree links do not establish this; no A18 extrapolation. |
| **FILL: runtime scheduling and triggerability** | 27.0.1 GAPF lock/entry paths; bootstrap-instance state paths; queue/controller callers | Under a validated live harness, record CPU/core IDs, lock state, call ordering, and SPTM entry/exit around the two-state interleaving. Require reproducible overlap at the modeled counter boundaries and show the external actor can cause the relevant calls; failure falsifies C2/F3. |
| **FILL: runtime protection effect** | T8110 DART translation/permission outcome after counter anomaly | Measure a defined baseline-denied or baseline-protected memory/DMA predicate before and after the causal race under identical inputs, with negative controls (same state, 27.2.1, no race). Require a reproducible difference attributable to the GAPF counter state; no difference or panic-only result falsifies C4/C5. |

## 27.2.1 comparison and secondary hypotheses

The 27.2.1 image is useful as a differential control: its per-entry lock and
checks strongly suggest that the 27.0.1 locking scope is the intended defect,
and its class-6/index-40 static mapping names the unganged GAPF race. A
differential does not prove that 27.0.1 is exploitable, nor that 27.2.1 is
unexploitable by other means. All runtime comparisons still require the
`FILL:` derivations above.

A18 Pro / `iPhone17,2` research is secondary only. No such firmware images are
present locally, and any future comparison must be labeled separately, use
matching binaries, and not retroactively supply D84AP evidence.

## Related documents

- [static-analysis.md](static-analysis.md) — verified images, anchors, and
  static findings including queue/bootstrap/map-init/class-init extracts.
- [fill.md](fill.md) — FILL policy and derivation tables.
- [exploit-model.md](exploit-model.md) — host model and its explicit limits.
- [validation.md](validation.md) — validation commands, check counts, and
  non-claims.
- [smartio-dma-path.md](smartio-dma-path.md) — SmartIO firmware vs kernelcache
  driver separation.
