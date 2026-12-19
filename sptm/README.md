> [!WARNING]
> **THIS PROJECT DOES NOT WORK.** There is no working exploit, kernel read/write (KRW), KASLR leak, SPTM bypass, jailbreak, or usable payload in this repository. Everything here is unfinished security research, diagnostic code, and static/live evidence. Crashes and panics are not exploitation. Check `STATUS.md` for details.

# SPTM T8110 DART GAPF research project (D84AP, iOS 27.0.1)

## Status at a glance

This is a **static-analysis, evidence-verification, and host-simulation
project** for the SPTM code surrounding the Apple T8110 DART GAPF clock
protection counter on iPhone 15 Pro Max (`iPhone16,2`, `D84AP`, A17 Pro,
iOS 27.0.1 build `24A446`, SPTM `820.0.22`). It compares the supplied D84AP
27.0.1 images with D84AP 27.2.1 images where available.

**No live-device validation has been performed.** There is no kernel read/write
primitive, no KASLR slide, no runtime kernel address, and no live SPTM access in
this repository. The 0x1Break boundary is an abstract interface plus a
fail-closed placeholder. Every unknown runtime value is a `FILL:` field with a
documented derivation procedure.

The device-side code now includes a 27.0.1-only controlled exploit orchestrator
(`device/include/sptm_exploit.h`, `device/src/sptm_exploit.c`) for future
integration. It reads only via the abstract KRW callback, refuses 27.2.1 and
incomplete FILL/trigger contracts, and delegates all enable/disable state
transitions to an explicit trigger boundary that must perform the actual SPTM
operations through an independently validated mechanism. Host tests use
synthetic fixtures and a fake trigger only; no live trigger, counter anomaly,
protection bypass, or jailbreak is implemented or demonstrated.

What the static evidence supports:

- 27.0.1 SPTM uses a per-state lock and a map entry stride of `0x10` with **no
  per-entry lock**. Its enable path stores the incremented active count before
  checking the limit; its disable path subtracts without a zero check.
- 27.2.1 SPTM adds a per-entry lock at `entry + 0x10` (stride `0x18`), checks
  the limit before storing on enable, and checks for a zero active count before
  subtracting on disable. A busy per-entry lock reaches a violation path that
  static resolver/string-table evidence maps to class `6`, index `40`,
  `VIOLATION_T8110_DART_UNGANG_GAPF_RACE`.
- The static D84AP DeviceTree links `sio` and `admac-sio` through mapper
  phandles under a `dart,t8110` node (`/device-tree/arm-io/dart-sio`), and the
  27.2.1 kernelcache contains direct calls from the kernel SmartIO driver
  methods to `AppleT8110DART` setup helpers. This is static topology and call
  evidence only; runtime driver binding and DMA registration are unproven.
- Static disassembly further records the `state+0xbf8` lifecycle, the two-slot
  queue/controller `0xfffffff0270c2640`, poller `0xfffffff0270c298c`, map-init
  global writes and SecureDT lookups, bootstrap-instance
  `0xfffffff0270cd018`, big bootstrap init `0xfffffff0270d9968`, class-init
  callback `0xfffffff0270e236c`, and the violation resolver/descriptor tables.
  These are link-time facts only; the host model does not simulate them.

What is **not** established:

- whether the modeled race can be triggered from userspace or a device DMA
  path on live hardware;
- whether any future validated trigger can cause the required SPTM state
  transitions through the available 0x1Break boundary (raw kernel `kcall` into
  internal SPTM VAs is not assumed); no live trigger adapter exists;
- whether any race outcome yields a usable SPTM protection bypass or exploit;
- runtime values of KASLR-derived addresses, heap pointers, CPU-private lock
  tokens, global gate/completion bytes (`0xfffffff027101369`,
  `0xfffffff027101379`), map-init counters/pointers, bootstrap-stage word
  `0xfffffff0271061c0`, SecureDT property presence, state lifecycle/queue
  fields, or violation descriptor flags;
- whether runtime class-init and bootstrap paths initialize descriptor flags
  and dispatch as assumed, or whether SmartIO DMA reaches SPTM T8110 helpers;
- runtime enablement of the 27.2.1 GMMU/TLBI verification strings, whose
  DeviceTree properties are absent from both D84AP images.

Read [docs/static-analysis.md](docs/static-analysis.md) for the evidence
summary, [docs/theoretical-bypass.md](docs/theoretical-bypass.md) for the
falsifiable theoretical-bypass criteria and runtime residue, and
[docs/fill.md](docs/fill.md) before treating any address as more than a
link-time static fact.

## Directory map

| Path | Contents |
| --- | --- |
| `inputs/d84ap/v2701/`, `inputs/d84ap/v2721/` | Read-only D84AP SPTM, SmartIO firmware, and DeviceTree images |
| `../inputs/` | Read-only parent kernelcache decoded images and symbol maps used for the static SmartIO driver trace |
| `tools/` | Read-only parsers, patch/semantic diff tools, deterministic evidence generator, independent verifier |
| `evidence/` | Generated deterministic JSON evidence bundle plus manifest |
| `.work/` | Generated SmartIO static trace (`smartio_trace.md`, `smartio_trace.json`) and working analysis extracts |
| `host/` | Host-compiled C11 GAPF semantics model and simulated-memory tests |
| `device/` | Host-compilable device-side C skeleton, fail-closed FILL layer, read-only probe plan, controlled 27.0.1 baseline/race orchestrator with explicit trigger boundary, placeholder 0x1Break adapter |
| `docs/` | Plain-English analysis, FILL derivation, SmartIO path, and validation documentation |

