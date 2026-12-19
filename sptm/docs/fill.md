> [!WARNING]
> **THIS PROJECT DOES NOT WORK.** There is no working exploit, kernel read/write (KRW), KASLR leak, SPTM bypass, jailbreak, or usable payload in this repository. Everything here is unfinished security research, diagnostic code, and static/live evidence. Crashes and panics are not exploitation. Check `STATUS.md` for details.

# FILL values: runtime unknowns and derivation procedures

## Rule

No runtime value is invented, defaulted to zero, or copied from a file image
unless the image value is explicitly marked as a static file byte. Every
unknown runtime value is a `FILL:` field and fails closed until a separately
validated procedure supplies it.

This project contains **no live kernel R/W primitive, no KASLR leak, and no
live device validation**. The derivations below describe what a future
validated adapter must establish; they are not implemented by this project.

## Known static facts are not runtime values

The following static facts come from the supplied D84AP SPTM images:

- Mach-O `__TEXT` link-time base: `0xfffffff027004000` in both images.
- GAPF map pointer global slot static VA: `0xfffffff027101380`.
- Offset of that slot from static `__TEXT` base: `0xfd380`.
- GAPF state lock offset: `state + 0xbf7`.
- GAPF state configuration gate offset: `state + 0xc10`, bit 0.
- GAPF state map index offset: `state + 0xc16` (loaded with `ldrb`).
- Map entry stride: `0x10` (27.0.1), `0x18` (27.2.1).
- Entry max u16 offset: `entry + 0xc`.
- Entry active u16 offset: `entry + 0xe`.
- 27.2.1 per-entry lock byte offset: `entry + 0x10`.
- `state + 0xbf7`, `state + 0xc10`, and `state + 0xc16` are offsets from a
  runtime `state` VA whose base is unknown.
- State lifecycle byte `state + 0xbf8`: init requires `0`, successful init
  writes `1`, POWERUP success writes `3`, POWERDOWN success writes `2`; the
  controller fast-paths on `2` and runs slot dispatch only on `3`.
- Queue fields: two `0x28`-byte slots at `state+0xc18` and `state+0xc40`
  (slot dispatch word `+0x20`), pending mask `state+0xc68`, in-service mask
  `state+0xc6a`, current slot `state+0xc6c`, fairness toggle `state+0xbf9`,
  and spin bit `state+0xbfa`.
- Instance count is `state+0xbbc` (instance stride `0x78`); `state+0xbb0` is
  SID count; `state+0xc06`, `state+0xc0a..0xc15`, `state+0xbf4` (u16),
  `state+0xbf6`, `state+0xbcc`, `state+0xbf0`, `state+0xb58..0xb84`,
  `state+0xba0`/`0xba8`, `state+0xaf8`/`0xae8..0xaf0`, `state+0xc70`, and
  per-instance fields under `state+0x8` are static offsets from the unknown
  runtime state VA.
- Global map pointer slot `0xfffffff027101380`, gate byte
  `0xfffffff027101369`, completion byte `0xfffffff027101379`, debug-enabled
  byte `0xfffffff027101368`, ps-wr-dis count `0xfffffff02710136c`, GAPF count
  `0xfffffff02710137c`, copy pointer `0xfffffff027101370`, arena base/cursor
  `0xfffffff027101358`/`0xfffffff027101360`, SecureDT slot
  `0xfffffff027090600`, sentinel table `0xfffffff027090910`, 8-slot table
  `0xfffffff027091110`, and descriptor table `0xfffffff0270913a0` are static
  SPTM addresses, not runtime values.
- Bootstrap-stage word at `0xfffffff0271061c0` is updated by 24 verified
  `ldsetl` writers per build; its runtime bits are unknown.
- The global slot `0xfffffff027101380` and gate/completion bytes above are
  **zero in both file images** where present; those zeros are file contents,
  not runtime pointers or gate states.

All of these are link-time static facts. A runtime address additionally
requires a validated SPTM KASLR slide or equivalent live disclosure.

## Device-side FILL fields (`device/include/sptm_fill.h`)

