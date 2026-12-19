> [!WARNING]
> **THIS PROJECT DOES NOT WORK.** There is no working exploit, kernel read/write (KRW), KASLR leak, SPTM bypass, jailbreak, or usable payload in this repository. Everything here is unfinished security research, diagnostic code, and static/live evidence. Crashes and panics are not exploitation. Check `STATUS.md` for details.

# SPTM device-side C skeleton (T8110 DART GAPF, 0x1Break boundary)

## Status and scope

This directory contains a **host-compilable C11 skeleton and synthetic test
harness only**. It is the device-side boundary for a future 0x1Break-integrated
SPTM GAPF research probe.

Explicit non-claims and safety boundaries:

- **No live kernel read/write exists here.** No primitive, live adapter, or
  validated device trigger is implemented. The exploit driver's state changes
  are delegated to an explicitly supplied trigger boundary; host tests use a
  fake trigger and synthetic fixtures only.
- **No KASLR leak, slide derivation, or device address exists here.** Every
  runtime-unknown value is an explicit FILL field and fails closed when unset.
- **No device validation has been performed.** All tests run on the host
  against a fake memory backend and clearly marked synthetic test values.
- **No live memory is modified by the probe.** The probe layer is read-only.
  The exploit driver issues only read callbacks and never calls the non-atomic
  write helpers; all enable/disable transitions must come from a validated
  trigger implementation. A counter anomaly is not a jailbreak or protection
  bypass claim.
- **Parent 0x1Break code is untouched.** The `0x1Break` adapter is a
  placeholder that returns `SPTM_NOT_IMPLEMENTED` for every operation and
  embeds no kernel addresses or function pointers.
- Do not treat any constant in this directory as a runtime device address.
  Static link-time VAs come from the supplied SPTM images; runtime VAs require
  a future validated slide.

## Files

| Path | Purpose |
| --- | --- |
| `include/sptm_krw.h` | Abstract `kread64`/`kwrite64`/`kcall` function pointer table + context, status codes, alignment/range-checked wide helpers, RMW caveat |
| `include/sptm_profile.h` | Static 27.0.1 / 27.2.1 layout descriptors and checked address derivation |
| `include/sptm_fill.h` | Fail-closed FILL configuration, field states, required masks, derivation descriptors |
| `include/sptm_probe.h` | Read-only diagnostic plan API |
| `include/sptm_exploit.h` | 27.0.1-only controlled baseline/race driver, snapshot/preflight, explicit trigger boundary, result/outcome types |
| `include/sptm_adapter_0x1break.h` | Placeholder 0x1Break adapter and selection contract |
| `src/sptm_krw.c` | Status names, accessors, byte/wide read and RMW helpers |
| `src/sptm_profile.c` | Profile evidence table and overflow-checked address arithmetic |
| `src/sptm_fill.c` | FILL validation and derivation table |
| `src/sptm_probe.c` | Read-only probe plan implementation |
| `src/sptm_exploit.c` | Snapshot cross-checks, shared-entry/gate preflight, trigger contract validation, bounded baseline/race orchestration |
| `src/sptm_adapter_0x1break.c` | Fail-closed placeholder callbacks |
| `tests/test_sptm_device.c` | Standalone host test runner with fake memory backend |
| `Makefile` | Local strict C11 build/test target |

## Build and run host tests

From the repository root:

```sh
make -C sptm/device clean test
```

or from this directory:

```sh
make clean test
```

The build uses:

```sh
gcc -std=c11 -Wall -Wextra -Werror -pedantic -O2
```

This workspace puts the Theos Apple-target `as`/`ld` first in `PATH`. On the
host, GCC would otherwise invoke them and fail on host options, so the Makefile
passes `-B/usr/bin` when `/usr/bin/as` exists (`HOST_BINUTILS` can be
overridden). No kernel headers, inline assembly, or AArch64 instructions are
used.

Current host result: all 2,781 checks pass; the runner exits nonzero on any
failure and prints `PASS`/`FAIL` per section plus a final `PASS`/`FAIL` line.
The 751 original probe/FILL/harness checks remain implemented; FILL iteration
now covers the new fields and five exploit-driver sections were added.

## Static evidence captured by the profiles

All of the following are link-time static facts taken from the supplied
`sptm.t8122.release.bin` images and `.work` disassembly extracts. They are
**not** runtime addresses.

