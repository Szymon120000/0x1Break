> [!WARNING]
> **THIS PROJECT DOES NOT WORK.** There is no working exploit, kernel read/write (KRW), KASLR leak, SPTM bypass, jailbreak, or usable payload in this repository. Everything here is unfinished security research, diagnostic code, and static/live evidence. Crashes and panics are not exploitation. Check `STATUS.md` for details.

# Validation and test record

## Scope

All validation is host-side or static. No live device was contacted, no
kernel memory was accessed, and no runtime address or FILL value was measured.
The device skeleton runs against a fake region backend with synthetic test
fixtures; the host model runs against an in-process simulated byte array.

## Commands

From `sptm/`:

```sh
# Full validation: regenerate evidence, independent verify, host normal +
# sanitizer tests, device skeleton tests.
make validate

# Individual stages
python3 tools/gen_evidence.py
python3 tools/verify_evidence.py
make -C host clean test
make -C host clean test-san
make -C device clean test
```

`tools/gen_evidence.py` uses the read-only inputs and rewrites the deterministic
evidence/trace bundle. `tools/verify_evidence.py` does not call the generator;
it re-parses and re-disassembles the inputs independently.

## Latest validation results

### Evidence generation and verification

- Generator: verified all 10 input SHA-256/size records (plus Mach-O UUIDs where
  applicable), re-derived the checked raw facts, and wrote 9 generated files
  plus `evidence/manifest.json`.
- Independent verifier: **14,995 checks passed**.
- Determinism: a second full generator run produced byte-identical SHA-256
  hashes for all evidence JSON files, `.work/smartio_trace.json`, and
  `.work/smartio_trace.md`.
- Path scan: generated evidence and trace outputs contain no `/home/`, `/tmp/`,
  `nottelling`, `/Users/`, `/private/`, `/var/`, or `/opt/` path tokens.
- JSON checks: all JSON files use sorted keys, two-space pretty formatting, a
  trailing newline, relative paths, and no generation timestamps or timestamp
  keys.

The independent verifier checks include:

- manifest schema, target/scope fields, input hashes/sizes/UUIDs, output file
  set, output hashes/sizes, canonical sorted-key JSON, and absence of forbidden
  path tokens;
- both DeviceTree payloads: node/property/string counts, raw length sums,
  target node offsets/counts/properties, identity strings, GMMU/TLBI property
  presence/absence, phandle resolution for SmartIO/ADMAC mapper links, and the
  exact four property differences;
- both SPTM images: GAPF anchor start/stop/instruction counts and boundary raw
  words, critical instruction bytes, static gate/map slot file bytes, verify
  instruction bytes, 27.2.1 log targets and violation `bl` target;
- SPTM violation evidence: resolver/wrapper/logger anchor bytes, descriptor
  guard instructions, descriptor table pointer words and zero flag bytes,
  class 0 / class 6 / class `0xff` string tables, class 6 index mapping, and
  GMMU/TLBI string VAs/presence;
- GAPF enable/disable patchdiffs: independent `run_diff` calls compared in full
  against the evidence JSON, plus relative binary paths, instruction counts,
  block counts/kinds, and ratios;
- SmartIO firmware: Mach-O segments/sections, UUIDs, symbol counts/aliases/key
  symbol values, version and tail strings, embedded data blob bytes/diffs,
  qword deltas, helper `0x91a0` bytes and direct BL call sites, and an
  independent layout-aware semantic diff rerun with full equality including
  the sole `0xc918` insertion and naive-diff comparison counts;
- kernel SmartIO trace: kernelcache/symbol-map hashes and symbol counts, key
  symbol addresses and names, synthetic primary-symbol caveat, static strings,
  global table sample bytes, 21 direct BL call sites per build with target
  resolution/raw bytes, DeviceTree static link, trace limits/non-claims, and
  `.work/smartio_trace.md` consistency.

### Host model tests

Command: `make -C host clean test` (strict C11 with
`-Wall -Wextra -Werror -pedantic -O2`).

Result: **346 checks passed**, 0 failures. Sections:

- `test_static_layout_and_fill_derivations`
- `test_placeholder_adapter`
- `test_fill_policy_and_fail_safe`
- `test_wide_krw_helpers_and_sim_backend`
- `test_normal_counter_transitions`
- `test_lock_busy_and_scope_order`
- `test_lock_release_mismatch`
- `test_gate_skip_and_config_inconsistency`
- `test_2701_lost_update_enable_race`
- `test_2701_limit_bypass_race_vs_sequential`
- `test_2701_disable_race_and_underflow`
- `test_2721_entry_lock_serializes_and_violation`
- `test_2721_disable_race_violation`
- `test_same_state_contention_blocked`
- `test_backend_and_validation_errors`
- `test_index_and_pointer_validation`