| FILL ID / name | Required for | Validity rule | Exact derivation procedure (`FILL:`) |
| --- | --- | --- | --- |
| `SPTM_FILL_SPTM_SLIDE` / `SPTM_SLIDE` | read, lock-write, and exploit masks | 4 KiB page-aligned; derived addresses canonical | No derivation exists in this project. Obtain only from a future device-validated SPTM KASLR/base disclosure. Confirm `slide & 0xfff == 0`. Compute `runtime_global = 0xfffffff027101380 + slide` with overflow checking (equivalently `static_image_base + slide + 0xfd380`). Require a canonical high-half kernel VA. Never guess or default to zero. |
| `SPTM_FILL_STATE_VA` / `STATE_VA` | read, lock-write, and exploit masks | nonzero canonical high-half VA; 8-byte aligned | Absolute runtime VA of the target `struct t8110dart_state` object. Static code keeps it in `x19` but does not expose it. Derive only from a future validated `AppleT8110DART` `instance->state` pointer or equivalent kernel object graph after a live KASLR/object-address disclosure. Require 8-byte alignment and room through offset `0xc17`. Do not derive it from a static image address or guess it. |
| `SPTM_FILL_MAP_PTR` / `MAP_PTR` | read, lock-write, and exploit masks | nonzero canonical high-half VA; 8-byte aligned | After resolving `runtime_global`, read 8 bytes there with a validated `kread64` primitive. Require a nonzero, canonical, 8-byte-aligned heap VA. Bind it as production `SPTM_FIELD_SET`. `sptm_probe_plan_build` re-reads the slot and requires exact equality with this bound value. The file value at the static slot is zero and must never be used directly. |
| `SPTM_FILL_MAP_INDEX` / `MAP_INDEX` | read, lock-write, and exploit masks | `0..255` | After resolving `state_va`, read one byte at `state_va + 0xc16` using a validated read primitive (`ldrb` semantics). Treat it as an unsigned index. Bind it as production `SPTM_FIELD_SET`. The probe verifies the byte equals this bound value, then requires `index < entry_max` read from `map_ptr + index * stride + 0xc`. Never default an unset index to zero. |
| `SPTM_FILL_S3_6_C15_C8_0_NONCE` / `S3_6_C15_C8_0_NONCE` | lock-write mask only | nonzero | Obtain only from a future validated in-SPTM adapter that can execute/read `mrs x8, s3_6_c15_c8_0` in the relevant SPTM/EL2 CPU context. Static code checks for zero and traps/branches at 27.0.1 `0xfffffff0270c5d7c..0xfffffff0270c5d80` and 27.2.1 `0xfffffff0270c6940..0xfffffff0270c6944`. Not readable from this host skeleton and not used by the read-only probe. |
| `SPTM_FILL_S3_6_C15_C11_1_14B8_BYTE` / `S3_6_C15_C11_1_14B8_BYTE` | lock-write mask only | `0..255` | Obtain only from a future validated in-SPTM adapter that can evaluate the byte at `[S3_6_C15_C11_1 + 0x14b8]` in the relevant SPTM CPU context (loaded at 27.0.1 enable `0xfffffff0270c5d84..0xfffffff0270c5d94`, 27.2.1 enable `0xfffffff0270c6948..0xfffffff0270c6958`). Compute the modeled token byte as `(1 | (byte << 1)) & 0xff`. Not readable from host; lock-write mask only, not used by the read-only probe. |
| `SPTM_FILL_PEER_STATE_VA` / `PEER_STATE_VA` | exploit mask only | nonzero canonical high-half VA; 8-byte aligned; distinct from target state VA | Absolute runtime VA of a second SPTM state object whose `state+0xc16` map index resolves to the exact same shared T8110 GAPF map entry. Derive only from a validated live `AppleT8110DART` object graph/trace after KASLR validation; require readable room through `+0xc17` and `peer_va != target_state_va`. The exploit driver re-reads both index bytes and requires equal computed entry addresses before trigger validation. Not used by the read-only probe. |
| `SPTM_FILL_PEER_MAP_INDEX` / `PEER_MAP_INDEX` | exploit mask only | `0..255` | Read one byte at `peer_state_va + 0xc16` with `sptm_read8`; bind and cross-check exact equality. The driver requires `map_ptr + target_index * 0x10 == map_ptr + peer_index * 0x10`; a mismatch is the F2 disjoint-entry falsifier and aborts before any trigger call. Not used by the read-only probe. |
| `SPTM_FILL_GLOBAL_GATE_BYTE` / `GLOBAL_GATE_BYTE` | exploit mask only | `0..255`; driver requires bit0 set | Read one byte at runtime `static_image_base + 0xfd369` (`0xfffffff027101369 + slide`) with `sptm_read8`. Derive first from live map-init execution and SecureDT `dart-clock-protection` parsing, then cross-check the exact runtime read. File zero is not a runtime value. Bit0 clear returns `SPTM_UNSUPPORTED` (F1) before trigger validation. Not used by the read-only probe. |
| `SPTM_FILL_GLOBAL_COMPLETION_BYTE` / `GLOBAL_COMPLETION_BYTE` | exploit mask only | `0..255`; driver rejects `1` | Read one byte at runtime `static_image_base + 0xfd379` (`0xfffffff027101379 + slide`) with `sptm_read8`. Derive from the live `dart-ps-wr-dis-entries` parse/copy completion and validate against global gate/GAPF count consistency, then cross-check the exact runtime read. File zero is not a runtime value. Value `1` selects the alternate per-instance path and returns `SPTM_UNSUPPORTED` before trigger validation. Not used by the read-only probe. |
| `SPTM_FILL_TARGET_STATE_GATE` / `TARGET_STATE_GATE` | exploit mask only | `0..255`; driver requires bit0 set | Read one byte at `target_state_va + 0xc10` with `sptm_read8`; derive from live bootstrap-instance configuration of the target state and cross-check exact equality with the bound byte. Bit0 clear returns `SPTM_UNSUPPORTED` (F1) before trigger validation. Not used by the read-only probe. |
| `SPTM_FILL_PEER_STATE_GATE` / `PEER_STATE_GATE` | exploit mask only | `0..255`; driver requires bit0 set | Read one byte at `peer_state_va + 0xc10` with `sptm_read8`; derive from live bootstrap-instance configuration of the peer state and cross-check exact equality with the bound byte. Bit0 clear returns `SPTM_UNSUPPORTED` (F1) before trigger validation. Not used by the read-only probe. |