| Item | 27.0.1 (24A446) | 27.2.1 | Evidence |
| --- | --- | --- | --- |
| Mach-O `__TEXT` link-time base | `0xfffffff027004000` | `0xfffffff027004000` | Mach-O `LC_SEGMENT_64` |
| GAPF map global static VA | `0xfffffff027101380` | `0xfffffff027101380` | `adrp`/`ldr [x8,#0x380]`; file bytes are zero |
| Global offset from static image base | `0xfd380` | `0xfd380` | `0xfffffff027101380 - 0xfffffff027004000` |
| State map index byte | `state + 0xc16` | `state + 0xc16` | `ldrb w.., [x19, #0xc16]` |
| State lock byte | `state + 0xbf7` | `state + 0xbf7` (`still present`) | `add x.., x19, #0xbf7` and `[x19,#0xbf7]` accesses |
| Map entry stride | `0x10` | `0x18` | `add x8, x8, x9, lsl #4` vs `*3` then `lsl #3` |
| Entry max (u16) | `entry + 0xc` | `entry + 0xc` | `ldrh [x.., #0xc]` |
| Entry active count (u16) | `entry + 0xe` | `entry + 0xe` | `ldrh [x.., #0xe]` |
| Per-entry lock byte | absent | `entry + 0x10` | `add x10, x10, #0x10` then `casab` only in 27.2.1 |
| Enable function static VA | `0xfffffff0270c5d34` | `0xfffffff0270c68f8` | `enable_diff` starts, image disassembly |
| Disable function static VA | `0xfffffff0270c7620` | `0xfffffff0270c8364` | `disable_diff` starts, image disassembly |
| Violation metadata | no UNGANG_GAPF string; class 6 has 41 entries ending index 40 `CPUTRACE` | static resolver mapping: class `6`, index `40`, string `VIOLATION_T8110_DART_UNGANG_GAPF_RACE` | 27.2.1 class-6 descriptor `0xfffffff027091440` resolves to string table `0xfffffff02701f270`; index `40` is the GAPF-race string. All descriptor flag bytes are zero in the file images; runtime initialization/dispatch is unresolved |

Evidence/discrepancy notes:

- The 27.0.1 image contains `VIOLATION_T8110_DART_RACE` and
  `VIOLATION_T8110_DART_SID_TRANSLATION_DISABLED` but not
  `VIOLATION_T8110_DART_UNGANG_GAPF_RACE`; its class-6 table has 41 entries
  and index 40 is `CPUTRACE`. The 27.2.1 image contains the unganged GAPF race
  string; its class-6 table has 42 entries, with index 40 =
  `VIOLATION_T8110_DART_UNGANG_GAPF_RACE` and index 41 = `CPUTRACE`. The
  27.0.1 profile therefore leaves violation metadata NULL/0 instead of
  borrowing 27.2.1 metadata.
- Violation class 6 / index 40 are backed by static resolver/table evidence
  recorded in `evidence/sptm_violation.json`: descriptor table
  `0xfffffff0270913a0`, stride `0x20`, class-6 descriptor at
  `0xfffffff027091440`, its pointer word at `+8` resolving with `+0x60` to the
  class-6 string table (`0xfffffff02701f268` in 27.0.1,
  `0xfffffff02701f270` in 27.2.1). **Caveat:** the descriptor flag byte
  `[descriptor+0]` checked by the resolver guard is zero in both file images,
  so runtime initialization of those flags and the actual runtime
  dispatch/guard path remain unresolved. This is static mapping evidence, not
  a demonstrated runtime violation.
- The slide addition rule (`runtime = static VA + slide`) follows the static
  evidence and Mach-O layout, but the actual SPTM KASLR slide is unknown. A
  future leak/derivation must validate the rule and take a canonical,
  page-aligned result.
- The GAPF map global is zero in the file. It must never be interpreted as a
  null pointer; its runtime value is a FILL/read-derived heap pointer.

## FILL configuration (no defaults, fail closed)

`struct sptm_fill_config` contains one field per runtime-unknown value. Each
field has a value and an explicit state: `SPTM_FIELD_UNSET`, `SPTM_FIELD_SET`
(production binding), or `SPTM_FIELD_SYNTHETIC` (test-only). Unset is never
treated as zero. `sptm_fill_descriptor(id)` supplies the field name and full
derivation text (table in `src/sptm_fill.c`).