Command: `make -C host clean test-san` (strict C11 at `-O1 -g` with
AddressSanitizer and UndefinedBehaviorSanitizer,
`-fno-sanitize-recover=all`, leak detection enabled).

Result: **346 checks passed**, 0 failures, no sanitizer or leak findings.

These tests use the simulated memory backend and cooperative hook scheduler.
They verify the model's instruction-order semantics, not live hardware behavior
or exploitability.

### Device-side skeleton tests

Command: `make -C device clean test` (strict C11 with
`-Wall -Wextra -Werror -pedantic -O2`).

Result: **2,781 checks passed**, 0 failures:

| Test section | Checks |
| --- | ---: |
| `profiles_and_static_evidence` | 60 |
| `adapter_placeholder` | 27 |
| `fill_gating` | 311 |
| `address_derivation` | 58 |
| `probe_2701` | 185 |
| `probe_2721` | 40 |
| `wide_rmw_helpers` | 85 |
| `read_helpers_and_fake_kcall` | 57 |
| `exploit_fill_validation` | 523 |
| `exploit_preflight` | 556 |
| `exploit_trigger_contract` | 245 |
| `exploit_baseline_and_race` | 348 |
| `exploit_trigger_errors_and_drift` | 286 |
| **Total** | **2,781** |

All tests run on the host against the fake region backend and synthetic FILL
fixtures. The 751 original probe/FILL/harness assertions remain covered; the
FILL iteration now includes the six new exploit fields and five exploit-driver
sections were added. The placeholder 0x1Break adapter returns
`SPTM_NOT_IMPLEMENTED` and touches no backend memory. The live adapter
selection is refused.

The exploit-driver tests exercise the 27.0.1-only snapshot/preflight path
(15 reads), shared-entry equality, strict FILL expectation cross-checks,
trigger capability contract, bounded baseline and concurrent-race
orchestration, outcome classification, drift/invariant failure, and
fatal/incomplete trigger reports using a fake in-process trigger only. Every
exploit test asserts zero `kwrite64` and `kcall` calls; the driver itself only
uses the abstract read callback and delegates all state transitions to the
explicit trigger boundary. These tests validate orchestration logic, not a
live trigger or protection effect.

### Static documentation scope

The static queue/controller, poller, state life-cycle, map-init, bootstrap-
instance, big bootstrap init, class-init callback, and theoretical-bypass
extracts did not add host/device checks or change the deterministic evidence
format. Their check counts remain **14,995** evidence checks, **346** host
normal checks, **346** host sanitizer checks, and **2,781** device checks.
Those static systems are not modeled by the host/device C tests; the device
exploit driver only consumes the specific state/entry/global fields listed in
its FILL mask against synthetic fixtures; see
[static-analysis.md](static-analysis.md) and
[theoretical-bypass.md](theoretical-bypass.md). `make validate` remains green
after documentation reconciliation.

### Parent-tree audit

From the parent repository root, validation recorded:

- `git status --short` shows only `?? sptm/`.
- `git diff --name-only` is empty.
- No parent file was modified and no commit was made.

## Explicit validation limits

- There are **no live-device tests** in this project.
- There is **no live kernel R/W primitive or KASLR slide**, so no runtime
  address, HEAP pointer, lock token, CPU-private value, or device race outcome
  is validated.
- Static verification proves internal consistency of the recorded raw facts and
  re-derivable evidence; it does not prove runtime reachability or security
  impact.
- The host model's cooperative hooks are a deterministic test abstraction, not
  real concurrency or hardware CAS behavior.
- The device skeleton's read-only probe has not run on a device.
- The controlled exploit driver has not run on a device: no live SPTM
  trigger exists, no raw `kcall` is assumed able to invoke internal SPTM VAs,
  and the host fake trigger only checks orchestration logic.
- A reported `RACE_ANOMALY` under the fake trigger is an orchestration/model
  result, not a live counter anomaly, protection bypass, or jailbreak.
- GMMU/TLBI verification runtime enablement, violation descriptor runtime
  initialization/relocation, global gate/completion bytes
  `0xfffffff027101369`/`0xfffffff027101379`, map-init globals/arena,
  bootstrap-stage word `0xfffffff0271061c0`, state lifecycle/queue fields, and
  SecureDT runtime properties remain unresolved `FILL:` items.
- Queue/controller, poller, state lifecycle, map-init, bootstrap-instance,
  big bootstrap init, and class-init callback findings are static-only; the
  host model does not simulate them and no live reachability is proven.
- Fatal/noreturn paths terminate observed execution and are modeled as error
  statuses only for deterministic testing; no effect past a fatal call is
  validated.
- SmartIO kernel driver binding, mapper selection, DMA-to-SPTM validation, and
  runtime security meaning of the firmware insertion remain unproven.
- The theoretical bypass TBP-1 is untested and remains a falsifiable
  hypothesis, not a working exploit or demonstrated protection bypass.