Masks:

- `SPTM_FILL_MASK_READ` requires slide, state VA, map pointer, and map index.
- `SPTM_FILL_MASK_LOCK_WRITE` requires the read mask plus the two CPU-private
  fields. No lock-write operation is implemented in this skeleton.
- `SPTM_FILL_MASK_EXPLOIT` requires the read mask plus peer state/index,
  global gate/completion, and target/peer state gates. The controlled exploit
  driver validates this mask before its first backend read; these are bound
  expectations cross-checked against live reads, never defaults.

Validation order and fail-closed behavior:

1. In `SPTM_MODE_PRODUCTION`, any synthetic field is rejected with
   `SPTM_SYNTHETIC_FORBIDDEN`.
2. Any unset required field rejects with `SPTM_FILL_UNSET`.
3. Any set-but-invalid value rejects with `SPTM_INVALID`.
4. The report separates `missing_mask`, `invalid_mask`, `synthetic_mask`, and
   `first_bad`.
5. `sptm_probe_plan_build` validates profile, required FILLs, and callbacks
   before issuing the first backend read. On any failure the plan is zeroed.
   The probe is read-only and never writes live memory.
6. `sptm_exploit_snapshot_capture` / `sptm_exploit_preflight` /
   `sptm_exploit_run` validate the exact 27.0.1 profile, all
   `SPTM_FILL_MASK_EXPLOIT` fields, and KRW/trigger callbacks before any
   backend read or trigger callback. The driver reads only through the
   abstract KRW callback and never calls `sptm_write*`/`sptm_kwrite_bytes`;
   all enable/disable state transitions are delegated to an explicit
   validated trigger boundary. Host tests use synthetic fixtures and a fake
   trigger only.

## Host model FILL fields (`host/include/sptm_gapf_model.h`)

The host model uses the same rule: fields begin unset with zero storage, and
an operation validates them before touching the simulated backend.