| FILL ID / descriptor name | Required for | Validity rule | Exact derivation procedure |
| --- | --- | --- | --- |
| `SPTM_FILL_SPTM_SLIDE` / `SPTM_SLIDE` | read + lock-write | 4 KiB aligned; derived global canonical | No derivation exists in this skeleton. Obtain only from a future device-validated SPTM KASLR leak. Supplied images: static `__TEXT` base `0xfffffff027004000`, static map global `0xfffffff027101380`. `runtime_global = 0xfffffff027101380 + slide` (equivalently `static_image_base + slide + 0xfd380`); require canonical result. Never guess or default to zero. |
| `SPTM_FILL_STATE_VA` / `STATE_VA` | read + lock-write | nonzero canonical high-half VA, 8-byte aligned | Absolute runtime VA of the SPTM `state` object for the target T8110 DART instance. Static code keeps it in `x19` but does not expose it. Obtain only from a future validated SPTM leak/adapter. Static offsets `state+0xbf7` and `state+0xc16` are known; the base is not. |
| `SPTM_FILL_MAP_PTR` / `MAP_PTR` | read + lock-write | nonzero canonical high-half VA, 8-byte aligned | Read 8 bytes with `kread64` at `0xfffffff027101380 + slide`; require nonzero canonical 8-byte-aligned heap VA. File value at the static global is zero. The probe verifies the bound FILL equals this read. |
| `SPTM_FILL_MAP_INDEX` / `MAP_INDEX` | read + lock-write | `0..255` | Read one byte with `sptm_read8` at `state_va + 0xc16` (`ldrb`). Treat as unsigned index. Probe verifies bound FILL equals this byte, then requires `index < entry_max` read from `map_ptr + index*stride + 0xc`. Never default an unset index to zero. |
| `SPTM_FILL_S3_6_C15_C8_0_NONCE` / `S3_6_C15_C8_0_NONCE` | lock-write mask only | nonzero | `S3_6_C15_C8_0` value for the SPTM/EL2 context that would execute the lock CAS. Not readable from this host skeleton; fill only from a future validated in-SPTM adapter. Not used by the read-only probe. |
| `SPTM_FILL_S3_6_C15_C11_1_14B8_BYTE` / `S3_6_C15_C11_1_14B8_BYTE` | lock-write mask only | `0..255` | Byte at `[S3_6_C15_C11_1 + 0x14b8]` in the lock-value derivation (27.0.1 enable `0xfffffff0270c5d84..5d94`, 27.2.1 enable `0xfffffff0270c6948..6958`); token `(1 | (byte << 1)) & 0xff`. Not readable from host; fill only from a future validated in-SPTM adapter. Not used by the read-only probe. |
| `SPTM_FILL_PEER_STATE_VA` / `PEER_STATE_VA` | exploit mask | nonzero canonical high-half VA, 8-byte aligned, distinct from target state VA | Derive from a validated live `AppleT8110DART` object graph/trace after slide validation. Read room must cover through `+0xc17`. The driver requires `peer_va != state_va` and re-reads both `state+0xc16` bytes to prove both indexes resolve to the same computed map entry before any trigger call. |
| `SPTM_FILL_PEER_MAP_INDEX` / `PEER_MAP_INDEX` | exploit mask | `0..255` | Read one byte at `peer_state_va + 0xc16` with `sptm_read8`. The driver cross-checks equality with this bound value and requires `map_ptr + target_index*0x10 == map_ptr + peer_index*0x10`; mismatch is a disjoint-entry falsifier (F2) and aborts before trigger validation. |
| `SPTM_FILL_GLOBAL_GATE_BYTE` / `GLOBAL_GATE_BYTE` | exploit mask | `0..255`; driver requires bit0 set | Read one byte at runtime `static_image_base + 0xfd369` (`0xfffffff027101369 + slide`) with `sptm_read8`. Derive from live map-init and SecureDT `dart-clock-protection` parsing, then cross-check the exact read. File zero is not a runtime value. Bit0 clear is falsifier F1 and returns `SPTM_UNSUPPORTED`. |
| `SPTM_FILL_GLOBAL_COMPLETION_BYTE` / `GLOBAL_COMPLETION_BYTE` | exploit mask | `0..255`; driver rejects `1` | Read one byte at runtime `static_image_base + 0xfd379` (`0xfffffff027101379 + slide`) with `sptm_read8`. Derive from live `dart-ps-wr-dis-entries` parse/copy completion and cross-check consistency with the gate/GAPF count. Value `1` selects the alternate per-instance path and is rejected before trigger validation. |
| `SPTM_FILL_TARGET_STATE_GATE` / `TARGET_STATE_GATE` | exploit mask | `0..255`; driver requires bit0 set | Read one byte at `target_state_va + 0xc10` with `sptm_read8`. Derive from live bootstrap-instance state configuration and cross-check the exact read. Bit0 clear is falsifier F1 (`SPTM_UNSUPPORTED`). |
| `SPTM_FILL_PEER_STATE_GATE` / `PEER_STATE_GATE` | exploit mask | `0..255`; driver requires bit0 set | Read one byte at `peer_state_va + 0xc10` with `sptm_read8`. Derive from live bootstrap-instance state configuration and cross-check the exact read. Bit0 clear is falsifier F1 (`SPTM_UNSUPPORTED`). |

