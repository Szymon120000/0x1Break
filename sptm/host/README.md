> [!WARNING]
> **THIS PROJECT DOES NOT WORK.** There is no working exploit, kernel read/write (KRW), KASLR leak, SPTM bypass, jailbreak, or usable payload in this repository. Everything here is unfinished security research, diagnostic code, and static/live evidence. Crashes and panics are not exploitation. Check `STATUS.md` for details.

# Host-side T8110 DART GAPF static-semantics model

## What this is

This directory is a host-compilable C11 model of the SPTM T8110 DART GAPF
clock-protection counter instructions observed in the supplied D84AP SPTM
images. It is a deterministic instruction-semantics model and test harness.

It is **not** a kernel driver, an exploit, a live adapter, or proof that the
modeled race is reachable on a device. No code here performs kernel read/write
or kernel call; the only backend is an in-process simulated byte array.

The model consumes the abstract `sptm_krw_ops` interface (`sptm_krw.h`). A
future 0x1Break adapter could supply that interface only after live primitive
and KASLR validation, neither of which exists in this project.

## Files

| Path | Purpose |
| --- | --- |
| `include/sptm_status.h` | Host model status codes and `sptm_status_str` |
| `include/sptm_fill.h` | Fail-closed FILL value wrapper and validation |
| `include/sptm_krw.h` | Abstract 64-bit read/write/call table and width helpers |
| `include/sptm_sim_mem.h` | Simulated memory backend implementing `sptm_krw_ops` |
| `include/sptm_gapf_model.h` | Profile, result, hook, and model API |
| `src/sptm_fill.c` | FILL wrapper implementation |
| `src/sptm_krw.c` | Status names, checked width helpers, placeholder ops |
| `src/sptm_sim_mem.c` | Aligned simulated memory, fault injection, call counters |
| `src/sptm_gapf_model.c` | GAPF enable/disable semantics and cooperative hooks |
| `tests/test_gapf_model.c` | Standalone strict test runner |
| `Makefile` | Strict build plus ASan/UBSan build and test targets |

## Build and test

From the repository root (`sptm/`):

```sh
make -C host clean test       # strict C11 build + normal tests
make -C host test-san         # ASan/UBSan build + tests
make -C host all              # both
```

Direct strict compile equivalent:

```sh
gcc -std=c11 -Wall -Wextra -Werror -pedantic -O2 -Ihost/include \
    host/src/sptm_fill.c host/src/sptm_krw.c host/src/sptm_sim_mem.c \
    host/src/sptm_gapf_model.c host/tests/test_gapf_model.c \
    -o host/build/test_gapf_model
```

The Makefile adds `-B/usr/bin` when `/usr/bin/as` exists because the workspace
can put an Apple-target assembler first in `PATH`. No kernel headers, inline
assembly, or device frameworks are used. The normal suite contains 346 checks;
the sanitizer build runs the same checks with AddressSanitizer and
UndefinedBehaviorSanitizer.

## Modeled static behavior

The model separates the two supplied versions with `sptm_profile`:

| Property | 27.0.1 | 27.2.1 |
| --- | --- | --- |
| GAPF state lock byte | `state + 0xbf7` | `state + 0xbf7` |
| State configuration gate byte | `state + 0xc10` bit 0 | `state + 0xc10` bit 0 |
| Per-state map index byte | `state + 0xc16` | `state + 0xc16` |
| Map global static pointer slot | `0xfffffff027101380` | `0xfffffff027101380` |
| Map entry stride | `0x10` | `0x18` |
| Entry max count (u16) | `entry + 0xc` | `entry + 0xc` |
| Entry active count (u16) | `entry + 0xe` | `entry + 0xe` |
| Per-entry lock byte | absent | `entry + 0x10` |
| Enable static function start | `0xfffffff0270c5d34` | `0xfffffff0270c68f8` |
| Disable static function start | `0xfffffff0270c7620` | `0xfffffff0270c8364` |

All addresses are link-time static VAs; they are not runtime addresses.

### Enable / disable semantics

- Both versions take the per-state lock at `state + 0xbf7` and check the state
  configuration gate bit at `state + 0xc10`. A clear gate at this pre-entry
  check is modeled as a benign skip (`gate_skipped`).
- 27.0.1 reads the active count, adds one, stores the new value, then reads the
  max count and branches to a noreturn panic when `max < new`. The store
  happens before the check. Disable reads the active count, subtracts one with
  no zero check, and stores the wrapped u16 (`0 -> 0xffff` modeled as
  `underflow_occurred`).