| Host field | Macro derivation text | Validity and derivation |
| --- | --- | --- |
| `cfg.map_slot_va` | `SPTM_FILL_DERIV_MAP_SLOT_VA` | Runtime SPTM VA of the global map pointer slot whose un-slid VA is `0xfffffff027101380`. Derive as `0xfffffff027101380 + validated_slide`, requiring nonzero, 8-byte alignment, and a validated SPTM slide disclosure. The pointer stored there is a runtime heap value and must not be assumed from file bytes. |
| `state.state_va` | `SPTM_FILL_DERIV_STATE_VA` | Runtime SPTM VA of the target `struct t8110dart_state`. Derive from a validated `AppleT8110DART` `instance->state` pointer or equivalent kernel object graph after a live KASLR/object-address disclosure; nonzero, 8-byte aligned, and with valid room through offset `0xc17`. |
| `state.s3_6_c15_c8_0` | `SPTM_FILL_DERIV_S3_C8` | Nonzero value returned by `mrs x8, s3_6_c15_c8_0` in the SPTM CPU context (static checks at 27.0.1 `0xfffffff0270c5d7c/5d80`, 27.2.1 `0xfffffff0270c6940/6944`). Runtime per-CPU value unknown; obtain on-device with a validated in-SPTM read mechanism. |
| `state.s3_6_c15_c11_1_byte` | `SPTM_FILL_DERIV_S3_C11_BYTE` | Byte at `(mrs x8, s3_6_c15_c11_1) + 0x14b8` in the SPTM CPU context (27.0.1 enable `0xfffffff0270c5d84..5d94`, 27.2.1 enable `0xfffffff0270c6948..6958`); value `0..255`, token `(1 | (byte << 1)) & 0xff`. Runtime per-CPU value unknown; obtain on-device. |

`cfg.allow_synthetic_fixtures` is `0` for production configuration and may be
set to `1` only by host tests. Synthetic test fixtures are bound through
`sptm_fill_set_test_fixture`; production values use
`sptm_fill_set_runtime_verified`. The host model reads the map pointer from
`map_slot_va` at operation time; it does not auto-fill values. The map index is
read from `state_va + 0xc16` in the modeled sequence.

The host model does not model the unresolved global gate byte described next.

## Broader runtime FILL residue (static-only, not all bound in code)

The following registry records runtime unknowns identified by static analysis.
The device exploit layer binds specific index, lifecycle/lock/gate, shared
entry, and global gate/completion fields in its snapshot, but the broader
bootstrap, descriptor, SecureDT, SmartIO, scheduling, and protection-effect
items below are not modeled by the host/device tests. All remain `FILL:` items
and fail closed for production use. Every derivation assumes a future
independently validated 0x1Break `kread64`/`kwrite64`/`kcall` boundary and live
observation; none is implemented or measured here. For state reads, first
resolve the state VA, verify readable room through `state+0xc17`, and extract
the named field at its static offset with a validated-width read.