Masks:

- `SPTM_FILL_MASK_READ` = slide + state VA + map pointer + map index.
- `SPTM_FILL_MASK_LOCK_WRITE` = read mask + nonce + lock byte. This mask exists
  for planning/validation only; no lock write is implemented.
- `SPTM_FILL_MASK_EXPLOIT` = read mask + peer state/index + global
  gate/completion + target/peer state gates. The exploit driver validates this
  mask before its first backend read. The new fields are required expectations
  cross-checked against runtime reads, never auto-filled defaults.

Binding workflow for read-derived values:

1. A future validated integration first supplies slide/state (after its own
   KASLR/leak validation).
2. Using the same abstract interface, it reads the map global and the
   `state+0xc16` byte via explicitly validated primitives.
3. It binds those observed values into `SPTM_FILL_MAP_PTR` and
   `SPTM_FILL_MAP_INDEX` as production (`SPTM_FIELD_SET`) values.
4. `sptm_probe_plan_build()` does not auto-fill or guess them; it validates all
   read-mask fields before its first backend call, then re-reads and requires
   exact equality.

Validation behavior (`sptm_fill_validate`):

- Production mode (`SPTM_MODE_PRODUCTION`) rejects any synthetic field with
  `SPTM_SYNTHETIC_FORBIDDEN`.
- Missing required fields produce `SPTM_FILL_UNSET` before any backend call.
- Set-but-invalid fields (including optional fields that are set) produce
  `SPTM_INVALID` before any backend call.
- `sptm_fill_set_synthetic()` is accepted only in
  `SPTM_MODE_TEST_SYNTHETIC`; it returns `SPTM_SYNTHETIC_FORBIDDEN` in
  production.
- `report` separates `missing_mask`, `invalid_mask`, `synthetic_mask`, and
  `first_bad`.

## Read-only probe plan

`sptm_probe_plan_build(profile, fill, ops, plan)` performs only reads:

1. Validate profile structure and all `SPTM_FILL_MASK_READ` fields **before any
   `kread64`/`kwrite64`/`kcall`**. Validate ops callbacks.
2. Derive `runtime_global = static_global + slide` with overflow/canonical
   checks; `kread64` it; require nonzero, canonical, 8-byte aligned, and equal
   to FILL `MAP_PTR`.
3. Read `state + 0xc16` via `sptm_read8`; require equality with FILL
   `MAP_INDEX` (implicitly `0..255` as a byte; explicit bound enforced in
   address derivation).
4. Derive `entry = map_ptr + index * entry_stride` using checked multiply/add
   (index `> 255` is `SPTM_BAD_INDEX`, arithmetic overflow is
   `SPTM_OVERFLOW`).
5. Read u16 max at `entry + 0xc`; require nonzero and `index < max`
   (`SPTM_RANGE` / `SPTM_BAD_INDEX`). Read u16 active at `entry + 0xe`;
   require `active <= max`.
6. Read `state + 0xbf7` byte.
7. Only if the profile has a per-entry lock (27.2.1), read `entry + 0x10`.
   27.0.1 never reads `entry + 0x10`.
8. Populate the plan. Any failure zeroes the plan. Backend statuses (for
   example `SPTM_FAULT`, `SPTM_RANGE`, `SPTM_UNALIGNED`) propagate unchanged.