Only files under `sptm/` are modified by this project. Parent 0x1Break code is
untouched.

## Quick start

All commands are run from `sptm/`:

```sh
# Regenerate evidence, independently verify it, and run all host tests
make validate

# Individual steps
python3 tools/gen_evidence.py
python3 tools/verify_evidence.py
make -C host clean test test-san
make -C device clean test
```

`make validate` first regenerates the evidence bundle, then runs the
independent verifier, then compiles and runs the host model tests (strict C11
and ASan/UBSan) and the device-side skeleton tests. The host tests are
host-only and use synthetic simulated memory. The device skeleton tests use a
fake region backend and synthetic FILL values only.

## Evidence bundle

`tools/gen_evidence.py` checks the exact size, SHA-256, and (where applicable)
Mach-O UUID of every input before deriving facts from raw bytes. It writes
sorted-key, relative-path JSON and a manifest. `tools/verify_evidence.py` does
not call the generator; it re-parses the images and disassembles the ranges
again, independently recomputing the checked facts, including both GAPF
patchdiffs and the layout-aware SmartIO semantic diff.

Generated files:

| File | Contents |
| --- | --- |
| `evidence/manifest.json` | Input hashes, output hashes/sizes, scope flags, target identity |
| `evidence/sptm_gapf.json` | GAPF enable/disable anchors, instruction counts, verified instruction bytes, static layout |
| `evidence/patchdiff_enable_2701_vs_2721.json` | Normalized enable patchdiff with raw instruction records |
| `evidence/patchdiff_disable_2701_vs_2721.json` | Normalized disable patchdiff with raw instruction records |
| `evidence/sptm_violation.json` | Violation resolver anchors, descriptor table, class 0/6/0xff string tables, GMMU/TLBI strings |
| `evidence/devicetree.json` | DeviceTree parses, selected nodes/properties, phandle resolution, four property differences |
| `evidence/smartio_firmware.json` | SmartIO firmware layout, symbol table, embedded data blob, qword deltas, helper `0x91a0` sites, layout-aware semantic diff |
| `evidence/smartio_dma.json` | Kernelcache SmartIO/AppleT8110DART static call trace and trace-caveat record |
| `.work/smartio_trace.md` / `.json` | Human-readable and machine-readable copy of the static kernel SmartIO DMA path trace |

The manifest covers 10 verified inputs and 9 generated output files (the
manifest excludes itself). All paths in generated JSON are relative to `sptm/`.
See [docs/validation.md](docs/validation.md) for current check counts and
validation commands.

## Main documents

- [docs/README.md](docs/README.md) — documentation index.
- [docs/static-analysis.md](docs/static-analysis.md) — target, input hashes,
  SPTM GAPF findings, patchdiff results, violation metadata, DeviceTree facts,
  SmartIO firmware deltas, and static limits.
- [docs/exploit-model.md](docs/exploit-model.md) — plain-English explanation
  of the suspected unganged-GAPF counter race and what the host model does and
  does not prove.
- [docs/theoretical-bypass.md](docs/theoretical-bypass.md) — falsifiable
  theoretical-bypass hypothesis, static/model/hypothesis boundaries, runtime
  `FILL:` residue, and non-executed live validation criteria.
- [docs/smartio-dma-path.md](docs/smartio-dma-path.md) — kernel SmartIO driver
  path, DART setup calls, static DeviceTree link, and why the SmartIO firmware
  image is not the kernel driver.
- [docs/fill.md](docs/fill.md) — every `FILL:` value, exact derivation
  procedure, known static bounds, and fail-closed handling.
- [docs/validation.md](docs/validation.md) — generators, verifiers, tests,
  determinism checks, and non-claims.
- [host/README.md](host/README.md) — host model API, hook phases, build/test.
- [device/README.md](device/README.md) — device skeleton layout, probe plan,
  controlled exploit-driver API and trigger contract, adapter contract, FILL
  table, and profile evidence.

## Safety and scope summary

- No live device has been contacted or modified.
- No exploit, bypass, or runtime race claim is made.
- The controlled exploit driver has not run on a device: it performs no direct
  writes or `kcall` and requires an explicit validated trigger boundary that
  does not exist in this repository. Fake-trigger counter anomalies are
  orchestration test results only.
- Static link-time VAs appear throughout the evidence; they are not runtime
  addresses and require an unknown SPTM slide.
- The zero bytes in the SPTM files at the GAPF global gate/map slot and at
  violation descriptor flag positions are file contents, not runtime values.
- The 27.2.1 GMMU/TLBI verification strings are present in code/string data,
  while the DeviceTree keys that gate related verification are absent; do not
  infer a measured runtime enable/disable value.
- Violation class `6` / index `40` is backed by static resolver and string-table
  mapping. Descriptor flag bytes are zero in both file images, so runtime
  descriptor initialization and dispatch are unresolved.
- Queue/controller, state lifecycle, map-init, bootstrap-instance, big
  bootstrap init, and class-init findings are static disassembly facts; they
  are not modeled by the host C11 tests and do not establish live reachability
  or a working bypass. The theoretical bypass remains falsifiable and untested
  on hardware; see [docs/theoretical-bypass.md](docs/theoretical-bypass.md).