| FILL item | Static location / anchor | Exact derivation procedure and validity rule |
| --- | --- | --- |
| **FILL: SPTM KASLR slide** | static `__TEXT` base `0xfffffff027004000`; all static VAs | Obtain only from a future validated live SPTM base disclosure. Compute `runtime_va = static_va + slide` with overflow check; require 4 KiB page alignment and canonical high-half result. Cross-check `0xfffffff027101380 + slide` and a known code anchor. |
| **FILL: target state VA** | runtime `x19`/`state` object; static offsets through `+0xc17` | Derive from a validated live `AppleT8110DART` `instance->state` pointer or equivalent live object graph/trace after slide validation. Require nonzero, canonical, 8-byte aligned, and readable through `state+0xc17`. |
| **FILL: map index** | `state + 0xc16` (`ldrb`) | Read one byte at `state_va + 0xc16` with the validated state read procedure. Require it to index a populated runtime map entry; cross-check against bootstrap-instance `clock-protection-slice-index` match result. |
| **FILL: shared map pointer** | global slot `0xfffffff027101380 + slide` | Read 8 bytes with validated `kread64`, require nonzero canonical 8-byte-aligned heap VA, and re-read at operation time requiring equality. Never treat the file zero as a pointer. |
| **FILL: map entry contents** | runtime `map_ptr + index*stride`; key `+0`, match `+8`, max `+0xc` u16, active `+0xe` u16, 27.2.1 lock `+0x10` | Read each field with validated width/alignment from resolved `map_ptr` and index. Require nonzero max, index/entry consistency, baseline `active <= max`, and record the 27.2.1 lock byte. Cross-check sharing across distinct states before any race test. |
| **FILL: state lifecycle/gate/config fields** | `state+0xbf4` u16, `+0xbf6`, `+0xbf7`, `+0xbf8`, `+0xbf9`, `+0xbfa`, `+0xbfb`, `+0xbfc`, `+0xc06`, `+0xc0a..+0xc15`, `+0xc0f`, `+0xc10`; `state+0x8` instance array stride `0x78`; `+0x28/+0x29/+0x2a`, `+0x228`, `+0x238`, `+0xae8..+0xaf0`, `+0xaf8`, `+0xb58..+0xb84`, `+0xba0/+0xba8`, `+0xbb0`, `+0xbbc`, `+0xbf0`, `+0xbcc`, `+0xc70` | Resolve `state_va` and read exact static offsets/widths (`u8/u16/u32/u64` as encoded by bootstrap-instance paths). Record lock byte/token and lifecycle state before/after operations; require observed lifecycle values `0/1/2/3` on documented paths and gate interpretation only from observed bytes. Validate counts/indices against array bounds and property lengths (`0xbbc`, `0xbcc`, `0xc70`); abort on unreadable/out-of-range values. |
| **FILL: state queue/controller fields** | `state+0xc18`/`+0xc40` two `0x28`-byte slots (dispatch word `+0x20`), `+0xc68` u16, `+0xc6a` u16, `+0xc6c` index, `+0xbf9`, `+0xbfa`, `+0xc06` | Read each field from resolved `state_va` with validated widths; snapshot before/after TLB/controller calls. Validate pending/in-service masks and selected index are in the two-slot table, and correlate transitions with observed lifecycle state. |
| **FILL: CPU-private token material** | `S3_6_C15_C8_0`; byte at `S3_6_C15_C11_1 + 0x14b8`; `TPIDR_EL2` fallback | Obtain only from a future validated in-SPTM/EL2 execution/observation context. Require `C8_0 != 0` and token byte `0..255`; compute modeled token `(1 | (byte << 1)) & 0xff`, and validate lock CAS behavior live. Never infer from host files. |
| **FILL: global gate byte** | `0xfffffff027101369 + slide`; static write `0xfffffff0270ccb4c` (27.2.1 `0xfffffff0270cd9a8`) | Derive from live map-init execution and runtime SecureDT lookup of `dart-clock-protection`, then read the runtime byte with validated `kread64`. Require trace/read agreement; file zero is not a runtime value. It is read by both builds before `state+0xc10` and is not modeled by host/device code. |
| **FILL: global completion byte** | `0xfffffff027101379 + slide`; static write `0xfffffff0270ccc18` (27.2.1 `0xfffffff0270cda74`) | Derive from live `dart-ps-wr-dis-entries` parse/copy completion, then read the runtime byte. Validate against `0xfffffff027101369`, GAPF count, and the `PS write disable`/`Inconsistent`/`Missing` consistency checks. |
| **FILL: map-init globals and arena** | `0xfffffff02710136c` u32, `0xfffffff02710137c` u32, `0xfffffff027101368`, `0xfffffff027101370`, `0xfffffff027101378`, `0xfffffff027101358`, `0xfffffff027101360` | Resolve slide then read each global at `global_static_va + slide` with validated `kread64`/width. Validate counts (`count/6 > 0`, `<0x4002`; GAPF count `<0x401`), canonical/alignment of pointers, and agreement with observed SecureDT property lengths/parse results. |
| **FILL: SecureDT pointer and tables** | runtime pointer `0xfffffff027090600`, sentinel table `0xfffffff027090910`, 8-slot table `0xfffffff027091110` | Resolve slide; read pointer slot with `kread64`, require canonical/aligned object pointer, then inspect table entries with validated reads. Require sentinel/initialized state consistent with observed bootstrap paths; never assume table contents from file bytes. |
| **FILL: runtime SecureDT properties** | `dart-clock-protection`, `dart-ps-wr-dis-entries`, `dart-clock-gapf-ungang-count`, `dart-gapf-sr-region`, `dart-clock-gapf-ungang-entries`, `clock-protection-slice-index`, `/chosen/debug-enabled` | Obtain from a live validated SecureDT/runtime property trace or inspected live registry. Record presence, raw length, and decoded value for each key. Absence from supplied D84AP DeviceTrees is static data, not proof of runtime absence or value. |
| **FILL: bootstrap stage word** | `0xfffffff0271061c0` (u64) | Resolve slide and read runtime word with validated `kread64`; record transitions around arrival/bootstrap/class-init and checks at bits 7, 9, 11, 18, 20 plus the full 24-writer bit map. Validate against observed stage announcements/checks and fatal paths. |
| **FILL: descriptor runtime state** | descriptor table `0xfffffff0270913a0 + index*0x20`; flags `[desc+0]`, word `[desc+8]`, metadata `+0x10/+0x38/+0x40/+0x48/+0x50/+0x58`; class-init return bytes | Resolve slide; only after runtime class-init, read entries with validated `kread64`. Interpret flag bit0 from live byte, relocate/decode `[desc+8]` per observed runtime relocation (never from the file encoding alone), require canonical/callable pointers, and compare observed callback return byte/dispatch with live trace. |
| **FILL: GMMU/TLBI verification configuration** | 27.2.1 strings `verify-gmmu-tlbis-at-sync`, `gmmu-tlbi-verification-reg`, `gmmu-tlbi-verification-bit`; runtime DeviceTree/property state | Obtain from a live validated property/configuration observation and execution trace. Supplied D84AP DeviceTrees lack these properties and code/string presence is not runtime enablement; never record a runtime `= 0` claim without measurement. |
| **FILL: SmartIO runtime reachability** | `SmartIOFirmware_ASCv6.bin` VA `0xc918`; kernelcache `0xfffffff0096575a8`/`0xfffffff00969d9f8` path and DeviceTree mapper phandles | Obtain only from a future live trace/observation: which driver binds, which mapper `0x6b/0x6c/0x6d` is selected, whether SmartIO DMA reaches SPTM T8110 helpers, and whether firmware insertion executes. Static links do not establish this; no A18 extrapolation. |
| **FILL: SmartIO global data table semantics** | kernelcache static sample `0xfffffff0080904d8` / `0xfffffff0080a2ac8` | Read the live table after resolving the kernel slide/object context and record bytes/consumers. The recorded static file sample does not establish runtime contents or semantics. |
| **FILL: runtime scheduling and triggerability** | 27.0.1 GAPF lock/entry paths; bootstrap-instance state paths; queue/controller callers | Under a validated live harness, record CPU/core IDs, lock state, call ordering, and SPTM entry/exit around the two-state interleaving. Require reproducible overlap at modeled counter boundaries and show the external actor can cause relevant calls; failure falsifies C2/F3. |
| **FILL: runtime protection effect** | T8110 DART translation/permission outcome after counter anomaly | Measure a defined baseline-denied or baseline-protected memory/DMA predicate before and after the causal race under identical inputs, with negative controls (same state, 27.2.1, no race). Require a reproducible difference attributable to GAPF counter state; no difference or panic-only result falsifies C4/C5. |