The plan reports the derived addresses, limit, active count, lock bytes, and
profile identity. It contains no write or exploit action.

## Controlled exploit driver (27.0.1 only)

`sptm_exploit.h` / `src/sptm_exploit.c` is separate from the read-only probe
and implements the real orchestration logic that a future validated KRW/trigger
integration can call without changing architecture. It targets only
`&sptm_profile_ios_27_0_1`; 27.2.1 or any copied/modified profile returns
`SPTM_UNSUPPORTED` before backend reads.

### API and operation order

- `sptm_exploit_snapshot_capture(profile, fill, ops, out)` validates the
  `SPTM_FILL_MASK_EXPLOIT` mask and callbacks before reads, then reads:
  - the map pointer slot and verifies it equals FILL `MAP_PTR`;
  - target and peer `state+0xc16` bytes and verifies each equals its FILL;
  - computes both entry addresses with checked arithmetic and requires exact
    equality (shared entry);
  - target/peer lifecycle `+0xbf8`, lock `+0xbf7`, gate `+0xc10`, verifying
    both gates equal their FILL expectations;
  - global gate at static offset `0xfd369` and completion at `0xfd379`,
    verifying exact FILL equality;
  - entry key qword at `+0x0`, match `w11` at `+0x8`, max u16 at `+0xc`, and
    active u16 at `+0xe`; requires `max != 0`, `index < max`, `active <= max`.
  Every failure zeroes the output and propagates backend errors.
- `sptm_exploit_preflight(...)` runs snapshot capture and then requires global
  gate bit0 set, completion `!= 1`, both state gates bit0 set, both lifecycle
  bytes `3`, and both state lock bytes `0`. Inconsistent readable
  configurations return `SPTM_UNSUPPORTED` (F1/falsifier boundary).
- `sptm_exploit_run(...)` validates exact 27.0.1 profile, config bounds
  (`attempts` in `1..8`), all exploit FILLs, KRW callbacks, and presence of
  both trigger callbacks before any read. It captures one preflight snapshot,
  checks action preconditions (`enable`: `max-active >= 2`; `disable`:
  `active >= 2`), calls `trigger.validate` once, then for each bounded attempt
  it invokes the trigger, captures a post snapshot, and verifies all fixed
  fields/key/match/max/gates/map pointer/state VAs/lock bytes stayed stable.
  It performs no direct writes and never calls `sptm_write*`/`sptm_kwrite*`.
- Baseline experiment: invokes single `ENABLE`/`DISABLE` on target then peer
  and expects delta `+2`/`-2` and post lifecycle `3`/`2`.
- Concurrent race: invokes a two-call concurrent pair and requires trigger
  reports both started/completed on distinct CPUs. Any valid active delta
  different from the sequential expectation is reported as
  `SPTM_EXPLOIT_RACE_ANOMALY`; equal delta is `RACE_NO_ANOMALY`; missing
  overlap is `RACE_NO_OVERLAP` and never promoted to an anomaly. A fatal
  report returns `SPTM_FAULT`, sets `FATAL_OBSERVED`, and performs no
  post-fatal snapshot read.

### Explicit trigger boundary

```c
typedef struct sptm_exploit_trigger_ops {
    void *ctx;
    sptm_status_t (*validate)(void *ctx, const sptm_profile *profile,
                              const sptm_exploit_snapshot *snapshot,
                              sptm_exploit_trigger_caps *caps);
    sptm_status_t (*invoke)(void *ctx,
                            const sptm_exploit_trigger_call *calls,
                            uint32_t call_count, bool concurrent,
                            sptm_exploit_trigger_result *result);
} sptm_exploit_trigger_ops;
```

The capacity contract must report version `1`, a nonempty mechanism name,
`supports_single`, and for races `supports_concurrent_pair`,
`supports_distinct_cpus`, and `max_calls >= 2`. The trigger must perform the
actual enable/disable state transitions through an independently validated
mechanism; it must not pretend that passing an SPTM static VA to raw kernel
`kcall` works. The driver passes only target/peer runtime state VAs, map index,
and expected shared entry VA in `sptm_exploit_trigger_call`.

### Integration outline (future validated code only)