- 27.0.1 uses no per-entry lock. Its per-state lock only serializes operations
  that share the same state object; it does not protect a shared map entry from
  a different state/CPU.
- 27.2.1 takes a per-entry lock at `entry + 0x10` after the per-state lock. If
  that lock byte is nonzero, the enable/disable path reports the modeled 27.2.1
  violation (`SPTM_ERR_VIOLATION`, class 6, index 40,
  `VIOLATION_T8110_DART_UNGANG_GAPF_RACE`).
- After acquiring the entry lock, 27.2.1 re-reads the state gate. A clear bit
  there is an unexpected configuration inconsistency in the static code; the
  model records `config_inconsistency`, increments the panic counters, and
  returns `SPTM_ERR_PANIC`. The pre-entry-lock clear case remains a benign skip.
- Under the entry lock, 27.2.1 enable checks `old >= limit` before storing and
  panics without a store when true; otherwise it stores `old + 1`. Disable
  checks `active == 0` before subtracting and returns `SPTM_ERR_COUNTER_ZERO`
  (also counted as a panic) without a store; otherwise it stores `active - 1`.
- The static resolver mapping for class 6 / index 40 is documented in
  `../docs/static-analysis.md` and `../evidence/sptm_violation.json`. The
  descriptor flag byte checked by the resolver guard is zero in both file
  images; runtime descriptor initialization and dispatch remain unresolved.

### Cooperative scheduling and hook limits

The host model simulates a deterministic cooperative scheduler, not real CPU
concurrency. A user hook may run at six instruction boundaries:

1. `SPTM_HOOK_AFTER_STATE_LOCK_ACQUIRE`
2. `SPTM_HOOK_AFTER_ENTRY_LOCK_ACQUIRE`
3. `SPTM_HOOK_AFTER_COUNT_LOAD`
4. `SPTM_HOOK_AFTER_COUNT_STORE`
5. `SPTM_HOOK_BEFORE_STATE_LOCK_RELEASE`
6. `SPTM_HOOK_AFTER_ENTRY_LOCK_RELEASE`

A hook may re-enter `sptm_gapf_enable` or `sptm_gapf_disable` for another state
to explore an interleaving. Hooks are suppressed while inside a hook invocation
to keep schedules deterministic. The simulated backend treats an observed zero
lock byte followed by a write as lock acquisition; an observed nonzero byte
reports `SPTM_ERR_LOCK_BUSY`. A wrong token at release reports
`SPTM_ERR_LOCK_MISMATCH`. This abstraction is sufficient to test the instruction
ordering, not to establish hardware atomicity or real scheduling.

The SPTM noreturn panic and violation branches are surfaced as error statuses
so host tests terminate deterministically. The model's cleanup releases any
simulated locks it acquired; real SPTM would not return through an unlock path
on those branches. Runtime panic behavior and security outcome are unproven.

### Gate byte not modeled

Both SPTM images also read a global file byte at static VA
`0xfffffff027101369` before the `state + 0xc10` gate. The file byte is zero in
`__DATA,__bss`, but its runtime semantics and value are unresolved. The host
model intentionally does **not** model that global byte. See `../docs/fill.md`.

## FILL handling

The model refuses to run with invented runtime values. Before any backend call,
`sptm_gapf_enable`/`sptm_gapf_disable` require:

- `cfg.map_slot_va`: validated runtime address of the global map pointer slot
  (`0xfffffff027101380 + slide`), nonzero and 8-byte aligned;
- `state.state_va`: validated runtime `state` VA, nonzero and 8-byte aligned
  with room through offset `0xc17`;
- `state.s3_6_c15_c8_0`: nonzero CPU-private value;
- `state.s3_6_c15_c11_1_byte`: `0..255`, converted to the modeled CAS token
  `1 | (byte << 1)`.

`allow_synthetic_fixtures` permits test values only. Unset or invalid FILLs
return errors before the backend sees any call. The last two CPU-private values
do not exist on the host and are synthetic-only in this test model. Exact
derivation procedures and the full project FILL table are in
`../docs/fill.md`.

## Explicit non-claims

This model does not claim, implement, or test:

- a live kernel R/W or kernel call primitive;
- an SPTM KASLR leak or runtime address derivation;
- real concurrency, hardware CAS success, or scheduler preemption;
- runtime reachability of the unganged-GAPF race on an iPhone 15 Pro Max;
- that the race yields a usable SPTM protection bypass or exploit;
- runtime descriptor flag initialization, GMMU/TLBI verification enablement,
  or SmartIO DART registration;
- any modification of the parent 0x1Break code.