## Future device workflow (not executed here)

1. Independently validate the underlying `kread64`/`kwrite64`/`kcall`
   primitive and obtain a validated SPTM slide/address disclosure.
2. Bind slide and state VA as production values, then read the map global and
   state map index with the validated primitive and bind those observed values.
3. Run `sptm_fill_validate` for the required mask and then execute the
   read-only probe plan. Do not bind any synthetic fixture in production mode.
4. Only after the read-only probe and live behavior are accepted, derive and
   bind the six exploit-mask fields and run the controlled baseline/race
   experiment through an explicitly implemented and validated trigger that
   performs the actual SPTM state operations. The driver itself never writes;
   any raw-kernel-`kcall`-to-SPTM-VA assumption is invalid until proven. A
   reported counter anomaly is not a bypass claim.
5. Only after the read-only probe, trigger, and race behavior are accepted
   should any separate lock-write design be considered; that requires the
   lock-write FILL mask, an atomic-safe design accounting for the non-atomic
   RMW caveat, and new validation. This project implements none of that.

The current device code structures implement the 12 FILL fields listed above
(4 read/base, 2 lock-write-only, 6 exploit-only); the host code structures
implement only the 4 fields shown in their section. The broader static-only
registry must be derived and cross-checked with validated live reads/traces
before it could support any bootstrap/map/descriptor test or the falsifiable
TBP-1 criteria in [theoretical-bypass.md](theoretical-bypass.md). None of
those values is available now, and no file zero or absence may substitute for
them.