1. Implement `sptm_krw_ops.kread64/kwrite64/kcall` in a separate concrete
   adapter after live primitive validation (parent 0x1Break stays untouched).
2. Derive every value in `SPTM_FILL_MASK_EXPLOIT` and bind each with
   `sptm_fill_set` in production mode; keep them `SPTM_FIELD_UNSET` until
   validated. Never use synthetic mode in production.
3. Implement `trigger.validate` to refuse unless an independently validated
   trigger path can cause the requested SPTM state operations, and
   `trigger.invoke` to execute one call or the synchronized pair and report
   real start/completion/overlap/CPU/fatal observations.
4. Call `sptm_exploit_run(&sptm_profile_ios_27_0_1, &fill, &krw, &trigger,
   &config, &result)` once per fresh baseline/race precondition. Check the
   returned status and `result.outcome`; a `RACE_ANOMALY` is a counter anomaly
   signal only, not proof of a protection bypass.

### Status/outcome meanings

- `SPTM_OK` means the experiment completed; inspect `result.outcome`
  (`BASELINE_MATCHED`, `BASELINE_MISMATCH`, `RACE_ANOMALY`,
  `RACE_NO_ANOMALY`, `RACE_NO_OVERLAP`).
- Non-OK statuses fail closed: FILL/validation errors, backend faults, trigger
  failures, invariant/drift failures, and `SPTM_FAULT` for fatal/incomplete
  trigger reports. `SPTM_UNSUPPORTED` covers wrong profile, disabled gates,
  alternate completion path, wrong lifecycle/locks, or trigger capability
  refusal.
- No result establishes C4/C5 or a jailbreak. Live protection-effect testing
  remains open.

## Abstract interface and wide helper caveat

`sptm_krw_ops` is a function pointer table plus opaque `ctx`:

```c
typedef struct sptm_krw_ops {
    void *ctx;
    sptm_status_t (*kread64)(void *ctx, uint64_t addr, uint64_t *out);
    sptm_status_t (*kwrite64)(void *ctx, uint64_t addr, uint64_t value);
    sptm_status_t (*kcall)(void *ctx, uint64_t fn_addr,
                           const uint64_t *args, size_t nargs, uint64_t *ret);
} sptm_krw_ops;
```

- Direct 64-bit access requires 8-byte alignment; `sptm_read16`/`write16`
  require 2-byte alignment; `sptm_read32`/`write32` require 4-byte alignment;
  byte helpers accept any address. Misaligned requests return `SPTM_UNALIGNED`
  before any backend call. Range/overflow errors return `SPTM_RANGE` or
  `SPTM_OVERFLOW`.
- `sptm_read8/16/32` issue aligned `kread64` calls (one per containing 8-byte
  word) and extract little-endian bytes.
- `sptm_write8/16/32` are **non-atomic read-modify-write helpers**: they read
  the containing aligned 8-byte word, modify only the target bytes, and write
  the whole word back. This preserves neighboring bytes in the helper tests,
  but concurrent writers/live SPTM state would race. Any use near live SPTM
  state, counters, or map entries requires a device-validated atomic-safe
  design. They are planned-only utilities in this skeleton.
- `sptm_kwrite_bytes` similarly performs RMW and can leave partial changes if a
  later backend call fails; callers needing strict no-partial behavior must
  use a backend that provides atomic/transactional guarantees.
- No raw pointer dereference of a kernel address appears in this layer; kernel
  addresses are only 64-bit integers passed to callbacks.

## 0x1Break integration contract

`sptm_adapter_0x1break.h` / `src/sptm_adapter_0x1break.c` currently provide:

- `sptm_0x1break_ops_init(&ops)` installs three placeholder callbacks that
  always return `SPTM_NOT_IMPLEMENTED`, set `ops->ctx = NULL`, and touch no
  memory. No kernel address or external function pointer is stored.
- `sptm_adapter_select(kind, &ops)`:
  - `SPTM_ADAPTER_0X1BREAK_PLACEHOLDER` returns the placeholder ops.
  - `SPTM_ADAPTER_0X1BREAK_LIVE` returns `SPTM_UNSUPPORTED` and leaves ops
    zeroed because no live adapter exists.
  - `SPTM_ADAPTER_NONE` returns `SPTM_UNSUPPORTED`; unknown kinds return
    `SPTM_INVALID`.

Future integration requirements (not implemented here):

1. Do not modify parent `0x1Break` code for this skeleton. A separate future
   adapter implementation must provide `kread64`, `kwrite64`, and `kcall`
   callbacks and a context.
2. Replace the placeholder only after the underlying primitives and live SPTM
   KASLR slide have been independently validated on device. The static VAs and
   layout above are not a runtime address source.
3. Populate the FILL config with production-bound, validated values. Never
   bind synthetic fixtures in production mode and never default missing values.
4. Keep the read-only probe free of writes. If a lock-write experiment is ever
   designed, it needs its own review, the lock-write FILL mask, and an
   atomic-safe design that accounts for the RMW caveat; nothing in this
   skeleton performs or authorizes it.

## Test coverage summary

`tests/test_sptm_device.c` runs standalone against a fake region-based backend
that implements aligned 64-bit reads/writes, rejects unaligned/out-of-range
accesses, can inject read faults, counts every call, and returns
`SPTM_UNSUPPORTED` for `kcall`.

Verified areas (2,781 checks total; original 751 preserved, FILL loop now
covers new fields, plus new exploit sections):

- Static evidence constants and profile descriptors for 27.0.1 and 27.2.1,
  including compile-time `_Static_assert` layout checks (60).
- Placeholder adapter: every op returns `SPTM_NOT_IMPLEMENTED`, performs no
  access, and live selection is refused (27).
- FILL fail-closed behavior: unset/invalid required fields reject with zero
  backend calls; production rejects synthetic values; synthetic test mode
  passes; lock-write mask requires the optional nonce/byte fields (311).
- Checked arithmetic: stride 0x10/0x18, entry `+0xc`/`+0xe`/`+0x10`, state
  `+0xbf7`/`+0xc16`, overflow, misalignment, canonical checks, index bound
  `0..255`, and range rejection (58).
- Read-only probe for both profiles: verifies expected values and addresses
  (`map_ptr + 3*0x10` vs `+3*0x18`), correct limit/active/lock reads, no
  out-of-range reads, no writes, mismatch rejection, fault propagation, and
  unaligned policy (185 + 40).
- Wide RMW helpers on fake memory: `write8/16/32` update only target bytes and
  preserve neighbors, all backend calls are aligned, unaligned/out-of-range
  requests are rejected (including no write when the read phase faults), and
  generic byte read/write helpers behave consistently (85).
- Read helpers and fake kcall behavior (57).
- Exploit FILL validation: new FILL IDs/mask/required flags/descriptor
  derivations; missing/invalid/synthetic rejection before reads or trigger
  calls (523).
- Exploit preflight: 15-read snapshot, shared-entry equality, disjoint entry,
  same-state rejection, 27.2.1/copied-profile rejection, runtime/FILL
  mismatches, disabled gates/completion/lifecycle/locks, entry invariants,
  fault propagation, zeroed output (556).
- Trigger contract: missing/incomplete callbacks, invalid config, trigger
  validate failures, capability contract failures, ordering (validate after
  preflight, invoke after validate), zero backend writes/kcall (245).
- Baseline/race behavior: sequential enable/disable matches delta +2/-2;
  multi-attempt bound; baseline mismatch; concurrent enable/disable lost-update
  anomaly; no-anomaly and no-overlap outcomes; disable/headroom/overflow
  preconditions; fatal trigger report with no post-fatal read (348).
- Trigger errors and drift: invoke errors, incomplete/out-of-range masks,
  same-CPU overlap claim, post-trigger key/max/lock/lifecycle/gate/completion/
  map-pointer drift, repeated-attempt precondition refusal, negative
  wrong-gate control, outcome name helpers (286).
- Every exploit test asserts zero `kwrite64`/`kcall` calls and synthetic-only
  fixtures; the fake trigger mutates test buffers directly.

## Explicit non-claims

This project does not claim, implement, or test:

- live kernel read/write or arbitrary kernel call;
- an SPTM KASLR slide leak or derivation;
- any real device address, heap pointer, lock value, or nonce;
- a validated SPTM trigger or execution of internal SPTM VAs through raw
  `kcall`;
- safe live modification of SPTM state or GAPF map entries;
- a protection bypass, jailbreak, panic outcome, or device behavior;
- causal proof C4/C5 from a counter anomaly. A lost update observed under the
  fake trigger is a model-orchestration result, never a jailbreak claim.
