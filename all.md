> [!WARNING]
> **THIS PROJECT DOES NOT WORK.** There is no working exploit, kernel read/write (KRW), KASLR leak, SPTM bypass, jailbreak, or usable payload in this repository. Everything here is unfinished security research, diagnostic code, and static/live evidence. Crashes and panics are not exploitation. Check `STATUS.md` for details.

# Human written lol xd hahahahahaha
CONSTANTLY USE SUBAENTS
hurry the fuck up i want fast progression you clanker. since the first panic finding you seem like you have made no progress since then (no front and no hate tho)
i want krw by the end of th 20.12. you have to reach that deadline

# AppleAVE2 (CVE-2026-112705) → KRW research log

This file is the durable, continuously updated record required for this project.
It records confirmed observations, disassembly references, experiments, failed
attempts, hypotheses, and the current path toward kernel read/write (KRW).

## 0. Session initialization — 2026-12-19

`all.md` was absent when this session started. This entry initializes it from
the committed project notes (`notes/iosurface_112477_patchdiff.md` §§25–27) and
the current repo state. Going forward every meaningful discovery or failed
experiment is appended here in the same session it occurs.

- Target: iPhone 15 Pro Max (`iPhone16,2`), iOS 27.0.1 (24A446).
- Bug family: AppleAVE2 temporal-layer OOB (CVE-2026-112705), plus the related
  pre-fix AppleAVE2 count/validation bugs fixed in 27.2 (112466/112468/112469/
  112470/112689, advisory 149230).
- Original CVE-2026-112705 discovery credit: **Calif / Chollima**. This project
  only claims independent analysis/reproduction and does not alter published
  v0.2.2 assets.
- Work repo: `~/27.0.1-jb`. Uncommitted at session start:
  `exploit/0x1break/main.m`, `exploit/0x1break/Resources/Info.plist`,
  `tools/0x1break-ctl.py`, untracked `build/0x1Break-0.3.ipa`, `sptm/`.
  `sptm/` and `login.txt` are never committed.
- Latest commit at start: `118fb86 Document 27.0.1 ConfigDLB/TuneParam skip path
  and panic 4 receipt`.

### 0.1 Established local results (from `notes/iosurface_112477_patchdiff.md`)

- `AVE_PSGen::Init` at 27.0.1 `0xfffffff0086877f4` writes `N` dwords of `w24`
  starting at `client+18040` (`client+0x4678`); `N = [client+14176] + 1 =
  pSettings+6272 + 1`, where `pSettings+6272` is VPS+8
  (`vps_max_sub_layers_minus1`). `NumberOfTemporalLayers = N` via VideoToolbox
  reaches this field on device.
- A second unrolled loop writes `count+1` dwords of `w24` at SPS entry 0
  (`client+0x6228`, count at `+8`, data at `+0x1fc`) and optionally entry 1
  (`client+0x7e9c`) when `N` is odd.
- `w24 = min(CalcRefNum, max(CalcMaxDpbSize,1)-1)`; observed 0 for
  `HEVC_MainStill_4_0` and 1 for `HEVC_Main_5_1`. Negative value is possible
  only through the unvalidated DPB/usage path using `pInfo+1336`; not yet
  achieved via VideoToolbox.
- Loop-1 boundaries in the 0x20000 kalloc bucket: `N=16463` reaches the first
  surface-pool slot at `client+0x147b0`; with `w24=1` teardown dereferences
  `0x1` and panics. `N=20066` is the last mapped dword; `N=20067` faults at
  `client+0x18000`.
- `AVE_Client_Verify` copies `pSettings+0..5555` into `client+6976..9431` and
  `pSettings+6264..75983` into `client+14168..83887`; the pInfo/pSettings
  region offsets are recorded in §26.3 of the notes.
- `AVE_Client_CheckInfo`/`CheckCommonInfo` do not bound many fields; 27.2 adds
  `AVE_Client_CheckMCTFInfo`, `CheckLRMEInfo`, `AVE_HEVC_CheckVPSExtBounds`, and
  many bounds listed in notes §26.6.
- Live type sweep (v0.3 lab app): `IOServiceOpen(AppleAVE2Driver, type)` fails
  with `0xe00002e2` for low nibble 1..5 (`1..5`, `0x11..0x15`, `0x10000001`,
  `0x80000001`) at the MACF `mpo_iokit_check_open_service` gate;
  types `0,0x10,0x800,0xffffffff` pass the gate and fail later in
  `AppleAVE2UserClient::Create`/entitlement (`0xe00002bd`). Type `0x801` fails
  entitlement without `aocp-client`.
- Confirmed `is_io_service_open_extended` calls
  `mac_iokit_check_open_service(kauth_cred_get(), service, connect_type)`
  before `newUserClient`; sandbox callback is at
  `0xfffffff00a53e56c`, op 69 (`sb_evaluate_internal`).
- `AVE_PSGen::Init` consumer path: `AVE_MD_SVE::InitComponents`
  (`0xfffffff0086e314c`) calls it; bridge from `AVE_Pipeline::InitComponents`
  is still unterminated.
- No arbitrary kernel read/write, controlled pointer/value write, KASLR/CASLR
  leak, or SPTM bypass exists yet.

### 0.2 External research reviewed (unverified until matched locally)

- `Ping-2o/duper-cves` 27.0 vs 27.2 AVE findings (`/tmp/opencode/duper_ave_findings.md`):
  maps the AVE fix wave and reports pre-fix primitives: 112470 VPS-ext
  layer-set fill, 112469 temporal-layer index writes, 112466 VPS serialization
  OOB read, 112689 MCTF/LRME config fields. All claims require local 27.0.1
  verification.
- Public `AVE27`/`cinder27` claim 112705 alone is DoS-only (fixed offset/value).
  Treated as a hypothesis, not a conclusion; the loop-2/SPS-entry corruption
  path is still open locally.
- `AzozzALFiras/iOS-Research` claims a separate CoreMedia sandbox escape and
  argues VT clamps block AVE; the clamp statement is contradicted by our live
  panics, so the rest is unverified.

### 0.4 Post-compaction recovery pass — 2026-12-19

Completed the mandatory recovery pass: reopened and read the complete
`all.md`, re-read the latest handoff (README tail) and
`notes/iosurface_112477_patchdiff.md` §§25–27, and compared them with the
pre-compaction conversation state. The following details were missing from
the initial `all.md` and are restored here:

- Current objective/request: turn CVE-2026-112705 and the related pre-fix
  AppleAVE2 bugs into controlled kernel read/write on the physical iPhone 15
  Pro Max running iOS 27.0.1 (24A446). The user specifically asked to put more
  effort into finding a KRW primitive and raised whether a sandbox escape could
  enable the right value/write path.
- Device state at recovery: phone is back at `<DEVICE_IP>:23230`; the signed
  `0x1Break` v0.3 app is installed (bundle ID `com.nottelling.israce`, installed
  suffix `.<TEAM_ID>`) and open; the control server is responsive.
- v0.3 build facts: `exploit/0x1break/Resources/Info.plist` version `0.3`,
  build `6`; `build/0x1Break-0.3.ipa` is 132,278 bytes, SHA-256
  `cb191e87aa0c716558ce5b55d2c3eadb64d668097721b598f65721b4bc5612bf`.
  v0.3 adds the lab harness (named buffers/IO handles/VT sessions; control
  commands `PROBE`, `SERVICES`, `BUF`, `SCRIPT`, `RUN script|lab`; second UI
  button), while keeping legacy `RUN ave`/`runAveTrigger`/`ISRACE_*`
  compatibility. Published v0.2.2 IPA/source remains untouched.
- Live v3 smoke test: all 19 scripted lines completed (buffer ops returned
  `0102aabb05060708ccccccccaaaaaaaa`, `vt.create vt0 1280 720 hevc`,
  ProfileLevel/EncoderUsage/RealTime setters, encode[0..3]/complete/invalidate/
  release succeeded; `RCMode` on 1280x720 returned `status=-12900`).
- Live V3 type sweep (36 lines): exact results were type `0,0x10,0x800,0x801,
  0xffffffff -> 0xe00002bd`; types `1..5,0x11..0x15,0x10000001,0x80000001 ->
  0xe00002e2`. `AVE_Entitlement_Check` checks the `aocp-client` entitlement
  only when bit 11 (`0x800`) is set; type `0x801` therefore passes the MACF gate
  and fails entitlement lookup with `0xe00002bd`.
- `AppleAVE2UserClient::Create` validates `(type & 0xf) - 1 < 5`; high bits
  masked into `w27`; type 0/0x10/0x800 pass the MACF gate but fail Create with
  `0xe00002bd`. The MACF gate error is `kIOReturnNotPermitted = 0xe00002e2`.
- MACF/sandbox callback facts: `mpo_iokit_check_open_service_t(cred, service,
  user_client_type)` in `mac_policy.h`; XNU `IOUserClient.cpp:4404` matches.
  `is_io_service_open_extended` calls `mac_iokit_check_open_service` at
  `0xfffffff00af6a3f4` before properties/newUserClient. The sandbox callback is
  at `0xfffffff00a53e56c` (op 69; args cred at `sp+88`, service at `sp+304`,
  connect_type at `sp+328`); sibling hook at `0xfffffff00a53e6d8` uses ops
  33/89. Sandbox policy conf is `0xfffffff008287d48`, ops table
  `0xfffffff0082872d0`, slot `+0x648` = `mpo_iokit_check_open_service`.
  AMFI init ops table `0xfffffff007fdb2b0` has runtime-filled slots at offsets
  1256,2456,1512,288,2592,..., but not `+0x648`; no complete policy enumeration
  yet.
- Live control receipts: `PROBE AppleAVE2` found=0; `SERVICES AVE` returned
  `dart-ave(AppleARMIODevice)`, `ave(AppleARMIODevice)`,
  `mapper-ave(IODARTMapperNub)`, `AppleAVE2Driver(AppleAVE2Driver)`. VT
  `NumberOfTemporalLayers=N` stores/fires while readback reports `1`; `vt0`
  encode reaches AppleAVE2.
- Corrected selector numbering (all analysis): 1=IO_Open, 2=IO_Close,
  3=IO_Config, 4=IO_Prepare, 5=IO_Start, 6=Start, 7=IO_Process, 8=Process,
  9=IO_Flush, 10=IO_Reset.
- Outstanding source bug: `runAveTrigger` has an apparent double
  `CFRelease(pixel)` near its end; fix before relying on repeated runs.

#### Recovery-stage hypotheses added (not yet verified)

- **Loop-1 overlaps the HEVC VPS structure from VPS+3872 onward.** Since
  `client+14168` is the start of the copied VPS region and loop 1 starts at
  `client+18040`, loop-1 index 0 equals `VPS+0xF20` (3872). If `N >= 306` and
  `w24` is odd (e.g. 1 under `HEVC_Main_5_1`), index 305 writes `w24` to
  `VPS+5092`, whose bit 0 is the `vps_extension_flag`; this may enable the
  previously unmodelled `HEVC_VPS::vps_extension()` consumer path while also
  filling `VPS+3956` (`vps_max_layer_id`), `VPS+3960`
  (`vps_num_layer_sets_minus1`), row bits, and ordering fields with the same
  small value. Must verify against local 27.0.1 disassembly and test whether
  this reaches the public CVE-2026-112470 write site or another useful
  consumer.
- The local 27.2.1 IPSW is complete at `~/Downloads/
  iPhone16,2_27.2.1_24B156_Restore.ipsw`; the 27.0.1 IPSW URL is known
  (`https://updates.cdn-apple.com/2026FallFCS/531d0d56-6e43-4fb9-b4ee-abb5aab5c04f/iPhone16,2_27.0.1_24A446_Restore.ipsw`).
  `ipsw extract --files --ranged --pattern <regex> <URL>` supports extracting
  files from remote APFS DMGs using byte ranges, which may allow retrieving
  the exact 27.0.1 `ave.videoencoder`/VideoToolbox binaries without another
  full IPSW download.

### 0.6 Post-compaction integrity report — 2026-12-19

1. **Sources checked:** complete local `all.md`; repository
   `notes/iosurface_112477_patchdiff.md` §§25–27 and README handoff/build
   tables; local files under `/tmp/opencode`; remote
   `Ping-2o/duper-cves` `10_video_codec_kexts/FINDINGS.md`.
2. **Information restored and provenance:**
   - `REPOSITORY`: v0.2.2 build/hash rules, AVE offsets/fills, selection
     numbering, panic receipts, 27.2 check list, regression constraints.
   - `CONVERSATION`: v0.3 build facts, live smoke/type-sweep counters and
     results, exact MACF/entitlement findings, phone reachability state, and
     the user's current KRW/sandbox-escape request. The original raw control
     transcripts were not stored in the repository; those exact live results
     remain conversation-provenance until re-verified.
   - `DEVICE` (through repository panic receipts/notes): panic 1–4 and the
     safe/unsafe N thresholds documented in notes §§25–27.
   - `EXTERNAL` (unverified locally): `duper-cves` CVE-to-site mapping and
     claimed primitives for 112466/112468/112469/112470/112689; public AVE27/
     cinder27 "DoS only" assessment; AzozzALFiras sandbox-escape claims.
   - `INFERENCE` (unverified): the loop-1/VPS+3872 overlap and
     `vps_extension` gating hypothesis in §0.4.
3. **Unrecoverable information:** raw live smoke/type-sweep console output and
   exact timestamps were not retained as files in this repo before compaction;
   they are restored only from conversation provenance. No known repository
   source or receipt is missing.
4. **Corrections/limitations:** the claim that the 27.2.1 system cryptex
   listing was suitable for locating `ave.videoencoder` was not confirmed;
   `7z` listed only a partial set of files, and a ranged `sys` extraction with
   pattern `.*ave\.videoencoder.*` found no file. A ranged `fs` pattern
   `.*VideoToolbox.*` did extract `VideoToolbox.framework` files before the
   timeout, so the plugin/plumbing location is still under investigation. No
   previous technical conclusion has been overturned.

### 0.7 Current top hypotheses / next steps

1. Verify locally on 27.0.1 whether VideoToolbox properties can control the
   related pre-fix AVE fields (especially DPBRequirements walk, MCTF/LRME
   fields, and VPS extension counts), and what exact `AVE_Prop_HEVC_*` setters
   feed into the copied blob.
2. Decode post-`PSGen::Init` consumers of corrupted fields (SPS entry count,
   VPS layer counts, 8,576-byte blobs, surface-pool slots) for a controlled
   read/write or leak primitive.
3. Resolve the MACF/sandbox predicate for `connect_type` 1..5 and evaluate
   whether another process or a sandbox escape can open a raw AVE user client.
4. Extract/inspect 27.0.1 userspace `ave.videoencoder` and VideoToolbox
   property plumbing if obtainable; 27.2.1 system cryptex is already local at
   `~/.cache/ipsw2721/dec/141-08696-235.dmg`.

## 28. Post-compaction recovery and SPTM T8110 DART GAPF workstream — 2026-12-19T10:33Z

### 28.1 Mandatory recovery/verification pass

Completed the post-compaction recovery pass required by the `all.md` policy:

- Reopened and read the complete `all.md` (173 lines / 10,495 bytes before this
  append).
- Re-read the latest project handoff in `README.md` ("Current blockers and next
  steps", repository layout, build hashes) and the latest lab notes in
  `notes/iosurface_112477_patchdiff.md` §§25–27.7.
- Read the SPTM handoff summary `sptm/.work/pending_analysis_summary.txt` and
  compared it with the compacted conversation record.
- Found that `all.md` contained the AppleAVE2/IOSurface research arc but **no
  SPTM workstream details** beyond noting that SPTM research was tracked
  separately in untracked `sptm/`. This section restores the missing SPTM
  discoveries, decisions, tests, failures, corrections, blockers, and next
  steps. Previous sections are preserved unchanged.

### 28.2 SPTM scope and hard boundaries

- Target: physical iPhone 15 Pro Max (`iPhone16,2`, `D84AP`, A17 Pro),
  iOS 27.0.1 build `24A446`, SPTM `820.0.22`. Comparison: D84AP iOS 27.2.1
  build `24B119` (research inputs include 27.2.1 `24B119`; a local IPSW named
  `24B156` is noted separately in §0.4 and was not used for SPTM validation).
- A18 Pro / `iPhone17,2` is secondary-only; no such binaries are available
  locally and no extrapolation is claimed.
- Entire SPTM workstream lives under `sptm/` (untracked) and remains
  uncommitted. No parent 0x1Break source was modified; pre-existing parent
  dirty/untracked files remain `exploit/0x1break/Resources/Info.plist`,
  `exploit/0x1break/main.m`, `tools/0x1break-ctl.py`, and
  `build/0x1Break-0.3.ipa`.
- No live kernel read/write/call primitive, no live SPTM KASLR slide, no
  runtime state/heap pointer, and no device-side run exists. A future
  integration may assume only an abstract `kread64`/`kwrite64`/`kcall`
  boundary after independent validation; the repository's 0x1Break adapter is
  a fail-closed `SPTM_NOT_IMPLEMENTED` placeholder.

### 28.3 SPTM static findings and research outputs (already validated before this session)

- Primary statically supported lead: T8110 DART unganged-GAPF race in
  27.0.1. The per-state lock `state+0xbf7` does not protect shared
  `dart_gapf_ungang_map` entries reached through global slot
  `0xfffffff027101380`. In 27.0.1, enable stores `old+1` before the max check
  and disable wraps `0 -> 0xffff` without a zero check. Exploitability,
  external triggerability, and protection impact remain unproven.
- 27.2.1 adds a per-entry lock at `entry+0x10` (entry stride `0x18` vs
  `0x10`), checks `old >= limit` before storing, checks/fatals on zero active
  count, and has class `6` / index `40` mapped in static resolver/string-table
  evidence to `VIOLATION_T8110_DART_UNGANG_GAPF_RACE`. Descriptor flag bytes
  are zero in both file images, so runtime dispatch is unresolved.
- Static map/state layout: state gate `+0xc10` bit0, lifecycle `+0xbf8`,
  map index `+0xc16`, entry max u16 `+0xc`, active u16 `+0xe`, entry key u64
  `+0x0`, match u32 (`w11`) `+0x8`; global static offsets from image base
  `0xfffffff027004000`: map slot `+0xfd380`, gate byte `+0xfd369`,
  completion byte `+0xfd379`, CAS lock byte `+0xfd378`. All runtime values
  remain `FILL:`.
- Authentication gates/preconditions observed statically: enable/disable
  require global gate bit0 and state gate bit0; completion byte `1` selects an
  alternate path and is rejected for the normal GAPF map path; lifecycle
  `0/1/2/3` transitions are recorded (`3` normal, `2` alternate/fast-path),
  and both lock sequences use `casab`/`caslb` with token
  `(1 | (byte << 1))` from `S3_6_C15_C11_1+0x14b8`.
- Static map-init/bootstrap/violation findings: `SecureDT` pointer slot
  `0xfffffff027090600`; supplied D84AP DeviceTrees lack GAPF/clock-protection
  properties but runtime presence/value is unresolved; map-init writes
  globals at `0xfffffff027101368..0x101380`; bootstrap-instance
  `0xfffffff0270cd018` has one normal return; big bootstrap
  `0xfffffff0270d9968..0xfffffff0270dcca0`; class-init callback
  `0xfffffff0270e236c`; resolver `0xfffffff0270f46b0`. Known 27.0.1 noreturn
  targets include `0xfffffff0270f448c`, `f46b0`, `f47b4`, `f47d4`, `f47e4`,
  `f47f4`; fatal paths are negative results for TBP-1.
- SmartIO boundary: `SmartIOFirmware_ASCv6.bin` is RTKit firmware, not the
  kernel driver; D84AP static topology links `sio`/`admac-sio` to
  `dart,t8110` mapper phandles and kernel SmartIO methods contain direct calls
  to T8110 setup helpers, but runtime driver binding/DMA reachability is
  unresolved.
- Deterministic evidence bundle: 10 verified inputs, 9 generated files plus
  manifest, **14,995 independent verifier checks** passing. Host GAPF model:
  **346 checks normal + 346 checks sanitizer** passing. Host model is a
  deterministic cooperative simulation, not hardware concurrency.

Detailed static evidence, anchors, extracts, FILL derivations, and limits are
in `sptm/docs/static-analysis.md`, `sptm/docs/exploit-model.md`,
`sptm/docs/theoretical-bypass.md`, `sptm/docs/fill.md`, and
`sptm/.work/pending_analysis_summary.txt`.

### 28.4 Implemented device-side controlled exploit driver (host-tested only)

The latest user request was to write real exploit-layer code that a future
validated 0x1Break `kread64`/`kwrite64`/`kcall` primitive can drive. Completed
inside `sptm/device/`:

- `include/sptm_exploit.h` + `src/sptm_exploit.c`: 27.0.1-only controlled
  baseline/race orchestrator. It rejects copied/27.2.1 profiles before reads,
  validates `SPTM_FILL_MASK_EXPLOIT` and callback contracts, and performs only
  abstract `kread64`-backed reads; it never calls `kwrite64`, `kcall`, or
  non-atomic `sptm_write8/16/32`/`sptm_kwrite_bytes`.
- Six new FILL IDs in `include/sptm_fill.h` / `src/sptm_fill.c` and
  `SPTM_FILL_MASK_EXPLOIT`: `PEER_STATE_VA`, `PEER_MAP_INDEX`,
  `GLOBAL_GATE_BYTE`, `GLOBAL_COMPLETION_BYTE`, `TARGET_STATE_GATE`,
  `PEER_STATE_GATE`. They are strict expected-value bindings cross-checked
  against live reads; missing/invalid/synthetic fields fail closed before any
  backend read. Descriptor string corrected to state the `S3_6_C15_C11_1+0x14b8`
  byte is used in the lock-value derivation (not only 27.2.1).
- Snapshot capture performs exactly 15 reads: map global pointer; target/peer
  `state+0xc16` index bytes; target/peer lifecycle/lock/gate bytes (6); global
  gate/completion (2); shared entry key/match/max/active (4). It derives and
  cross-checks both entry VAs (must be identical), requires `max != 0`,
  `index < max`, `active <= max`, and exact FILL bindings.
- Preflight additionally requires distinct target/peer state VAs, global gate
  bit0 set, completion `!= 1`, both state gates bit0 set, both lifecycle bytes
  `3`, and both lock bytes `0`, returning `SPTM_UNSUPPORTED` for readable
  falsifier configurations.
- Explicit trigger boundary (`sptm_exploit_trigger_ops`, contract version 1):
  `validate` must report nonempty mechanism name, `supports_single`,
  `max_calls >= 1`, and for races `supports_concurrent_pair`,
  `supports_distinct_cpus`, `max_calls >= 2`; `invoke` must execute real state
  operations through an independently validated mechanism and report
  started/completed masks, CPU IDs, overlap, and fatal/noreturn status. Driver
  never assumes raw kernel `kcall` can invoke internal SPTM VAs.
- `sptm_exploit_run` performs bounded attempts `1..8` with action headroom
  (`enable`: `active + 2 <= max`; `disable`: `active >= 2`), baseline
  sequential target+peer calls or a concurrent two-call pair, post-snapshot
  invariant checks, and delta classification (`+2` enable / `-2` disable).
  Outcomes: `BASELINE_MATCHED/MISMATCH`, `RACE_ANOMALY`, `RACE_NO_ANOMALY`,
  `RACE_NO_OVERLAP`, `FATAL_OBSERVED`, `TRIGGER_INCOMPLETE`, `ABORTED`.
  Fatal trigger reports return `SPTM_FAULT` with no post-fatal snapshot read;
  incomplete non-fatal masks return `SPTM_FAULT` with
  `TRIGGER_INCOMPLETE`.
- Added 5 exploit test sections (fixture/fake trigger only) and cleanups:
  removed unused helper/variable; fixed a 3-check test failure
  (`test_sptm_device.c:3168,3171,3172`) caused by a newly inserted baseline
  incomplete-mask case leaving `config.experiment == BASELINE` before the
  same-CPU-overlap test, so the fake trigger reported non-concurrent overlap
  and the driver accepted it; fixture config is now explicitly reset to
  `CONCURRENT_RACE` for that test. Added cases for incomplete/out-of-range
  masks, single-call overlap claim, repeated disable-attempt precondition
  refusal, and NULL-argument ordering.
- Current device test result after cleanup:
  `make -C sptm/device clean test` -> **2,781 checks passed** (strict C11
  `-Wall -Wextra -Werror -pedantic -O2`). Section counts: profiles 60, adapter
  27, fill_gating 311, address 58, probe_2701 185, probe_2721 40, wide_rmw 85,
  read_helpers/fake_kcall 57, exploit_fill_validation 523, exploit_preflight
  556, exploit_trigger_contract 245, exploit_baseline_and_race 348,
  exploit_trigger_errors_and_drift 286. This supersedes stale doc mentions of
  2,715 checks and 238/247 counts; the original 751 probe/FILL assertions
  remain preserved and the FILL loop expanded for the new fields.

### 28.5 Documentation reconciliation and current verification state

Updated to reflect the exploit layer and correct counts while preserving all
non-claims and FILL derivations:

- `sptm/device/README.md`: exploit API/trigger boundary/integration outline,
  2,781 checks, corrected section counts, lock-value description.
- `sptm/docs/fill.md`: six exploit FILL rows, `SPTM_FILL_MASK_EXPLOIT`,
  validation order, future workflow, 12-field device implementation note.
- `sptm/docs/theoretical-bypass.md`: controlled exploit orchestrator paragraph,
  2,781 device checks, trigger-boundary caveat in live protocol.
- `sptm/docs/validation.md`: 2,781 device check table and exploit-test limits.
- `sptm/README.md` and `sptm/docs/README.md`: driver status, device directory
  scope, trigger-boundary non-claims.
- `sptm/device/include/sptm_exploit.h`: clarified post-validation result
  zeroing/diagnostic behavior.

Still pending at this point in the session: update
`sptm/.work/pending_analysis_summary.txt` counts/exploit status; run the full
root `make validate` (evidence regenerate/verify + host normal/sanitizer +
device); run determinism/path-token/Markdown-link audits; verify parent tree
changes untouched; append final verification results to `all.md`.

### 28.6 Current blockers, non-claims, and next tasks

- No live primitive or SPTM KASLR slide exists; no device validation has been
  done. The exploit driver is real orchestration code only until a future
  validated 0x1Break KRW adapter and independently validated SPTM trigger
  boundary exist.
- Whether the GAPF race is externally triggerable on A17 Pro, which mechanism
  can invoke SPTM enable/disable through the available primitive, and whether
  counter corruption changes a real T8110 DART protection outcome (TBP-1
  C2–C5) remain unproven. A fake-trigger `RACE_ANOMALY` is not a jailbreak or
  protection-bypass claim.
- Runtime unknowns remain `FILL:` for state/gate/lifecycle/lock fields, global
  gate/completion/map/counters, shared map entry contents, SecureDT properties,
  bootstrap-stage word, descriptor runtime state, CPU-private tokens, runtime
  scheduling/triggerability, and protection effect. File zeros are not runtime
  values.
- Primary project objective (validated KRW) remains unmet. SPTM work provides
  a host-tested integration target for a future primitive; it does not
  substitute for validating KRW or finding a userspace/kernel reachability
  path for the trigger.
- Next tasks: finish pending summary/doc reconciliation; run root
  `make validate` and audits; preserve parent-tree untouched check; then
  pursue a validated live KRW/trigger path without assuming raw kernel `kcall`
  can execute SPTM internal VAs.

### 28.7 Final validation/audit receipts and provenance integrity report — 2026-12-19T10:34Z

#### Validation and audit receipts (host-side only)

- Full `make validate` from `sptm/` passed: evidence generator wrote 9
  generated files plus manifest; independent verifier **14,995 checks passed**;
  host model **346 normal + 346 ASan/UBSan checks passed**; device skeleton
  **2,781 checks passed** (13 sections: 8 original + 5 exploit).
- Determinism rerun while hashing `evidence/*.json`,
  `.work/smartio_trace.json`, and `.work/smartio_trace.md`: all 11 generated
  files were byte-identical across two consecutive generator runs.
- Path-token scan of generated evidence and SmartIO trace found none of
  `/home/`, `/tmp/`, `nottelling`, `/Users/`, `/private/`, `/var/`, `/opt/`.
- Markdown link audit: 50 relative links across 12 Markdown files (`sptm/`
  docs plus `all.md`) all resolve to existing local targets.
- Source audit: no `TODO`/`FIXME`/`XXX`/`stub` markers in
  `sptm/device/include`, `sptm/device/src`, `sptm/device/tests`, `sptm/docs`,
  `sptm/README.md`, or `sptm/device/README.md`. `sptm_exploit.c` contains no
  direct `sptm_write8/16/32`, `sptm_kwrite*`, `kwrite64`, or `kcall` usage.
- Parent tree status: `git status --short` shows only the known pre-existing
  parent modifications (`exploit/0x1break/Resources/Info.plist`,
  `exploit/0x1break/main.m`, `tools/0x1break-ctl.py`), pre-existing untracked
  `build/0x1Break-0.3.ipa`, mandated `all.md`, and untracked `sptm/`.
  `git diff --name-only` lists only those three pre-existing tracked files. No
  parent 0x1Break code was edited by this session; `all.md` was updated only
  because the user made its maintenance mandatory.
- `sptm/.work/pending_analysis_summary.txt` was updated to record the
  host-tested exploit driver, 2,781 device checks / 13 sections, and the
  superseded 2,715/238/247 counts.

#### Provenance and compaction integrity report

1. **Sources checked:** complete `all.md` (read before this append); project
   handoff in `README.md` ("Current blockers and next steps", recent sections,
   repository layout); latest lab notes in
   `notes/iosurface_112477_patchdiff.md` (headings and §§25–27.7); complete
   `sptm/.work/pending_analysis_summary.txt`; current `sptm/` source, docs,
   tests, generated evidence/verifier output, and `git status`/`git diff`.
2. **Information restored and origins:**
   - **[REPOSITORY]** SPTM static findings/addresses/offsets/gates/map-init/
     bootstrap/violation/SmartIO boundary facts were restored from
     `sptm/evidence/*.json` (`sptm_gapf.json`, `patchdiff_*`,
     `sptm_violation.json`, `devicetree.json`, `smartio_firmware.json`,
     `smartio_dma.json`), `sptm/.work` disassembly extracts,
     `sptm/docs/static-analysis.md`, `sptm/docs/fill.md`, and
     `sptm/docs/theoretical-bypass.md`. They were re-verified by rerunning
     `make validate`; they are static analysis, not DEVICE or VM results.
   - **[REPOSITORY]** Host model and device exploit-driver implementation,
     API, FILL fields, trigger contract, outcomes, test cases, and check
     counts were restored from `sptm/device/include/sptm_exploit.h`,
     `sptm/device/src/sptm_exploit.c`, `sptm/device/include/sptm_fill.h`,
     `sptm/device/src/sptm_fill.c`, `sptm/device/tests/test_sptm_device.c`,
     `sptm/device/README.md`, and this session's reproducible test output.
   - **[CONVERSATION]** The pre-compaction request to build real exploit-layer
     code ready for a future 0x1Break primitive, plus design constraints
     (explicit trigger boundary, no assumed raw `kcall` into SPTM VAs, no
     direct writes/non-atomic helpers, fail-closed FILL handling), was restored
     from the compacted context. Those requirements are now also encoded in
     repository code/docs; no live validation is implied by their origin.
   - **[INFERENCE]** TBP-1 causal-chain interpretations (shared-entry
     reachability, triggerability, protection impact) remain hypotheses and
     were not promoted. No new SPTM **[DEVICE]**, **[VM]**, **[EXTERNAL]**, or
     **[INFERENCE]** result was recorded as validated evidence.
   - Existing AVE/IOSurface sections in §§0–27 were left unchanged; their
     prior provenance (including DEVICE/VM/EXTERNAL records) was not altered.
3. **Unrecoverable or limited information:**
   - Full pre-compaction terminal transcript and exact timestamps for earlier
     SPTM analysis commands are not recoverable from the compacted summary.
     The resulting static facts were re-derived/verified from repository
     evidence and tests; transient command history remains unavailable.
   - Byte-level pre-session hashes for the parent repository's already-dirty
     tracked files were not captured in this session; only their names/status
     were verified unchanged relative to `git status`/`git diff --name-only`.
   - Only the latest AVE lab-note sections were re-read for this recovery;
     earlier AVE sections were not re-audited and are preserved as-is.
4. **Previous conclusions/corrections:**
   - Stale SPTM documentation claiming 2,715 device checks, 238/247 trigger
     test counts, six exploit sections, only four implemented FILL fields, or
     751 device checks was superseded by the verified **2,781 checks / 13
     sections** and **12 device FILL fields (4 base, 2 lock-write-only, 6
     exploit-only)**.
   - `sptm_fill.c` / device README wording attributed the
     `S3_6_C15_C11_1+0x14b8` byte only to the 27.2.1 derivation; corrected to
     the lock-value derivation for both builds.
   - `sptm_exploit.h` previously said `*result` remains zero on failure;
     clarified that it stays zero only before trigger validation and preserves
     diagnostics/outcome on later failures.
   - `sptm/.work/pending_analysis_summary.txt` previously said device tests
     were 751 checks with no code changes; updated to the exploit-driver
     implementation and counts.
   - The three failed checks observed at `test_sptm_device.c:3168,3171,3172`
     were a test-order bug (baseline incomplete-mask case left config in
     BASELINE before the same-CPU-overlap case), not a driver bug; the fixture
     config is now reset to `CONCURRENT_RACE`, and all checks pass.
   - No TBP-1 status was upgraded: there is still no live KRW primitive, no
     validated trigger, no SPTM KASLR disclosure, no device run, and no
     demonstrated counter anomaly/protection bypass/jailbreak.
   - `all.md` was verified saved after this append; next research tasks remain
     the unresolved KRW/primitive validation and live trigger/reachability
     work, with the P1 KRW objective still the primary objective.

## 29. Post-compaction recovery report and global public-intelligence sweep — 2026-12-19T11:34Z

### 29.1 Mandatory post-compaction recovery/integrity report

1. **Sources checked before this append:**
   - complete `all.md` (504 lines, §§0–28.7) re-read post-compaction; no
     truncated/replaced/reorganized prior text; §§0–28 left unchanged by this
     append.
   - `~/27.0.1-jb/README.md` (scope, build, blockers);
     `notes/iosurface_112477_patchdiff.md`; complete
     `sptm/.work/pending_analysis_summary.txt`; `sptm/docs/static-analysis.md`,
     `validation.md`, `README.md` and `sptm/evidence`/validation receipts
     referenced in §28.7.
   - all 11 deliverables in `research/global-intelligence/`
     (`MASTER_INDEX.md` plus 10 topic files) and saved parsed advisories in
     `/tmp/opencode/global-intel/sources/` (`apple-27.json`, `apple-27.2.json`,
     `apple-27.2.1.json`, `apple-27.3.json`, `apple-26.7.2.json`), plus 70
     cloned repositories under `/tmp/opencode/global-intel/`.
   - `git status --short` / parent tree status (no parent tracked file changed
     by these sessions; only pre-existing modifications plus untracked
     `all.md`, `build/0x1Break-0.3.ipa`, `sptm/`, `work/`, `research/`).

2. **Information restored and its origin:**
   - `[DEVICE]` exact-target AVE receipts (`N=16463` panic with far `0x59`,
     `x19=0x1`; `N=20067` fault at `client+0x18000`; no KRW/KASLR/PAC/SPTM
     bypass) restored from §§0–28 of this archive.
   - `[REPOSITORY]` SPTM D84AP static facts (GAPF enable/disable ranges, map
     stride `0x10`→`0x18`, per-entry lock `entry+0x10`, violation class 6/index
     40 `VIOLATION_T8110_DART_UNGANG_GAPF_RACE`, SmartIO trace) and host/device
     validation counts (14,995 verifier checks; 346 normal + 346 sanitizer host
     checks; 2,781 device-skeleton checks / 13 sections) restored from
     `sptm/` and §28.
   - `[CONVERSATION]` pre-compaction instructions/context restored from the
     summary; no unavailable value was invented.
   - `[EXTERNAL]`/`[REPOSITORY]` sweep findings restored from the cloned repos
     and parsed advisories listed in
     `research/global-intelligence/SOURCE_REGISTER.md`.

3. **Unrecoverable or limited information:**
   - exact transient terminal history/timestamps from pre-compaction turns are
     not stored; only their persisted file outputs/results remain.
   - primary X/Twitter posts remain login-walled; onejailbreak.com
     Cloudflare-blocked; calif.io is JS-shell only; Telegram/Discord, paid
     talks and private repos were not accessed. All such facts are recorded as
     secondary/press-reported.
   - no third-party IPA was installed/tested and no exploit code was executed
     during this sweep.

4. **Corrections / contradictions recorded (prior §§ untouched):**
   - **SPTM build-label precision:** `sptm/inputs/d84ap/v2721/` is historically
     labelled `v2721`/`24B119`, but the SPTM binary
     `sptm.t8122.release.bin` is SHA-verified as the **iOS 27.2.1 `24B156`**
     image (`SPTM-820.40.24|2026-10-03:14:50:35`, UUID
     `1A61BD1C-B182-305B-AF5B-7BF1DF6A584C`), while the kernelcache context
     used `27.2_24B119` (UUID `527E5CB5-555D-8E6C-5355-296208968DE6`). Phase-0
     27.0.1 is `SPTM-820.0.22` (UUID `ECD42FC1-...`). The 27.2.1 binary, not
     the 27.2 kernelcache, carries the claimed SPTM delta. No prior text
     edited; this note supersedes the imprecise folder label.
   - **27.2.1 advisory scope:** advisory 149715 has 9 entries/9 CVEs (AirPlay,
     App Intents, Bluetooth, **brotli CVE-2026-111497**, CoreUtils ×2,
     Messages ×2, rapportd), not “brotli only”. Kernelcache comparison
     `27.2 24B119` vs `27.2.1 24B156` (local JSON; corroborated by
     flyingsquirrel0419): both **73,351,168 bytes**, **1,920 differing
     bytes**, 264 kexts, 3,108 file-backed sections, 1 changed section
     (`AppleFSCompression` cstring), zero code changes. Therefore 27.2.1 has
     no kernel code change vs 27.2; SPTM did change.
   - **27.2 advisory count discrepancy:** our saved parse finds **174 entries /
     206 unique CVEs**; PalanBanana’s tracker reported 162 and press 163.
     Recorded as unresolved methodology/page-timing discrepancy; do not cite a
     single official count.
   - **Kimi-2011 attribution:** wiyw’s docs report upstream retraction of the
     112477 kernel-panic attribution (bundle-ID sharing by another harness;
     no single-process stale-node proof); Kimi repo’s latest commit
     (`601f146`, 2026-11-06) attributes the UAF to CVE-2026-112477. Recorded
     as a contradiction, confidence lowered.
   - **Device-identity contradictions:** AzozzALFiras root README says
     `iPhone17,2` A18 Pro-class while subdocs say A17 Pro/D94AP; AstraSaw’s
     wrapper claims iPhone15 Pro Max/A17 Pro but its actual `log.log` says
     `iPhone17,2`/`D94AP` and `trigger=true, reclaim=false, kread=0,
     kwrite=0`. Neither is exact-target evidence.
   - **AVE NTL acceptance discrepancy preserved (not flattened):** iPhone16,2
     target accepts large NTL (16463 panic; 20067 fault); SKVLENT on iPhone18,1
     reports last accepted 20066 (20067 writes one dword at
     `object+0x18000`); MchinaMd57764/Frollir on iPhone18,1: 16462 survives,
     16463 panics, 16464 gives `0x100000059`; remontsuri on iPhone14/A15 sees
     out-of-range NTL panic (`x0=0x59`) while layer-ID arrays are rejected;
     wiyw on iPhone17,3 VM accepts only NTL 1 and 7 and refuses >7 with
     `-12900`. Real device/configuration/userland-path difference; cause
     unresolved.
   - **MASTER_INDEX amended** with a §9 addendum covering the expansion from
     25 to 70 repos and same-SoC `iPhone16,1` evidence; no third-party claim
     upgraded to CONFIRMED on exact `iPhone16,2`.

5. **Do prior conclusions remain valid?** **Yes.**
   - No public, independently reproducible controlled KRW/KASLR leak/SPTM/PAC
     bypass or jailbreak for iPhone16,2 / A17 Pro / iOS 27.0.1 was found.
   - Our own exact-target confirmed evidence remains AVE crash receipts only;
     SPTM D84AP analysis remains static/host-only (no live trigger/anomaly).
   - iOS 27.0.1 has no published CVE advisory; fixes in 27.2/27.2.1/27.3 are
     absent by version timing. No new device run or exploit occurred.

### 29.2 Sweep scope, queries and access limits

- **70 git repositories cloned and statically reviewed** (list with commits
  and URLs in `research/global-intelligence/SOURCE_REGISTER.md`); 25 earlier +
  45 additional. Advisory pages parsed: 27.0 (149034), 27.2 (149230), 27.2.1
  (149715), 27.3 (150141), 26.7.2 (149227); parsed JSON counts: 157/163,
  174/206, 9/9, 126/137, 127/155 entries/unique CVEs respectively.
- **GitHub API queries (unauthenticated):** `ios 27 jailbreak` 62,
  `27.0.1 jailbreak` 7, `iOS 27.0.1` 59, `hotd0g` 49, `CVE-2026-112705` 3,
  `CVE-2026-112477`, `iOS 27 security research`, `A17 Pro iOS 27`,
  `iOS 27.2 jailbreak`, `iOS 27 kernel exploit` (reviewed/truncated);
  **`Terminus Revealer kernel` 0, `Slopamine jailbreak` 0,
  `CVE-2026-145426` 0.**
- **Blocked/limited:** X/Twitter login wall; onejailbreak.com Cloudflare;
  calif.io JS shell/Substack; Telegram/Discord/Slack/private repos; paid
  talks; non-English forums; unauthenticated GitHub search is non-exhaustive;
  no dynamic verification. Details in `SEARCH_COVERAGE.md`.

### 29.3 New sweep findings (author-reported unless marked)

1. **Same-SoC-A17 evidence (iPhone16,1/T8122):**
   - **[REPOSITORY]** `flyingsquirrel0419/ios27-surface-audit` (27.2
     `24B119`, iPhone15 Pro): 115 IOKit dispatch tables / 1,506 handlers /
     66 kexts; no exploitable kernel info leak/LPE across sandbox-reachable
     surfaces; public 112477 selector-17 “dup” PoC **debunked on 27.2**
     (`0xE00002C9` = `kIOReturnStillOpen`, normal re-registration; 400 raced
     registrations no UAF); IOMobileFramebuffer local DoS from selector with
     size 0 (`MemDescRelay.cpp:202`, `IOMobileGraphicsFamily-DCP 343.0`)
     reproduced 3 reboots, unreported/unpatched at writing; A17 Pro has
     PAC/SPTM/TXM but **MIE/EMTE not available**. Useful negative for fixed
     27.2, not proof for 27.0.1.
   - **[REPOSITORY]** `Neural-type/kexproofv5` (latest v5.0.176,
     2026-12-10; iPhone16,1, **27.0.1 `24A446`**, XNU
     `13432.2.10~2/RELEASE_ARM64_T8122`): 176 telemetry reports from a
     sideloaded container app (`uid=501`): IOSurfaceRoot/IOMobileFramebuffer/
     AppleM2ScalerCSCDriver/AppleJPEGDriver open `0x0`; AppleAVE2Driver
     `0xe00002bd`; AGX/IOGPU reachable; IOMFB main display/Swap works;
     revisiond XPC observed; **Stage 3 KRW 0%**, no KASLR/read/write,
     sandbox_check unreliable flag noted. Best public surface map on A17
     Pro/27.0.1.
   - **[REPOSITORY]** `toamcuatien/ios27-a17pro-{israce,f1probe,f1oob-poc}`
     (2026-12-17): direct iPhone16,2/27.0.1 probe harnesses
     (ISRace/Tims-Cooked oracle; F1 IOSurface slice-wrap acceptance test;
     F1 GPU OOB PoC evidence on iPhone14,7/T8110 only). No result logs posted;
     static review only; do not run blind.
   - **[REPOSITORY]** `lixue1228321-cmyk/AstraSaw-iOS27` (uploaded
     2026-11-23; logs 2026-11-15→21): claimed Stages 0–5 but actual log
     device `iPhone17,2`/D94AP (A18 Pro-class), `trigger=true`,
     `reclaimed=false`, `kread=0`, `kwrite=0`, KASLR “DEAD”, kWRITE
     “PARTIAL” with no reclaim; sandbox escape via CVE-2026-112706 works in
     log. Not a target KRW/jailbreak.
   - **[REPOSITORY]** `AzozzALFiras/iOS-Research` latest `476c91a`
     (2026-12-08): remains single-author unverified; kread claim
     (`inner+0x098/+0x058`), four trigger variants, SmartIO/SilentIO claims;
     device mismatch and contradicted by flyingsquirrel/Rust505; LOW.

2. **AVE-family evidence (most relevant bug class):**
   - **[REPOSITORY]** `MchinaMd57764/AVETemporalPoC-CVE-2026-112705` (and
     identical fork `Frollir`, commit `ace18d2`, 2026-10-30): iPhone18,1/
     A19 Pro iOS 27.0.1 panics: NTL 16462 survives; 16463 panics (`PC` in
     AppleAVE2 `+0xDA78`, far `0x59`, `x19=0x1`); 16464 yields
     `0x100000059`/`0x100000001`; 27.2 returns `-12900`; crashing task
     `videocodecd`; explicitly **no read/write primitive**.
   - **[REPOSITORY]** `Lak453/CVE-2026-112705-poc` (2026-10-30): crash-only
     H.264 32768×16384 BGRA repro claimed on iPhone18,4 iOS 26.0
     (`2/2` `dart-ave` PTE-invalid write panic), guard 16384×16384; not
     target/27.0.1, no R/W.
   - **[REPOSITORY]** `zkennedy137/ave-ntl-oob` (2026-12-10): iPhone16e/A18,
     27.0.1; AVE NTL OOB loop sink near `+0x11c08c` and teardown
     `+0xDA78`; crash/harness only.
   - **[REPOSITORY]** `SKVLENT/iOS27-Research-Exploits`: iPhone18,1/A19 Pro
     27.0.1; NTL 20066 last accepted; 20067 writes one dword at
     `object+0x18000` (`AppleAVE2+0x11C08C`, `w24=1`), deterministic panic;
     27.2 plugin rejects outside 1..7; CoreGraphics shading crash (no code
     exec); 112706 read; 112515/112688/113910 probes; **no controlled
     KRW**.
   - **[REPOSITORY]** `Ping-2o/panicIDK` + `duper-cves` (AI-generated;
     IC 27.0 RC `24A435`; not clearly target): claims three linear fill loop
     bases `+0x4678/+0x6424/+0x8098`, `w24∈{1,9}`, count `prop−1`, claimed
     16463 clean / 16464 partial pool / 16465 full u64, “kernel-write
     primitive”; unverified, AI-generated; useful only as static hypothesis
     to check against our D84AP disassembly.
   - **[REPOSITORY]** `Mac-XK/iOS27-Kernel-Primitives`: `ave_oob`,
     `iosurface_race`, `spec_race`, `ane_oob` PoCs; README admits **none
     device-tested**; asks for A13+ testers.
   - **[REPOSITORY]** `lqvp/cider27_fixed` (Cinder27), `wiyw/jb-research`
     Cinder27 validation: 112705 DoS-only result, 112507 reachability
     retracted (0/12,288 armed on VM), 112688 ABI false positive corrected,
     112611/112621 in-process crashes only, AVE NTL >7 refused on iPhone17,3
     VM (`-12900`), 113910 no pointers, 112706 read-only.
   - **[REPOSITORY]** `7331/27-soon-tm`: iPhone19,2/27.0.1 CoreMedia HEVC
     parameter-set count 3→18,432 accepted and negative SPS dims (−82×−120);
     27.2 adds count validation; userland/parser gap, not kernel R/W.

3. **iOS 27.3 advisory new CVEs (released 2026-12-14; no public PoCs):**
   - **CVE-2026-145426** AVEVideoEncoder OOB write, impact “unexpected
     system termination or **write kernel memory**”; credit Anna Groza
     (@pwnlambda) of Calif.io, Franco Belman (Blackwing Intelligence) — the
     strongest new AVE lead, same subsystem as our confirmed crash family.
   - **CVE-2026-145396** Secure Exclaves (Stefan Esser, Calif): “attacker
     that has already achieved kernel code execution may be able to bypass
     kernel memory protections” (integer overflow) — post-KRW.
   - **CVE-2026-145402** Secure Exclaves post-kernel memory-protection
     bypass (Apple); **145421** Secure Exclaves privilege elevation.
   - **CVE-2026-113926** Kernel PAC bypass (“app with arbitrary kernel read
     and write capability”), Team PAC/BoB 15th et al. — post-KRW.
   - **CVE-2026-132409** Kernel root-privilege UAF (Paweł Płatek/Trail of
     Bits); **CVE-2026-132508** Logging race/kread (Stefan Esser); plus AVE
     132490, APFS 113928, ANE 113923/132465, Compression 132470, CoreIO
     132539, IOSurfaceAccelerator 132377/145423, CoreMedia 132418/145400/
     132531, WebKit/other entries (126 rows/137 CVEs parsed).
   - Sandbox-escape pair cited by `jaycetheog081-ux/ios27-sbx-chain`:
     CVE-2026-132466 (FaceTime OOB) / CVE-2026-132413 (TCC race). Repo is a
     theoretical chain spec (no trigger/PoC); its AMFI CVE-2026-132369
     mention is not in our 27.3 parse and needs verification.
   - None of 145426/145396/145402/145421/113926/132409/132508 has a public
     PoC as of 2026-12-19; GitHub `CVE-2026-145426` search = 0.

4. **Release/patch/SPTM cross-checks:**
   - **[REPOSITORY]** `reyyanbereka2010-dotcom/sptm-dart-diff` (2026-10-21):
     T8110 `t8110dart_verify_bypass` static diff 27.0.1 `820.0.22` → 27.2
     `820.40.23`; generic refcount vs `iommu_read_refcnt`, async GMMU TLBI,
     absent per-entry lock and Dekker gate in 27.0.1; structural match to our
     T8122 GAPF findings.
   - **[REPOSITORY]** `IvanIVGrozny/iOS27.0.1-SPTM-Research` (2026-10-21):
     T8150 27.0.1/27.2b1 `820.40.18` byte-identical → 27.2b3 `820.40.23`
     (+3,320 B `__text`) adds per-CPU gate/barriers/GMMU TLBI verification;
     no exploit.
   - **[REPOSITORY]** `lqvp/cider27_fixed` / `Arch087146/...` (T8160):
     27.0.1 `820.0.22` (1,261,600 B) → 27.2 `820.40.24` (1,327,136 B,
     +65,536), `__DATA_SPTM` kernel segment identical, TXM build-only,
     exclavecore +229,376 B; 27.2 adds IOMMU/DART refcount parity, GMMU TLBI
     verification, hibernation handoff bound; 27.3 beta SPTM `820.60.12`
     (per summary); MIE/EMTE A19/A20-only.
   - **[REPOSITORY]** `lostfnm/hotd0g` (published 2026-12-11, reported
     2026-07-24): userspace sandbox escape iOS 15.0–27.3 RC via `siriactionsd`
     bookmark auth + `PhotosFileProvider` path traversal; R/W
     `/private/var/mobile/{Containers,Media,Library}`, excludes Keychain,
     TCC, live Health; no kernel primitive; author says unfixed in 27.3.
     `worse_query` (forcequitOS) patched 27.3 beta 2 per press/repos;
     `bad_query` old partDomain path patched 27.2; custom apps Samae,
     Swiss Knife v1.2, TweakLab, Filza-27, WQFiles are userspace
     file/customization tools, not jailbreaks (TweakLab: MCM class-7/
     part-directory symlink partial sandbox escape only).
   - **[REPOSITORY]** `Rust505/CVE-2026-112477`: comments say iOS 27.0.x
     selector-18 dereg removes entry and stale read is dead; no KASLR leak;
     limited kernel write claimed to come via AVE 112705 path.
     `sparticle62ops/israce-probe` (unsigned 112477 race probe): wiyw reports
     5,711 cases, no panic. `remontsuri/ios27-surface-audit` (A15 27.0.1):
     112477 DoS-only, 112706 read-only, AVE array rejection, requests
     24A446↔24B156 diff (now known kernel-identical).
   - **[REPOSITORY]** `murk-sus/natsuk1`, `F1OOB-PoC`; `toamcuatien/f1oob-poc`:
     IOSurface F1 32-bit slice/size wrap → 64 KiB alloc with 4 GiB+64 KiB
     declared plane, GPU-local OOB write across Metal buffers on A15/27.2;
     no kernel R/W; no Apple CVE located; target applicability unverified.
   - Other small/low findings: `MchinaMd57764/...112706...` CoreMedia
     bytestream XPC live-fd leak PoC (sandbox data access; fixed 27.2);
     `Xplo8E/...112621...` HEIC LinkPresentation delivery PoC (in-process
     crash on VM; no kernel); `Ping-2o/...112611...` CoreGraphics shading
     crash oracle; `3j27/...86974...` JSC JS→Wasm partial `x9` register
     control only; `speedyfriend433/CVE-2026-84636-PoC` Wi-Fi SSID/router-MAC
     leak fixed before 27.0.1 (wiyw still saw partial exposure unresolved);
     `jaycetheog081-ux/ios27-sbx-chain` theoretical chain; `SmartIO`/`SPTM`
     claims by Azozz remain unverified.
   - Claim-only/unsupported: `cobradagoat/CH3CKMAT3` README-only “a14–a18
     27.2.1 jailbreak”; `Kingexplosion707/hurr1c4ne` scaffold/TODOs;
     `rett1sm/PhoenixJB` UI beta; `TypeHi/Corilzon-Jailbreak-IOS` web/JS
     claim; `lorepelle13/Dopamine-demo-Sileo-demo` UI demo only;
     `SpiwalObsessed/iOS-AI-PoC-Collection` self-flagged AI slop;
     `LuckyLivio/iOS27-Security-Research`, `xxmauro22/kcache`,
     `Guigui357/ios27-exploit` (JIT shellcode executor), `f9czm8s4k7-star/
     IOS-web-exp` — no kernel exploit.
   - Incompatible/historical: `Xplo8E/Liter8`/
     `Mac-XK/ios27-jb-kit` (A12/A13 SecureROM tethered, iPhone 11 only;
     tested through 27.3b1 per README; not A17), `BashSQ/Bad-Kernel`
     (A12/A13), `alfiecg24/Trigon` (A9–A16 iOS 13–16.5.1, CVE-2023-32434),
     `dawgyg/AppleResearch` (macOS UDF/HFS PoCs).

5. **Unreleased leads remain unreleased as of 2026-12-19:**
   - **Calif.io/pwnlambda:** Hexacon demo (iPhone 18 Pro/A20 Pro, 27.0.1,
     untethered, MIE/EMTE bypass) press-reported 2026-10-16; pwnlambda X post
     2026-11-03 promised exploit + write-up “within next week”, delayed
     11-13 with no ETA; **no public publication as of sweep**;
     `califio/publications` and `pwnlambda/talks` contain no iOS 27 content.
     Apple 27.3 credit CVE-2026-145426 corroborates ongoing AVE work.
   - **Revealer Terminus/Slopamine:** Terminus demo 2026-12-14, corrected
     range 27.0–27.2.1, @0xjohnny confirmed 27.0.1, tested iPhone 11–Duo;
     KRW-only; Slopamine full jailbreak **A12/A13 only**, A14+ no public SPTM
     bypass. No repo/IPA/source found (GitHub `Terminus Revealer kernel` = 0,
     `Slopamine jailbreak` = 0); exact iPhone16,2 support unstated.
   - `hotd0g` publication (12-11) and 27.3 release (12-14) are the most
     recent events; 27.4 beta 1 `24D5036h` (12-15) has no security notes.

### 29.4 Deliverables produced

`~/27.0.1-jb/research/global-intelligence/`:
`MASTER_INDEX.md`, `JAILBREAK_PROJECTS.md`, `VULNERABILITIES.md`,
`EXPERIMENTAL_PROJECTS.md`, `SPTM_PPL_RESEARCH.md`,
`A17_ARM64E_COMPATIBILITY.md`, `IOS_VERSION_PATCH_MATRIX.md`,
`SOURCE_REGISTER.md`, `SEARCH_COVERAGE.md`, `RELEVANCE_RANKING.md`,
`NEXT_RESEARCH_DIRECTIONS.md`. All include per-finding fields (project/vuln,
author, URL, dates, affected versions/SoCs, subsystem, demonstrated
capability, PoC existence, device evidence, patch state, relevance,
confidence, open questions), provenance tags, confidence and compatibility
labels.

### 29.5 Failures, blind spots and next actions

- **Failures/limits:** X login wall, Cloudflare/JS walls, private
  Telegram/Discord/repos, paid talks, non-English forums, unauthenticated
  GitHub search, no dynamic device verification, 27.2 advisory count
  discrepancy, unresolved AVE NTL acceptance discrepancy, missing T8122
  27.2/27.3 SPTM binaries, no direct-iPhone16,2 logs from toamcuatien probes,
  no public PoC for any 27.3 CVE.
- **Next actions (static-first, full detail in `NEXT_RESEARCH_DIRECTIONS.md`):**
  1. preserve iOS 27.0.1 target (do not update/restore); snapshot signing
     status and hashes.
  2. acquire T8122 27.2 `24B119` SPTM and 27.3 `24C69` AVE/SPTM/TXM/
     exclavecore binaries if already cached/lawfully available; verify
     SHA/UUID; separate 27.2 vs 27.2.1 SPTM deltas and map CVE-2026-145426/
     145396/145402/113926/132409/132508 fix diffs.
  3. disassemble AppleAVE2 913.43.1 on D84AP 27.0.1 to map all fixed-offset
     fill loops/bases/values vs our N=16463/20067 panics; verify or falsify
     Ping-2o geometry claims and the NTL userland acceptance path causing
     device/VM discrepancies; assess neighbor-object/leak options.
  4. re-evaluate 112477 only with clean single-process oracle evidence;
     treat F1 IOSurface wrap as unverified/GPU-local; treat SPTM GAPF work as
     post-KRW/DMA unless a static app-reachable DMA path exists.
  5. monitor public release of Calif/pwnlambda write-up/exploit, Terminus/
     Slopamine source/IPA and 27.3 CVE PoCs; verify before updating any
     compatibility label.
- **Status:** documented and verified saved; no parent tracked code was
  modified by the sweep; `all.md` §§0–28 unchanged; no jailbreak/KRW/SPTM
  bypass claimed.

## 30. HEVC VPS helper / vps_extension geometry, 27.2.1 plugin property setters, and external sandbox-escape audit — 2026-12-19T11:05Z

### 30.1 Recovery checkpoint and scope

Before this append, the complete current `all.md` was re-read (through §29,
lines 1–840). Section 29 (global public-intelligence sweep) was appended by
another agent while this analysis was in progress; §§0–29 are preserved
unchanged and this section only appends new local findings. No live device
test was attempted because the phone remained offline (user was eating
breakfast). All disassembly below is local static **[REPOSITORY]** /
**[INFERENCE]** evidence, not a **[DEVICE]** result unless explicitly tied to
an existing panic receipt.

### 30.2 `HEVC_VPS` object layout and `vps_extension` gate (27.0.1)

Verified in the local 27.0.1 kernelcache:

- `AVE_PSGen::Init` at `0xfffffff008687d28..0xfffffff008687d50` allocates and
  constructs the `HEVC_VPS` object: `x1 = client+14168`, `x2 = client+32220`,
  caller stores returned `x0` at `[PSGen+40]` (`str x0,[x23,#40]`).
- `HEVC_VPS` constructor `0xfffffff0086a5478`: stores `x1` at `[this]`, `x2` at
  `[this+8]`, zero at `[this+16]`, then zeroes 4096 bytes at `this+24`; the
  4096-byte helper/bit matrix therefore begins at `this+24`.
- `AVE_PSGen::GenerateVPS` (`0xfffffff008688edc`) loads the object from
  `[PSGen+40]`; `HEVC_VPS::Generate` is at `0xfffffff0086a55c0`.
- `HEVC_VPS::video_parameter_set_rbsp` (`0xfffffff0086a59ec`) checks byte
  `[VPSdata+5092] & 1` at `0xfffffff0086a5e50..0xfffffff0086a5e7c`; if set it
  calls `HEVC_VPS::vps_extension` (`0xfffffff0086a69dc`) at
  `0xfffffff0086a5e90`.
- Here `VPSdata = [HEVC_VPS] = client+14168`, not `HEVC_VPS` (the object).
  Earlier notes that treated offsets such as `+3956`, `+3960`, `+5092`,
  `+6139`, `+6720`, `+10821` as relative to the object are corrected: they
  are relative to `VPSdata` (client+14168).
- The helper body beginning at `0xfffffff0086a5fac` is an internal/local
  routine (no standalone symbol; string reference names it
  `vps_encode_independent_layer_parameters`). `vps_extension` calls it at
  `0xfffffff0086a6e6c` with `x0=HEVC_VPS`, `x1=x29-160` (64-byte caller stack
  buffer), `x2=sp+96` (second 64-byte caller stack buffer).

### 30.3 `vps_encode_independent_layer_parameters` helper geometry

Static decode of `0xfffffff0086a5fac..0xfffffff0086a6574` (helper frame is
`0x5fb4..0x5fe8`, subtracting 8912 bytes, with its own canary at helper
`x29-96`):

- First phase (`0x86a60cc..0x86a6160`): reads 32-bit `[VPSdata+4]`; rejects if
  `>63`; builds local bit matrices from 64-byte row arrays, including the
  512-byte table at `VPSdata+6208` and 64-byte per-row bytes at
  `VPSdata+6139`. All indexes are masked/validated against `[VPSdata+4]` in
  this phase.
- The main potentially-OOB loop is `0x86a6378..0x86a63dc`:
  - `x21 = HEVC_VPS+24` (the embedded 4096-byte matrix).
  - Outer index `w10`, masked with `and x10,x10,#0xff`, row base
    `x21 + (u8(w10)<<6)`.
  - Inner index `w9` (`uxtb`), tests bit 0 of
    `[VPSdata + 3964 + (u8(w10)<<6) + u8(w9)]`.
  - If set, writes byte `w9` to `[HEVC_VPS+24 + (u8(w10)<<6) + u8(w8)]` where
    `w8` is a cumulative count of set bits (wrapping at 8 bits), then
    increments `w8` (`strb w9,[x12,w8,uxtw]` at `0x86a63b0`).
  - After every row, always stores the row's cumulative count byte via
    `strb w8,[x19,x10]` at `0x86a63c8`. **This stack store happens for every
    processed row regardless of whether any matrix bit was set.**
  - Inner termination compares 32-bit `[VPSdata+3956]` with `u8(w9)`; outer
    termination compares 32-bit `[VPSdata+3960]` with `u8(w10)`.
  - If `[VPSdata+3956]` or `[VPSdata+3960]` is >255, the corresponding
    counter (`w9` or `w10`) wraps at 8 bits and the loop can never satisfy the
    unsigned comparison, producing an infinite loop/hang rather than a
    bounded overwrite.
- Geometry with `[VPSdata+3960] <= 63`: rows 0..N and inner indices stay
  inside the 4096-byte matrix. With `[VPSdata+3960] >= 64`: row 64 starts at
  `HEVC_VPS+24+4096 = HEVC_VPS+4120`, immediately past the `0x1018`-byte
  object, and each set bit in matrix row 64+ writes a byte beyond the object.
  With all bits set, a row can write up to 64 bytes; cumulative `w8` means
  offsets 64..127 in row 1, 128..191 after row 1, etc. (dependent on how many
  bits are set per row).
- Stack side effect: `x19 = caller x29-160`; row 64 writes `x19[64] =
  caller x29-96`, the first byte of `vps_extension`'s stack canary, and each
  higher row writes sequential bytes upward through the canary, locals, saved
  registers and saved `x29/x30`. Because row counts depend on cumulative set
  bits, arbitrary values are not directly available, and any write through
  row 64 poisons the canary unless the byte(s) equal the original canary
  bytes. A successful heap OOB must therefore either survive before the
  canary check, avoid canary overwrite via a non-64-row path, or recover the
  canary value.
- A later helper phase (`0x86a63e0..0x86a6570`) uses byte `[VPSdata+6720]`
  and rewrites/compresses the same output buffer; it has further copy stores
  at `0x86a64f8` (`strb w0,[x1,x17]`) and `0x86a6534`
  (`strb w8,[x19,x9]`) which need separate layout analysis.
- `vps_extension` pre-helper state (`0x86a69e0..0x86a6e6c`) reads low bytes
  `[VPSdata+3960]`, `[VPSdata+6720]`, `[VPSdata+10821]` to compute a
  layer-set total (`w23 = byte[3960]+byte[6720]+1+byte[10821]`, saved at
  `sp+88`) and validates several `[VPSdata+6139]`/`[VPSdata+6720]` values
  before calling the helper. Post-helper checks include low-byte total
  `<=64` at `0x86a6fb0..0x86a6fbc` and 32-bit `[VPSdata+3960] <=63` at
  `0x86a7004..0x86a700c`; these checks run **after** the helper's OOB loop,
  so they do not prevent the helper from writing first.

### 30.4 Loop-1 overlap and arming constraints (analysis, not yet live)

- Loop 1 starts at `client+18040 = VPSdata+3872`. Therefore:
  - loop-1 index 0 = `VPSdata+3872`; index 21 = `VPSdata+3956`; index 22 =
    `VPSdata+3960`; index 305 = `VPSdata+5092`.
  - Reaching the extension flag at `VPSdata+5092` (`vps_extension_flag` bit
    0) with `N >= 306` and `w24=1` also writes dwords of `1` to
    `VPSdata+3956` and `VPSdata+3960`, yielding `[VPSdata+3956]=1` and
    `[VPSdata+3960]=1`, and fills the row-inclusion matrix at `VPSdata+3964`
    with `0x01` bytes. With those values the helper's outer bound is only 1,
    so the helper does not reach row 64 and writes remain in-bounds.
  - Reaching row 64 requires 32-bit `[VPSdata+3960] >= 64` (and ideally
    `<=255` to avoid an infinite loop). No current known path can set
    `VPSdata+3960` independently after loop 1 overwrites it with `w24`
    (bounded to 0..15 via current profile path, or negative if the
    Usage-0/20/37 path can be armed). A negative value (`0xffffffff`) also
    enables extension but makes both 8-bit compare loops infinite.
- The immediate next static questions are: (a) whether a second post-loop-1
  writer/property updates `VPSdata+3960` or `+3956`; (b) whether a
  `w24 = 64..255` value can be produced rather than only 0..15/negative;
  (c) whether `vps_extension` itself has another OOB write before/independent
  of the row-64 path; and (d) whether corrupting the 8,576/3,016/24,024-byte
  client blobs or surface-pool fields with a small `w24` gives a cleaner
  controlled-write consumer than this canary-guarded stack path.

### 30.5 27.2.1 plugin property setter RE (proxy for 27.0.1)

Extracted 27.2.1 binaries:
`work/plugin2721/ave.videoencoder` (913.64.1) and
`work/vt2721/VideoToolbox` (3,385.14.1.3.0), from the local 27.2.1 IPSW's
dyld shared cache. Full disassembly is `/tmp/opencode/plugin2721.full.asm`.

- `AVE_Prop_HEVC_SetNumberOfTemporalLayers` at `0x2c5913448`: reads a CFNumber
  into `w8`, computes `sub w9,w8,#1`, checks `cmp w9,#7; b.hs reject`
  (`w8-1 < 7`, i.e. 1..7), then stores `w8` at `[pINS + 0x12000 + 1088] =
  pINS+0x12440`. This is the new 27.2 bound; on 27.0.1 the bound was absent
  (live `NumberOfTemporalLayers=16463` reached the kernel loop).
- `AVE_Prop_HEVC_SetDPBRequirements` at `0x2c5915444`: requires a CFDictionary
  value; calls `AVE_VCP::AllocDPB` first; obtains an integer count from the
  dictionary, rejects count `>=17` (`cmp w8,#17; b.ge` at
  `0x2c5915920`), stores count at `[pINS+0x11D08+1868] = pINS+0x12454`, and
  sets byte `[pINS+2912]=1`, dword `[pINS+2916]=count`, with array-like
  fields around `pINS+2920`/`pINS+2988`. The exact 27.0.1 plugin setter has
  not yet been extracted; do not assume the 27.2.1 bound existed there.
- The older `stage11` Swift experiment assumed `DPBRequirements` could be a
  CFArray; local 27.2.1 disassembly shows `CFDictionaryGetTypeID() ==
  CFGetTypeID(pValue)` and keyed lookups (`NumberOfFrames`,
  `AllocateRVRABuffers` shapes in `/tmp/opencode/avetemporal_runner.swift`).
  The "17-slot walk" external claim needs to be matched against the actual
  keyed dictionary path rather than assumed.
- Still unresolved: exact `pINS` offset mapping into the kernel
  `AVE_SessionSettings_UserKernel_Data` blob / `pInfo` fields, and how the
  plugin copies session fields into the blob sent via `IO_Config`.

### 30.6 External `iOS-Research` and sandbox-escape audit

- `~/iOS-Research` (AzozzALFiras, `origin
  https://github.com/AzozzALFiras/iOS-Research.git`) has one commit (`476c91a`)
  and is almost entirely README/report/evidence Markdown. No usable
  sandbox-escape report or implementation was found for its claimed
  CVE-2026-112706 CoreMedia fd leak; only summary table mentions. It claims
  targets on `iPhone17,2`/A18 Pro (`d94ap`), not our `iPhone16,2`.
- Its AVE dead-path report claims VT clamps `NumberOfTemporalLayers` to 1 and
  kernel checks `w8 < 9`; this is contradicted by our live iPhone16,2 panic
  receipts (`N=16463` panics in AppleAVE2, `N=20067` faults at
  `client+0x18000`). Treat that report as non-authoritative `EXTERNAL`.
- Its `exploits/socket_uaf_trigger.c` / `socket_uaf_krw.c` concern an
  IOSurface UAF + `vm_remap`/`CopyAllValues` kread claim, not a validated
  AppleAVE2 path and not tested on our target. The repo's own `STATUS.md`
  says kwrite unsolved and sandbox escape only claimed; no local executable
  evidence was found.
- Potential value of a sandbox escape/TCC bypass for this project: it might
  (a) allow opening `AppleAVE2Driver` with a permitted user-client type or
  reaching a daemon with `aocp-client`/AVE access, (b) expose other process
  memory/parameter blobs for reading the right values, or (c) provide a
  separate kread primitive. It does **not** by itself supply arbitrary kernel
  values or solve the missing `VPSdata+3960` arming problem. Public sweep
  §29 records `lostfnm/hotd0g` userspace file sandbox escape (not kernel) and
  theoretical 27.3 chain repos, but no tested iPhone16,2/27.0.1 sandbox
  escape; those remain `EXTERNAL`/unverified leads.

### 30.7 Current blockers / next actions

1. Extract or otherwise obtain 27.0.1 `ave.videoencoder` and VideoToolbox
   binaries if feasible; compare `SetDPBRequirements`,
   `SetNumberOfTemporalLayers`, and other setters against 27.2.1.
2. Finish decoding `AVE_Client_Verify`/Settings blob construction and map all
   `pInfo` offsets (especially `+1336`, `+6272`, `+10232`, `+11280`,
   `+12992`, `+17095`, `+73728`, `+75564`) to the VPS/SPS/client fields.
3. Determine whether any VideoToolbox property or dictionary array can write
   `VPSdata+3960`/`+6720`/`+10821`/`+5092` independently of loop 1, or
   produce `w24` in 64..255 / negative.
4. Continue post-loop-1 consumer audit for the 8,576-byte blobs, 3,016-byte
   blob, 24,024-byte blob, and surface-pool slots, looking for a controlled
   pointer/length read or write that does not require surviving the
   `vps_extension` canary.
5. Evaluate local `duper-cves` and `research/global-intelligence` public
   sandbox/AVE leads (27.0.1-relevant only) and verify any candidate against
   local 27.0.1 disassembly before device testing.

### 30.8 Integrity report for this append

- **Sources checked:** current complete `all.md` (1–840, including §29),
  `notes/iosurface_112477_patchdiff.md` §§25–27, local
  `inputs/27.0.1_24A446.kernelcache.decoded` with symbol JSON,
  `/tmp/opencode/helper5fac_ann.txt`, `/tmp/opencode/ext_ann.txt`,
  `/tmp/opencode/hevc_vps_create.asm`,
  `/tmp/opencode/vps_encode_indep_2701.asm`,
  `/tmp/opencode/plugin2721.full.asm`, extracted
  `work/plugin2721/ave.videoencoder`, `/tmp/opencode/avetemporal_runner.swift`,
  `/tmp/opencode/ave_2721_fs.log`, `/tmp/opencode/duper-cves` reports, and
  `~/iOS-Research` files.
- **Provenance:** all 27.0.1/27.2.1 addresses and instruction behaviors are
  `[REPOSITORY]` static disassembly evidence; loop-1 reachability/live N
  behavior is `[DEVICE]` only for the previously recorded panic receipts;
  `w24`/arming possibilities are `[INFERENCE]` until tested; external
  `iOS-Research` and `duper-cves` claims are `[EXTERNAL]` and not confirmed
  locally.
- **Corrections:** helper offsets are relative to `[HEVC_VPS]=VPSdata` not
  the HEVC_VPS object; row 64 stack write hits the `vps_extension` canary;
  DPBRequirements is a keyed CFDictionary setter in 27.2.1, not a raw CFArray
  walk as the `stage11` comment assumed.
- **Unrecoverable/limited:** exact 27.0.1 plugin binary and exact
  `pINS→pSettings` copy routine not yet obtained; no new live test was run;
  background grep/other-agent work is not treated as verified data.

## 31. Exact 27.0.1 plugin/PSGen/ConfigDLB/DPBRequirements analysis and disassembly correction — 2026-12-19

This section records the post-§30.8 work that had been held in working notes
and was not yet appended. It does not modify §§0–30.8. No live device or
control-server interaction occurred in this work segment.

### 31.1 Compatibility report and canonical disassembly correction

- `[REPOSITORY]` `~/27.0.1-jb/compability.md` is complete
  (210 lines, 48,239 bytes). It enumerates the local AppleAVE2 vulnerability
  family for iOS 26.0–27.2.1, with 26.x statuses qualified where the evidence
  is timing-inferred, 27.0/27.0.1 marked vulnerable, 27.2 and 27.2.1 marked
  fixed for all eight candidates, and explicit caveats for 27.1 and 26.7.4.
- `[REPOSITORY]` The earlier `work/ave2_text_exec_2701.asm` is invalid and
  misaligned at and after `0xfffffff0087339b0` (raw offset `0x1c8000`).
  Annotations derived from that file at or above that address must be
  discarded, not merely treated as uncertain.
- `[REPOSITORY]` `work/disasm_ave2_text_fixed.py` generated the canonical
  replacement `work/ave2_text_exec_2701_fixed.asm`: exactly 475,638 unique
  instructions across `[0xfffffff00856b9b0,0xfffffff00873c188)`. Use it as
  the 27.0.1 AppleAVE2 `__TEXT_EXEC` baseline.
- `[REPOSITORY]` The exact 27.0.1 plugin binary was extracted to
  `work/plugin2701/ave.videoencoder`, with baseline artifacts
  `work/plugin2701_full.asm`, `work/plugin2701.nm`, and
  `work/plugin2701/ave.videoencoder.a2s`. Related 27.0.1 userspace binaries
  are `work/vt2701/VideoToolbox`; 27.2.1 comparison binaries remain
  `work/plugin2721/ave.videoencoder` and `work/vt2721/VideoToolbox`.
- `[REPOSITORY]` Local cross-device IPSW source:
  `/mnt/vphone/cache/iPhone17,3_27.0.1_24A446_Restore.ipsw`. Extracted
  userspace binaries are same-build (`24A446`) proxies for target
  `iPhone16,2`; this does not upgrade them to target-device validation.

### 31.2 27.0.1 `pINS → pSettings → client` layout and pipeline wiring

- `[REPOSITORY]` `pSettings` is not copied from one contiguous `pINS` range.
  The exact construction map is:
  - `pSettings+0..1471 ← pINS+688` (1,472 bytes)
  - `pSettings+1472..5279 ← copy(pINS+0x12298, 3808)`
  - `pSettings+5280..5555 ← pINS+2160` (276 bytes)
  - `pSettings+5556..6263 ← pINS+2436` (708 bytes)
- `[REPOSITORY]` Do not apply a single `pSettings - pINS` delta across the
  whole structure. `AVE_Client_Verify` maps the chunks into different client
  regions:
  - `pSettings+0..1471 → client+6976..8447`
  - `pSettings+1472..5279 → client+3160..6967`
  - `pSettings+5280..5555 → client+8448..8723`
  - `pSettings+5556..6263 → client+8724..9431`
  HEVC blobs are mapped separately.
- `[REPOSITORY]` `AVE_USL_Drv_Prepare` maps `pSettings+4144 ← pINS+0x12D08`,
  while `pINS+0x11D08` is a lazily initialized VCP pointer and must not be
  assumed to have the same semantics.
- `[REPOSITORY]` 27.0.1 setter bounds and writes:
  - `AVE_Prop_HEVC_SetNumberOfTemporalLayers`: no 27.0.1 range check was found
    on the integer copied into the settings field (contrast 27.2.1, which
    rejects values outside 1..7).
  - `SetRefNumOfPFrame`: accepts `client+8292 ∈ {1,2,3,4}`.
  - `SetEnableMultiReferenceP`: writes a boolean and a fixed value `2` to
    `pINS+2004`.
  - `SetMultiReferencePSpacing`: accepts `client+8312 ∈ {1..8}` and writes
    `pINS+2024`/`pINS+3892`.
  - `pINS+2004 → client+8292`; `pINS+2024 → client+8312`.
- `[REPOSITORY]` 27.0.1 `AVE_PSGen::Init` signature is
  `(this, x1, client, w3=encType, w4=?, w5=?)`. In this ABI `x22=w5` and
  `w25 = AVE_Work_Enc_CalcRefNum(client, w5)`. `w24` is derived per
  encoding-type branch from `w25` and `CalcMaxDpbSize(...)`.
- `[REPOSITORY]` The HEVC loop branch is entered when `w5 != 0` OR
  `[client+8036] == 20`. The normal first-object path obtains `w5` from the
  120-byte DLB entry table at `client+736`:
  `w5 = [MD+48] + 20`, with `[MD+48] = client+736 + signed([MD+20])*120`.
  `AVE_MD_SVE::InitComponents` explicitly loads `w5=[MD+48]+20` and calls
  `AVE_PSGen::Init` with `w3=[client+624]` (encType).
- `[REPOSITORY]` `[MD+20]` is not uninitialized in the normal path. The
  `AVE_MD_SVE` constructor stores caller `w3` at `[this+20]`, and
  `AVE_Pipeline::Construct` resets `[pipeline+28]=0` before first object
  allocation. Therefore the normal first object has `idx=0`,
  `[MD+48]=client+736`, and `w5=[client+756]`. `AVE_MD::Init` writes
  `[this+48]=client+736+signext(idx)*120`.
- `[REPOSITORY]` `AVE_Client_Init` clears 83,912 bytes first, then stores
  `+24=UserClient`, `+32=Driver`, `+40=task`, `+48=Cfg`, `+56=DevInfo`,
  `+64=SurfaceMgr`, `+80=History`, `+96=stack arg y`, `+616=ClientType`,
  `+624` from prologue state `w22`. The semantic origin of the `+96` stack
  argument `y` remains unresolved.
- `[REPOSITORY]` `AVE_MD_SVE::InitComponents` at `0x86e32a0` calls allocator
  thunk `0x873ba48` with an encoded descriptor reference (the raw
  `adrp #-9129984; add #1840` is not yet independently resolved against the
  descriptor table). Other identified descriptors at `0x7e2eb30`/`0x7e2eb70`/
  `0x7e2ebb0` have `+0x28` flags `0x74` and `+0x2c` sizes
  `0x1c1d0`/`0x19590`, with `+0=0` selecting the zeroed-allocation path at
  `0xfffffff00a7e0f24`. Resolve the encoded target before relying on the
  `AVE_MD_SVE` allocation size/type.
- `[REPOSITORY]` Decoded allocator GOT/chained-fixup example:
  `0x873c0a8 → 0xfffffff00b022b10`, and `0x873ba48` resolves to the
  `kalloc_data_require` chain. Chained-fixup decoding uses low 30 bits as an
  offset from image base `0xfffffff007004000`.

### 31.3 `AVE_Client_ConfigDLB` / `AVE_Work_Enc_ConfigEUMap` and `entry+20`

- `[REPOSITORY]` `AVE_Client_ConfigDLB` (`0xfffffff0085dec4c`) operates on a
  120-byte-entry table starting at `client+736`; entry count is
  `[client+728]`; entry type is at `+8`. Types 1..10 dispatch using config
  at `Cfg+80+48*i` and runtime/state at `client+8888+48*i`.
- `[REPOSITORY]` Type 1 calls `AVE_Work_Enc_ConfigDLB`
  (`0xfffffff00870a0d4`), then `AVE_Work_Enc_ConfigEUMap`
  (`0xfffffff008709fbc`), which writes `entry+20`, `entry+24`, and `entry+28`.
  `ConfigDLB` then loads `w1=[entry+20]` and `w2=[entry+24]` and calls
  `AVE_Work_Enc_TuneParam(client,w1,w2)`.
- `[REPOSITORY]` Exact `ConfigEUMap` logic:
  - `w21 = [CfgUnit+4]` if set, otherwise `[Runtime+4]`.
  - `w8 = [CfgUnit+12]` else `[Runtime+12]` else `[CfgUnit+8]`/`[Runtime+8]`.
  - If `w8 == 0`: `entry+20 = DecideSchedMode(client)`.
  - If `w8 >= 1` and `w21 >= 0`: `entry+20 = w21`.
  - If `w8 >= 1` and `w21 < 0`: `entry+20 = 0`.
  - `entry+24` and `entry+28` are bounded/calculated from `w8`, `w0`, and
    `CalcEUNum*` logic.
- `[REPOSITORY]` `AVE_Work_Enc_DecideSchedMode` (`0xfffffff008709ce0`)
  returns a boolean `0/1`. `CalcEUNumInParallel`
  (`0xfffffff0087097a8`) and `CalcEUNumInSequential`
  (`0xfffffff008709a94`) perform bounded nonnegative small-integer
  computations.
- `[REPOSITORY]` Therefore the type-1 `entry+20` path can write either `0`,
  a boolean `0/1`, or the nonnegative `CfgUnit+4`/`Runtime+4` value when the
  config value is at least 1. It is not currently shown to write an
  uninitialized value. However, the origin and validation of
  `Cfg+80+48*i` fields, the `CfgUnit+4/+8/+12` fields, and
  `client+8888+48*i` runtime fields remain unresolved. The key open question
  is whether `CfgUnit+4` can be an arbitrary nonnegative integer (which would
  make `w5`/`entry+20` large) or whether it is bounded to small scheduler
  parameters.
- `[REPOSITORY]` A second config-handler region around
  `0x85ef8d8`/`0x85ef980` also stores to `[x19,#20]` after a negative-value
  check and writes fields `+24`, `+28`, and `+32`. Its relation to the
  `ConfigDLB` type-4 call target has not been disassembled and must be
  resolved before treating the type-1 analysis as complete.

### 31.4 `AVE_Work_Enc_CalcRefNum`, `CalcRefNum_Ext`, and 27.0.1 `AVE_DRC`

- `[REPOSITORY]` 27.0.1 `AVE_DRC::calcRefNum` at `0xfffffff00859187c`
  uses its ABI arguments as `w0=bool1`, `w1=uint2`, `w2=uint3`, `w3=bool4`
  (i.e. static-member-like semantics). Its algebra returns only values in
  `1..9`; it cannot by itself return a negative or large value.
- `[REPOSITORY]` `AVE_Work_Enc_CalcRefNum` (`w0` result) has an early
  shortcut:
  if `[client+8828] == 1`,
  `bit0([client+9200]) != 0`, and
  `[client+9204] != 0`,
  it returns `w0 = [client+9204] - 1` without calling `CalcRefNum_Ext`.
  Otherwise it calls `CalcRefNum_Ext(client, w5)`.
- `[REPOSITORY]` The final clamp is signed:
  `cmp w0,#16; mov w8,#16; csel w21,w0,w8,lt`.
  Thus signed values `<16` pass through unchanged, including negative
  values; values `>=16` are clamped to 16.
- `[REPOSITORY]` `CalcRefNum_Ext` (`0xfffffff008708538`) paths decoded so
  far:
  - dedicated behavior when `w5 == 1`;
  - for `w5 != 1`, branch conditions on `[client+8828]`:
    - values `20`/`37` require `[client+8292] > 1`, then
      `w0 += [client+8312]`;
    - value `7` calls `AVC_CalcMaxDpbSize`/`HEVC_CalcMaxDpbSize`, then
      `AVE_DRC::calcRefNum` with `[client+9204]`;
    - other decoded paths return small constants up to 15.
- `[REPOSITORY]` `AVE_Work_Enc_CalcRefNum_Ext` also exists as a second
  exported/duplicate symbol at `0xfffffff00870b41c` in addition to
  `0xfffffff008708538`. Its relationship to the first (alias, thunk, or
  distinct implementation) is unresolved; do not assume the
  `0xfffffff008708538` behavior covers all callers until both are compared.
- `[INFERENCE]` The only currently identified route from the
  `SetDPBRequirements` fields to a negative/large `w25` is through the
  shortcut: a negative `[client+9204]` would produce negative `w25`, and
  because the final clamp preserves negative signed values, it would reach
  `AVE_PSGen::Init`. This requires proving `[client+8828] == 1` and
  `bit0([client+9200]) != 0` simultaneously with a usable negative
  `[client+9204]`; the origin of `[client+8828]` and whether VideoToolbox
  properties/client type can set it to `1` remain unresolved.
- `[REPOSITORY]` Publicly settable ranges for `client+8292` (1..4) and
  `client+8312` (1..8) cap the `20`/`37` addition path at small positive
  amounts unless another writer supplies out-of-range data.

### 31.5 27.0.1 `AVE_Prop_HEVC_SetDPBRequirements` exact behavior

- `[REPOSITORY]` `SetDPBRequirements` requires a CFDictionary. Using
  `x19=pINS`:
  - The first dictionary key is read as a signed 32-bit value
    (`CFNumberGetValue` type 3) into `w8`/`[x29,#-84]` and stored at
    `pINS+0x1244c`.
  - The second dictionary key is converted by imported stub
    `0x2c00ef4e0` into `w23`, stored at `pINS+0x12448`, and used to update
    bit 18 of `[pINS+1704]`.
  - The DPB allocator VCP pointer is at `pINS+0x11D08`; DPB array/state is
    at `pINS+0x13178`.
- `[REPOSITORY]` Validation and writes:
  - If count `w8 == 0`: set `[pINS+2912]=1`, `[pINS+2916]=0`, return
    success.
  - Otherwise compare the CFArray count at `[x24]` with
    `signext32(w8 << w23)`. On mismatch, return `-2004`.
  - On match: set `[pINS+2912]=1`, `[pINS+2916]=w8`, then loop
    `i=0..w8-1` writing dwords at `pINS+2920+4*i` and, when the shift is
    nonzero, also at `pINS+2988+4*i`.
- `[REPOSITORY]` Those fields map into `client` through the noncontiguous
  settings mapping:
  - `pINS+2912 → pSettings+6032 → client+9200`
  - `pINS+2916 → pSettings+6036 → client+9204`
- `[REPOSITORY]` Static candidate for a negative/huge count: a signed count
  such as `0x80000001` with a nonzero shift (e.g. shift 1) would make
  `w8 << w23` compare equal to a small positive CFArray count (`2`), while
  `[pINS+2916]` stores the negative count. This is only a candidate; it
  requires confirming the exact semantics and permitted range of `w23`, and
  whether the CFArray count returned by `AVE_VCP::AllocDPB` can be controlled
  to satisfy the shifted equality without failing earlier checks.
- `[REPOSITORY]` The exact imported-stub targets for the dictionary/CoreFoundation
  calls were decoded into dyld-cache addresses during this segment:
  `0x2c00ef4e0 → 0x1806184e0`,
  `0x2c00ef8b0 → 0x1806130f8`,
  `0x2c00f0190 → 0x18060c0f8`,
  `0x2c00f5180 → 0x18060f1a0`,
  `0x2c00f51a0 → 0x180620130`,
  `0x2c00ef880 → 0x18062493c`,
  `0x2c00e9100 → 0x180547c98`,
  `0x2c0109030 → 0x1807298b8`,
  `0x2c00f0fe0 → 0x18053f584`.
  Their symbol names have not yet been matched against the shared-cache
  symbol map, so the exact identity of the second key conversion (`w23`) is
  still unproven.

### 31.6 Loop-1/blob geometry and remaining static questions

- `[REPOSITORY]` 27.0.1 `AVE_Client_Verify` copies
  `pSettings+6264..17223` (10,960-byte VPS-like blob) to
  `client+14168..25127`. Loop 1 starts writing at
  `client+18040 = VPSdata+3872`, so:
  - `VPSdata+3956` is loop index 21,
  - `VPSdata+3960` is loop index 22,
  - `VPSdata+5092` is loop index 305.
- `[REPOSITORY]` Loop 1 writes `[client+14176]+1` dwords, starting with
  `i=0` and initial `x12=-1`. Two blob loops write `[blob+8]`+1 dwords at
  `blob+508` for blobs at `client+25128` and `client+32412` (7,284-byte
  stride).
- `[INFERENCE]` Because the code writes `[client+14176]+1` dwords, the
  previously recorded device receipt `N=16463` should be reconciled against
  a stored value of `16462` (or the receipt's `N` definition needs
  clarification). The device evidence remains crash/panic-only: `N=16463`
  corrupted surface-pool slot 0 low dword at `client+0x147b0`, and `N=20067`
  faulted at the first unmapped page `client+0x18000`. No new live test was
  performed here.
- `[REPOSITORY]` `vps_extension` gate is bit 0 of `VPSdata+5092` (loop index
  305). Reaching it with `N>=306` sets row 64 accessible, but loop 1 also
  overwrites `VPSdata+3956` and `VPSdata+3960` with `w24`. With the current
  small positive `w24` (or a negative value), the row-64 path either stays
  bounded below row 64 or becomes an infinite 8-bit compare loop. No
  independent writer to `VPSdata+3960` / `VPSdata+3956` is known yet.
- `[REPOSITORY]` Immediate questions that remain:
  1. Resolve `SetDPBRequirements` stub symbol names, especially the second
     key conversion at `0x2c00ef4e0` (`→ 0x1806184e0`), and prove whether
     `w23` and `AllocDPB`'s array count can produce a negative
     `pINS+2916`/`client+9204`.
  2. Trace `[client+8828]` population and whether it can equal `1` through a
     permitted client type/property, and whether `bit0([client+9200])` can be
     set with a negative `[client+9204]`.
  3. Compare both `CalcRefNum_Ext` implementations and finish every
     `AVE_PSGen::Init` branch after `0x8687ac0` (type-1 AVC `w5==0`, type-2
     HEVC `[client+8036]==20`, and other encoding modes) for an alternate
     path to arm `VPSdata+5092` or produce OOB without negative `w25`.
  4. Trace `[client+14176]` origin/validation in `AVE_Client_Verify`/
     `AVE_Client_Start`, and verify the exact bound between the declared blob
     length/count and loop 1's `[client+14176]+1` writes.
  5. Decode 27.0.1 `HEVC_VPS::vps_extension` (`0xfffffff0086a69dc`) and its
     helper second phase, focusing on `VPSdata+3956/+3960/+5092`, loop
     bounds, stack-canary offset, and comparison with 27.2
     `AVE_HEVC_CheckVPSExtBounds`.
  6. Audit remaining corrupted consumers (`client+3576`, `+5832`, `+8272`,
     `+8828`, `+8880`, `+9200/+9204`, `+14168..`, `+25128..`) for a cleaner
     controlled read/write than the canary-guarded `vps_extension` stack
     path.

### 31.7 Integrity report for this append

- **Sources checked:** `~/27.0.1-jb/all.md` through §30.8
  (1,063 lines), the working artifacts listed in §31.1, canonical
  `work/ave2_text_exec_2701_fixed.asm`, exact plugin disassembly baseline,
  decoded kernelcache `inputs/27.0.1_24A446.kernelcache.decoded` with
  symbol JSON, and shared-cache stub bytes used for address decoding.
- **Provenance:** all 27.0.1 kernel/plugin addresses, instruction behavior,
  field maps, arithmetic bounds, and branch conditions are
  `[REPOSITORY]` static analysis. The negative-`w25` shortcut consequence and
  loop-count reconciliation are `[INFERENCE]`. The `N=16463` corruption and
  `N=20067` fault remain `[DEVICE]` receipts recorded earlier; they were not
  re-tested and no phone or control server was contacted.
- **Corrections:** `work/ave2_text_exec_2701.asm` is invalid at and after
  `0xfffffff0087339b0` and was replaced by the fixed linear disassembly;
  `pSettings` must be assembled from four distinct `pINS` chunks; normal
  `AVE_MD_SVE` first-object `w5` comes from `client+756`, not an
  uninitialized table slot; 27.0.1 `AVE_DRC::calcRefNum` cannot by itself
  produce negative/large values, so the `CalcRefNum` shortcut and
  `SetDPBRequirements` count/shift equality remain the live candidates.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or jailbreak
  is established. Redundant parser/consumer reachability, the second
  `CalcRefNum_Ext` copy, the `CfgUnit` origin, and the second
  `SetDPBRequirements` key conversion remain unproven. Static evidence from
  the 27.0.1 plugin/userspace proxies is not target-device validation.

## 32. 27.0.1 DPBRequirements → AllocDPB → `_VCPCompressionAllocateDPB` exact semantics and revised negative-count candidate — 2026-12-19

### 32.1 Recovery checkpoint and scope

- Before this append, `~/27.0.1-jb/all.md` was re-read in full
  through §31.7 (1,362 lines). Sections §§0–31 were not modified.
- No phone or control-server interaction occurred in this analysis segment.
  All new facts are static `[REPOSITORY]` disassembly of the local 27.0.1
  kernelcache/shared-cache and the same-build (`24A446`) `iPhone17,3`
  userspace proxies, or explicitly marked `[INFERENCE]`. They are not
  target-device validation.

### 32.2 Resolved CoreFoundation/IOSurface import stubs (27.0.1 plugin)

Exact A2S name lookup in the 27.0.1 dyld shared cache resolved the plugin
stubs used by `AVE_Prop_HEVC_SetDPBRequirements` and
`_VCPCompressionAllocateDPB`:

| plugin stub | shared-cache target | exact symbol |
| --- | --- | --- |
| `0x2c00ef4e0` | `0x1806184e0` | `_CFBooleanGetValue` |
| `0x2c00ef880` | `0x18062493c` | `_CFGetTypeID` |
| `0x2c00ef8b0` | `0x1806130f8` | `_CFNumberGetValue` |
| `0x2c00f0190` | `0x18060c0f8` | `_CFDictionaryGetValue` |
| `0x2c00f5180` | `0x18060f1a0` | `_CFArrayGetCount` |
| `0x2c00f51a0` | `0x180620130` | `_CFArrayGetValueAtIndex` |
| `0x2c01002d0` | `0x18063c298` | `_CFDictionaryGetTypeID` |
| `0x2c0102cd0` | — | `_IOSurfaceGetID` |

This resolves the second dictionary-key conversion in §31.5: it is
`CFBooleanGetValue`, so the shift amount is strictly 0 or 1.

### 32.3 `AVE_VCP::Init`/`AllocDPB` callback plumbing

- `[REPOSITORY]` `AVE_VCP::Init` resolves the string
  `"VCPCompressionAllocateDPB"` and stores the resulting function pointer at
  `[VCP+0x28]`.
- `[REPOSITORY]` `AVE_VCP::AllocDPB` (`0x2bd738530`) has argument usage
  `x0=this(VCP)`, `x1=dict` (`x20`), `x2=arg2` (`x22`, forwarded as `x4`),
  `x3=out pointer` (`x21`).
  - If `[VCP+0x28] == 0`, returns `-1002` (`0xfffffc16`) and stores zero at
    `*out`.
  - Loads `w3=[VCP+0x10]`, `w1=[VCP+0x14]`, `w2=[VCP+0xc]`; calls the
    callback with `x0=dict`, `x4=arg2`.
  - If the callback returns NULL, returns `-1003`; otherwise stores the
    returned CFArray pointer at `*out` and returns `0`.
- `[REPOSITORY]` In `AVE_Prop_HEVC_SetDPBRequirements`, the call is:
  `x0=[pINS+0x11D08]` (VCP), `x1=value` (dictionary), `w2=[pINS+0x13180]`,
  `x3=pINS+0x13178`. The callback's returned array is therefore written to
  `[pINS+0x13178]`.

### 32.4 `_VCPCompressionAllocateDPB` exact key validation and allocation behavior

`[REPOSITORY]` Full disassembly is in `work/vcp_allocdpb_2701.asm`
(`0x22a6324e4..0x22a632bd0`; the following function begins at `0x22a632bd4`).

- Argument usage: `x0=dict`, `x1` (low 32 bits) = codec type compared against
  `hvc1`/`avc1`, `x2=original width`, `x3=original height`; `x4` (the
  `pINS+0x13180` value forwarded by `AllocDPB`) is not used by this
  implementation.
- Required dictionary entries:
  - `NumberOfFrames` (`_kVTDPBRequirements_NumberOfFrames` CFString object at
    `0x1e9fcbf60`; confirmed cString `"NumberOfFrames"`): must be CFNumber;
    read with `CFNumberGetValue(..., type=3, &…)` into signed 32-bit
    `[sp+52]`.
  - `AllocateRVRABuffers` (`_kVTDPBRequirements_AllocateRVRABuffers` at
    `0x1e9fcbf80`; cString `"AllocateRVRABuffers"`): must be CFBoolean; read
    with `CFBooleanGetValue` into `[sp+40]`.
  - `DPBPixelFormat` (static CFString at `0x2740115b0`; cString
    `"DPBPixelFormat"`): must be CFNumber; read as SInt32 into `[sp+48]` and
    loaded into `w24`.
  - Optional `IOSurfaceProtectionOptions` (`_kIOSurfaceProtectionOptions` at
    `0x1eda0a4b8`; cString `"IOSurfaceProtectionOptions"`): if non-null and
    CFNumber, read as type 4 into `[sp+80]`; a wrong-typed value is ignored
    and the slot remains zero.
- Missing, null, or wrong-typed `NumberOfFrames`, `AllocateRVRABuffers`, or
  `DPBPixelFormat` returns NULL through `0x22a632668`.
- `w19` is a runtime selector read from global state at `0x270316000`
  (`+40`, `+48`, lazy-init fields `+496`/`+508`). `w19=1` selects the
  CVPixelBuffer path; `w19=0` selects the IOSurface path. If the CVPixelBuffer
  preflight fails, execution falls through to the IOSurface path.
- `0x22a67a870(DPBPixelFormat)` is called at `0x22a632730`. It is a pure leaf
  classifier over the 32-bit pixel-format value; its return (`8` default, and
  exits returning `10` or `0`) is later passed to `0x22a6de738` as its third
  argument. Full exact-value enumeration is still being completed.
- Codec branch:
  - `w22 == 0x68766331` (`"hvc1"`): align width to 32; minimum aligned width
    is 128/160 depending on `[0x2703161fc] > 17`; align height to 32 with
    minimum 64; codec flag `w27=0`.
  - `w22 == 0x61766331` (`"avc1"`): align width to 16; minimum 192/128;
    align height to 16 with minimum 96/64; codec flag `w27=1`.
  - Other codecs: aligned width/height/codec flag are zero.
- CVPixelBuffer path (`w19=1`):
  - `0x22a6dd37c(DPBPixelFormat)` returns the CVPixelFormatType stored at
    `[sp+44]`.
  - `0x22a6dd990(alignedW, alignedH, codecFlag, IOSurfaceProtectionOptions)`
    returns a CFDictionary stored in `x23`.
  - If both succeed, it proceeds to CFArray creation with `w19=1`; otherwise
    falls through to the IOSurface path.
  - Loop uses `CVPixelBufferCreate(NULL, origW, origH, [sp+44], attrs, &pb)`,
    then `CVPixelBufferGetIOSurface`, `CFRetain`, and `CFRelease` on the pixel
    buffer.
- IOSurface path:
  - `0x22a6de01c(x0=alignedW, x1=alignedH, w2=[0x2703161fc],
    x3=codecFlag, x4=DPBPixelFormat, x5=&stack112, x6=&stack104,
    x7=&stack76, …)` is called. A nonzero `w0` aborts allocation and returns
    NULL. The helper's return conditions are still under decode.
  - On `w0==0`, `0x22a6de738(x0=alignedW, x1=alignedH, x2=codecFlag,
    x3=0x22a67a870 result, x4=DPBPixelFormat, x5=&stack96, x6=&stack88,
    x7=0)` is called; its return is used as the CFDictionary argument to
    `IOSurfaceCreate`.
  - The loop calls `IOSurfaceCreate(dict)`, then
    `IOSurfaceSetValue(surface, _kIOSurfaceName ("IOSurfaceName"), "dpb")`.
    The optional helper `0x22a6e02f4` is invoked only on the second pass (the
    `w27` bit is cleared at `0x22a632960` before the first loop and set to 1
    before the second pass).
- A fresh mutable CFArray is created by `CFArrayCreateMutable` at
  `0x22a632958`; each iteration appends the retained IOSurface and releases
  its local reference. The loop condition is signed:
  `[sp+52] >= 1`, with index starting at 0.
- Second pass:
  - After the loop (or after the loop was skipped), `0x22a632a70` tests
    `AllocateRVRABuffers != 0` and a one-shot flag (`w27==0`). It sets
    `w27=1` and re-enters the loop once.
  - Because `w27` was cleared at `0x22a632960` before the first loop, the
    second pass occurs for **all** codecs when `AllocateRVRABuffers` is true.
    For positive `NumberOfFrames=A`, the returned surface count is therefore
    `A` when `AllocateRVRABuffers=false`, and `2*A` when true. (This refines
    the earlier working-note assumption that the doubling depended on the
    codec.)
- Negative/zero `NumberOfFrames`:
  - Signed `[sp+52] < 1` skips both allocation loops. Both passes of the
    post-loop check still run (the second immediately sees `w27==1`), but no
    surface is created.
  - The function returns the non-null empty CFArray if `CFArrayCreateMutable`
    succeeds and pre-loop setup permits reaching `0x22a632948` (CVPixelBuffer
    preflight success, or IOSurface `0x22a6de01c` returning 0). If
    `0x22a6de738` returned NULL, the skipped loop never dereferences it and
    cleanup simply skips its release.
- Return value on allocation/loop failure is NULL (array released at
  `0x22a6328d4`/`0x22a632900`). The function's stack canary check is a normal
  tail failure to `___stack_chk_fail` at `0x22a632bd0`.

### 32.5 `AVE_Prop_HEVC_SetDPBRequirements` verified control flow (27.0.1)

`[REPOSITORY]` Full disassembly is in `work/plugin2701_setdpb.asm` /
`work/setdpb_annot.txt` (`0x2bd6f635c`).

- Entry checks `x0=this`, `x1` (vtable/type pointer), `x2=key`, `x3=value` all
  non-null. `x19=pINS`, `x22=value`, `x21=key`, `x20=type`.
- VCP pointer is loaded from `pINS+0x11D08` (`add x8,x19,#0x13000; add x25,x8,#0xE08`,
  i.e. `x25 = pINS+0x11D08`). If null, it constructs a new VCP object at
  `0x2bd6f65f8` (`AVE_VCP` ctor at `0x2bd737680`, `AVE_VCP::Init` at
  `0x2bd7379fc`), stores it at `[pINS+0x11D08]`, and retries.
- Type check: `CFDictionaryGetTypeID()` vs `CFGetTypeID(value)` (now resolved:
  stubs `0x2c01002d0` and `0x2c00ef880`). Wrong type returns `-2003`
  (`0xfffff82d`).
- Calls `AVE_VCP::AllocDPB` at `0x2bd6f63cc..0x2bd6f63e8`:
  `x0=[pINS+0x11D08]`, `x1=value`, `w2=[pINS+0x13180]`, `x3=pINS+0x13178`.
  On nonzero return, logs and returns that error without updating
  `pINS+0x1244C/+0x12448`.
- On allocator success:
  - Reads `NumberOfFrames` via `CFDictionaryGetValue` + `CFNumberGetValue`
    type 3 into `[fp-0x54]`; stores it at `[x25+0x744] =
    pINS+0x11D08+0x744 = pINS+0x1244C`.
  - Reads `AllocateRVRABuffers` via `CFDictionaryGetValue` +
    `CFBooleanGetValue`; stores `w0` at `[x25+0x740] = pINS+0x12448`.
  - Clears bit 18 of `[pINS+0x6A8]` (`pINS+1704`), then sets bit 18
    (`0x40000`) iff `AllocateRVRABuffers != 0`.
- Count validation:
  - If `NumberOfFrames == 0` (signed): skips all count checks and stores byte
    `1` at `[pINS+0xB60]` (`pINS+2912`) and word `0` at `[pINS+0xB64]`
    (`pINS+2916`), then returns success (`w23=0`).
  - Else calls `CFArrayGetCount([pINS+0x13178])` (array stored by AllocDPB).
  - Computes `w9 = w8 << w23` (`lsl w9,w8,w23`, where `w8` is
    `NumberOfFrames` and `w23` is `AllocateRVRABuffers` ∈ {0,1}) and compares
    the 64-bit array count against `w9` sign-extended (`cmp x0, w9, sxtw`).
    Mismatch returns `-2004` (`0xfffff82c`).
  - On match stores byte `1` at `pINS+0xB60` and word `w8` at
    `pINS+0xB64`. Then `cmp w8,#1; b.lt` skips the element loop for signed
    `w8 < 1` and returns success. For `w8 >= 1`, it loops `i=0..w8-1`,
    `CFArrayGetValueAtIndex(array,i) -> IOSurfaceGetID`, stores the ID at
    `pINS+0xB68+4*i` (`pINS+2920+4*i`). When `CFBooleanGetValue` was true
    (`w23!=0`), it also fetches `CFArrayGetValueAtIndex(array, i + w8)` and
    stores its IOSurface ID at `pINS+0xBAC+4*i` (`pINS+2988+4*i`).
- Mapping through `pSettings` remains:
  - `pINS+2912 → pSettings+6032 → client+9200` (byte only),
  - `pINS+2916 → pSettings+6036 → client+9204` (32-bit word).

### 32.6 Revised negative-count candidate and corrections

- `[REPOSITORY]/[INFERENCE]` The §31.5 speculative candidate
  `NumberOfFrames=0x80000001` with `AllocateRVRABuffers=true` is **rejected**:
  - `0x80000001` is signed-negative, so `_VCPCompressionAllocateDPB` skips
    both allocation loops and returns an empty CFArray (count 0) if pre-loop
    setup succeeds.
  - The plugin computes `w9 = 0x80000001 << 1 = 0x00000002`, sign-extended;
    `0 == 2` fails, so it returns `-2004` and never writes
    `pINS+2912`/`pINS+2916`.
- Corrected candidate: `NumberOfFrames=0x80000000` (INT32_MIN) with
  `AllocateRVRABuffers=true`:
  - Allocator sees signed `A = -2147483648 < 1`, loops zero times, and
    returns a non-null empty CFArray provided the pre-loop helper setup
    succeeds.
  - Plugin computes `w9 = 0x80000000 << 1 = 0` (32-bit); array count 0 is
    equal, so validation passes.
  - Writes byte `1` at `pINS+2912` (sets bit 0 of `client+9200`) and word
    `0x80000000` at `pINS+2916` (`client+9204`).
  - Signed `cmp w8,#1` (`0x80000000 < 1`) skips the element loop; returns
    success (`0`).
- Accepted negative values are therefore limited by the shift equality to
  exactly `0x80000000` when the shift is 1 (no other negative 32-bit value
  shifted by 0/1 can sign-extend to a nonnegative CFArray count). The zero
  count special case stores `0`, not a negative value.

### 32.7 Downstream status of the `client+9204 = 0x80000000` store

- `[REPOSITORY]` `AVE_Work_Enc_CalcRefNum` (`0xfffffff00870887c`) takes the
  shortcut when `[client+8828] == 1`, `bit0([client+9200]) != 0`, and
  `[client+9204] != 0`; it executes `sub w0,w8,#1`
  (`0xfffffff00870895c`), then at `0xfffffff008708970..0xfffffff008708978`
  applies the signed clamp `cmp w0,#16; mov w8,#16; csel w21,w0,w8,lt`.
- `[REPOSITORY]` For the only accepted negative value, `0x80000000 - 1 =
  0x7fffffff`, which is **positive** as a signed 32-bit integer; the clamp
  therefore produces `16`, not a negative result. Thus the `CalcRefNum`
  shortcut does not propagate `0x80000000` as negative `w25` to
  `AVE_PSGen::Init`. A negative `client+9204` such as `0x90000000` would
  survive the clamp, but cannot pass the plugin's shifted count equality.
- `[REPOSITORY]` The non-shortcut path calls
  `AVE_Work_Enc_CalcRefNum_Ext` (`0xfffffff008708538`). On the path that uses
  `[client+9204]`, it calls `AVE_DRC::calcRefNum(bool1=bit0([client+9200]),
  w1=[client+9204], w2=maxDPB, bool3=bit1([client+8280]))`
  (`0xfffffff00870885c..0xfffffff008708878`). Earlier static analysis of
  `AVE_DRC::calcRefNum` showed it returns only 1..9; that remains the
  conclusion for this path unless a signedness surprise is found.
- `[REPOSITORY]` New consumer identified: the unsymbolicated function
  starting at `0xfffffff008708a30` (inside the symbol range of
  `AVE_Work_Enc_CalcRefNum`, own `hint #34; pacibsp` prologue) loads
  `w8=[client+9200]` byte at `0x708b88..0x708b90`; if bit 0 is set it reads
  `w8=[client+9204]` and stores it at `[sp+124]` (`0x708b90..0x708b9c`).
  Its subsequent uses (including the call to `CalcRefNum` at `0x708ce8`)
  are not yet decoded. This is the active consumer-audit lead for the
  `0x80000000`/bit0 pair.
- `[REPOSITORY]` `pINS+2912` is a byte store (`strb`), so only byte 0 at
  `client+9200` (bit 0) is forced to 1; the other bytes at
  `client+9200..9203` still come from the `pSettings` copy and are not set by
  this setter.

### 32.8 Integrity report for this append

- **Sources checked:** complete `all.md` through §31.7 (1,362 lines);
  `work/vcp_allocdpb_2701.asm`; `work/fn_2bd738530.asm`;
  `work/plugin2701_setdpb.asm` / `work/setdpb_annot.txt`;
  `work/calcrefnum_2701.asm` / `work/dis_calcrefnum_2701.asm`;
  `work/vcp_helper_7a870.asm`; 27.0.1 shared-cache A2S/symbol data via
  `work/dis_dsc_range.py`; decoded CFString objects at `0x2740115b0`
  (`"DPBPixelFormat"`), `0x2740115d0` (`"dpb"`), `0x1e9fcbf60`
  (`"NumberOfFrames"`), `0x1e9fcbf80` (`"AllocateRVRABuffers"`),
  `0x1eda0a4b8` (`"IOSurfaceProtectionOptions"`), and `0x1eda0a598`
  (`"IOSurfaceName"`).
- **Provenance:** all addresses, instruction sequences, key/type checks,
  arithmetic, and CF stub identities are `[REPOSITORY]` static analysis.
  The conclusion that `0x80000000` returns a non-null empty array and passes
  the plugin count check is `[INFERENCE]` contingent on the still-undecoded
  pre-loop helpers; no live test occurred.
- **Corrections/refinements:** (1) resolved the §31.5 unknown second key
  conversion to `CFBooleanGetValue` (shift strictly 0/1); (2) the
  `0x80000001` candidate in §31.5 is invalid (expected count 2 vs actual 0,
  returns `-2004`); (3) the revised candidate is `0x80000000` with
  `AllocateRVRABuffers=true`; (4) the second allocation pass in
  `_VCPCompressionAllocateDPB` is not codec-dependent because `w27` is
  cleared at `0x22a632960` before the first loop; `AllocateRVRABuffers=true`
  doubles the positive count for all codecs; (5) `0x80000000 - 1 =
  0x7fffffff` is positive and clamps to `16` in
  `AVE_Work_Enc_CalcRefNum`, so the shortcut does not deliver a negative
  `w25`.
- **Not upgraded / remaining proof:** `0x22a67a870` exact value classification
  and the return conditions of `0x22a6de01c`, `0x22a6de738`,
  `0x22a6dd37c`, and `0x22a6dd990` are still being decoded; no controlled KRW,
  KASLR leak, SPTM bypass, or jailbreak exists, and no phone/control-server
  state was touched.

## 33. Exact path-selector globals, `0x22a6dd990` behavior, static pre-loop proof, and `client+7992` bit-18 lead — 2026-12-19

This section records the post-§32 static work only. No phone or
control-server contact occurred, and no target-device runtime validation is
claimed.

### 33.1 Path-selector globals and lazy hardware-version initialization

- `[REPOSITORY]` The bytes at `0x270316000+40` (legacy dispatch predicate) and
  `0x270316000+48` (CVPixelBuffer path selector) start as `0`, not `-1`.
  `0x22a6a7bf8` writes `global+449` (`hw.model` flag), `global+480`
  (`MGCopyAnswer` iPad flag), `global+504` (bit 1 set), `global+508`
  (hardware version), and `global+516` (platform family). It does **not**
  write `global+40` or `global+48`.
- `[REPOSITORY]` `0x22a6d66ac` and `0x22a6d6714` both ensure
  `_dispatch_once_f(&global+496, 0, 0x22a6a7bf8)` when the once predicate is
  not yet set, then store `(version != 255 && version > 12)` into
  `global+48` (the first helper) or `0x26d1d07a0` (the second helper).
- `[REPOSITORY]` `0x22a6a7bf8` parses `IODeviceTree:/arm-io` property
  `"compatible"`: `arm-io,t8122` yields hardware version `15`;
  `arm-io,t8130` yields version `12`.
- `[REPOSITORY]` `_VCPCompressionAllocateDPB` tail at
  `0x22a632b28..0x22a632b3c`: loads `x0 = global+40`, loads
  `x1 = block 0x27400ea48`, calls dispatch stub `0x2300d60b0`, then branches
  back to `0x22a63264c` to re-read `global+48`.
- `[REPOSITORY]` Path selection at `0x22a63264c..0x22a632730`:
  - if `global+48` bit 0 is set, `w19 = 1` (CVPixelBuffer path);
  - otherwise `w19 = 1` only when `version >= 13`,
    `(AllocateRVRABuffers & 0xff) == 0`, and `version != 255`; all other
    cases set `w19 = 0` (IOSurface path).
- `[INFERENCE]` For the expected A17 Pro target (`arm-io,t8122` → version 15),
  the lazy initializer yields `global+48 = 1`, hence `w19 = 1`. This is not
  runtime-validated: the local D84AP DeviceTree sample contains
  `arm-io,t8130` (version 12), and a target runtime resolving to version 12
  would produce `w19 = 0`. In that fallback case the `version>=13` branch
  also fails, and with `AllocateRVRABuffers=true` the legacy condition's
  `(AllocateRVRABuffers & 0xff) == 0` check fails as well, forcing the
  IOSurface path. The first pSettings copy confirms the relevant mapping
  used elsewhere (`pINS+1704 → pSettings+1016 → client+7992`).

### 33.2 `0x22a6dd990` CVPixelBuffer attributes dictionary behavior

- `[REPOSITORY]` Full disassembly: `work/vcp_helper_dd990_full.asm`.
- The helper allocates four mutable CFDictionary objects and one mutable
  CFArray; after creation it checks the outer dictionary, nested dictionary,
  plane-0 dictionary, and array for non-null. It returns the outer dictionary
  when successful; otherwise it releases the allocated objects and returns
  NULL. On the outer dictionary, the optional protection-options CFNumber is
  attached only when the incoming slot (`[sp+80]`) is nonzero.
- `[REPOSITORY]` For hardware version 15 and codec `hvc1`, it takes the
  `<18` branch (`w28=4`, `w13=4`, `w24=0`, `w25=0`), computes
  `max(0, minWidth - alignedW)` and `max(0, 64 - alignedH)` (both zero once
  aligned dimensions are at least `160×64`), adds the plane dictionaries,
  the plane array, and `IOSurfaceProperties`, and returns the outer
  dictionary absent CF allocation failure.
- On target version 15 + `hvc1` with aligned dimensions at least `160×64`,
  there are no extended-pixel edge entries. The exact CF allocation-failure
  cleanup order is in `work/vcp_helper_dd990_full.asm`; no attacker-controlled
  CF object failure was modeled here.

### 33.3 `0x22a6dd37c` DPBPixelFormat mapping for version ≥ 13

- `[REPOSITORY]` Corrected and rerun emulator output is in
  `work/dd37c_map.txt`; full helper disassembly is
  `work/vcp_helper_dd37c_full.asm`.
- For hardware version ≥ 13 (including the expected target version 15):
  - `420f` (`0x34323066`) → `0x26386630`
  - `420v` (`0x34323076`) → `0x26387630`
  - `444f` (`0x34343466`) → `0x26386634`
  - `444v` (`0x34343476`) → `0x26387634`
  - `L008` (`0x4c303038`) → `0x264c3038`
  - `L010` (`0x4c303130`) and `hdis` (`0x68646973`) → `0x264c3130`
  - `x420` (`0x78343230`) → `0x26787630`
  - `x444` (`0x78343434`) → `0x26787634`
  - `xf20` (`0x78663230`) → `0x26786630`
  - `xf44` (`0x78663434`) → `0x26786634`
  - recognized suffixed forms (`&8f0`, `&8f4`, `&8v0`, `&8v4`, `&L08`,
    `&L10`, `&xf0`, `&xf4`, `&xv0`, `&xv4`) self-map; recognized prefix
    forms (`-`, `/`, `|`, `&` variants in `work/dd37c_map.txt`) collapse to
    the corresponding base constants.
  - Unlisted values return `0`.

### 33.4 Static pre-loop success chain for the `0x80000000` candidate

- `[INFERENCE]` Collecting the decoded static pieces for the expected target
  version 15 and `hvc1`:
  1. `IODeviceTree:/arm-io "compatible" = arm-io,t8122` → hardware version 15;
  2. `version != 255 && version > 12` → `global+48 = 1` → `w19 = 1`;
  3. `hvc1` clamps/aligned dimensions to at least `160×64` and the plane
     helper succeeds for those dimensions;
  4. raw `DPBPixelFormat = 0x34323076` (`420v`) maps via `0x22a6dd37c` to
     nonzero `0x26387630`;
  5. `0x22a6dd990` returns a non-null attributes dictionary;
  6. execution reaches `CFArrayCreateMutable` at `0x22a632958`.
- `[REPOSITORY]` For the negative-count candidate:
  - `NumberOfFrames = 0x80000000` is signed `< 1`, so both allocation loops
    are skipped.
  - `w27` is cleared before the first pass at `0x22a632960`; therefore
    `AllocateRVRABuffers = true` causes exactly one extra trip through the
    second-pass gate at `0x22a632a70` before stopping, and that pass also
    skips allocations.
  - The function then returns the non-null empty CFArray.
- `[REPOSITORY]` Plugin count check accepts exactly `0x80000000` with
  `AllocateRVRABuffers=true`: `w9 = 0x80000000 << 1 = 0` (32-bit) matches
  the empty array count `0`; it writes byte `1` at `pINS+2912` (bit 0 of
  `client+9200`) and dword `0x80000000` at `pINS+2916` (`client+9204`),
  then skips its element loop on signed `w8 < 1`.
- `[INFERENCE]` The chain above is static and conditional on the runtime
  hardware version resolving to 15 and on no CF allocation failure. It is
  **not** a runtime validation of the candidate.

### 33.5 New `client+7992` bit-18 lead

- `[REPOSITORY]` `AVE_Prop_HEVC_SetDPBRequirements` (`work/plugin2701_setdpb.asm`,
  `work/setdpb_annot.txt`) clears bit 18 of `pINS+1704` and conditionally
  sets it from `AllocateRVRABuffers`; through the first `pSettings` chunk,
  `pINS+1704 → pSettings+1016 → client+7992`.
- `[REPOSITORY]` Loads from `client+7992` occur at:
  `0xfffffff0085c78f4`, `0xfffffff0085c7944`, `0xfffffff0085c79bc`,
  `0xfffffff0085ef450`, `0xfffffff008648280`,
  `0xfffffff0086e2974`, `0xfffffff008707cf8`,
  `0xfffffff0087083bc`, `0xfffffff008709024`, and
  `0xfffffff0087090c0`.
- `[REPOSITORY]` The corresponding writes/stores at some of those sites are
  in `0xfffffff0085ef458`, `0xfffffff008648288`,
  `0xfffffff008707d00`, `0xfffffff008707d40`,
  `0xfffffff008707d80`, and `0xfffffff0087083c8`.
- `[REPOSITORY]` These are 64-bit loads/stores, not yet demonstrated to test
  bit 18 specifically. Whether bit 18 of `client+7992` gives a new
  controlled-write/read side effect is unresolved and is the active
  `AllocateRVRABuffers` lead.

### 33.6 `client+9204` consumer audit status

- `[REPOSITORY]` Literal `ldr ..., [client+9204]` loads occur at:
  - `0xfffffff00857cb28`
  - `0xfffffff0085ef54c`
  - `0xfffffff008647878`
  - `0xfffffff0086e3ec0`
  - `0xfffffff008708860`
  - `0xfffffff008708954`
  - `0xfffffff008708b90`
  - `0xfffffff00871c8b4`
- `[REPOSITORY]` Additional address-computation/store sites relating to the
  `9200` pair appear at `0xfffffff008708820` and `0xfffffff008708944`
  (feeding the nearby loads). Earlier notes also flagged `0x8708820` and
  `0x8708944`; these are the same `client+9200`-offset address-setup
  instructions and should not be counted as separate `client+9204` loads.
- `[REPOSITORY]` Decoded uses so far:
  - `AVE_Work_Enc_CalcRefNum` shortcut at `0xfffffff00870887c`:
    `[client+8828]==1`, bit 0 of `[client+9200]` set, `[client+9204]!=0`;
    computes `[client+9204]-1` and applies the signed clamp `>=16 → 16`.
    For `0x80000000`, the result is `0x7fffffff → 16`, not negative.
  - `AVE_Work_Enc_CalcRefNum_Ext` at `0xfffffff008708538`: on the
    `client+9204` path it calls `AVE_DRC::calcRefNum(bit0([client+9200]),
    [client+9204], maxDPB, bit1([client+8280]))`; earlier decode of that
    helper returned only `1..9`.
  - The unsymbolicated function at `0xfffffff008708a30` loads
    `[x28+9204]` at `0xfffffff008708b90` when bit 0 of `[x23+2156]` is set,
    stores the value at `[sp+124]` (`0xfffffff008708b9c`), and later calls
    `CalcRefNum` at `0xfffffff008708ce8`; its subsequent uses remain
    unresolved.
- `[REPOSITORY]/[INFERENCE]` `[client+8828]` controllability and whether it
  can equal `1` with otherwise valid client properties remain unresolved.
  `[client+8828]` receives the `pSettings+5556..6263` copy from
  `pINS+2436`; the plugin field-to-value path has not been fully traced.
- `[REPOSITORY]` For the plugin's count validation, the only accepted
  negative 32-bit `client+9204` value is `0x80000000` with
  `AllocateRVRABuffers=true`. `0x80000001` is rejected (`0 != 2`). No other
  negative value can match the empty CFArray count under the shift-1 check,
  and shift 0 cannot accept a negative count.

### 33.7 IOSurface fallback and remaining audit

- `[REPOSITORY]` `0x22a6de01c` is invoked only on the IOSurface fallback
  after CVPixelBuffer preflight fails. `0x22a6de738` is called only after
  `0x22a6de01c` returns `0`. The classifier `0x22a67a870` is called on raw
  `DPBPixelFormat` at `0x22a632730`; its result (`8`/`10`/`0` partition per
  `work/vcp_helper_7a870.asm`) is passed only to `0x22a6de738` as its third
  argument, not to `0x22a6dd990`. `0x22a6dd990` receives the optional
  protection-options slot `x3=[sp+80]`.
- `[REPOSITORY]` `0x22a6de01c` success/return conditions and
  `0x22a6de738` dictionary construction are not yet fully decoded. This
  fallback matters only if target runtime resolves to `w19=0` (for example
  version 12 / `arm-io,t8130`) or the CVPixelBuffer preflight fails.
- `[REPOSITORY]` Still-unresolved §31 audit sites: `Cfg+80+48*i`,
  `client+8888+48*i`, both `CalcRefNum_Ext` copies,
  `AVE_PSGen::Init` branches after `0x8687ac0`, `[client+14176]`, and
  `vps_extension`.

### 33.8 Integrity report for this append

- **Sources checked:** complete `all.md` through §32 (1,644 lines, SHA-256
  `27ce56d9c77edf9ede84355a8c2159e550ccb9139e1c48ea1fad53bcdbed54e4`, unchanged
  before this append); `work/vcp_allocdpb_2701.asm`;
  `work/vcp_helper_dd990_full.asm`; `work/vcp_helper_dd37c_full.asm`;
  `work/dd37c_map.txt`; `work/global_init_22a6a7bf8.asm`;
  `work/vcp_helper_7a870.asm`; `work/plugin2701_setdpb.asm`;
  `work/setdpb_annot.txt`; `work/calcrefnum_2701.asm`;
  `work/dis_calcrefnum_2701.asm`; `work/ave2_text_exec_2701_fixed.asm`;
  and decoded 27.0.1 shared-cache blocks/strings.
- **Provenance:** all instruction addresses, global offsets, mappings,
  load/store sites, and CF helper behavior are `[REPOSITORY]` static
  analysis. The target A17 version-15 pre-loop chain is `[INFERENCE]` and
  remains unvalidated on the phone. No live contact occurred.
- **Corrections/refinements:** (1) `global+40` and `global+48` start at `0`,
  not `-1`; `0x22a6a7bf8` writes `+449/+480/+504/+508/+516`, not
  `+40/+48`; (2) the dispatch-once tail at `0x22a632b28` calls
  `0x2300d60b0(&global+40, 0x27400ea48)` and re-reads `global+48` at
  `0x22a63264c`; (3) target version-15 + `hvc1` yields a non-null
  CVPixelBuffer attributes dictionary from `0x22a6dd990` absent CF
  allocation failure; (4) `client+7992` loads are 64-bit and not yet tied
  to a bit-18 test; (5) the extra `9204` leads `0x8708820`/`0x8708944` are
  offset-setup instructions, while the actual literal loads are the eight
  sites listed in §33.6; (6) `[client+9204]` remains limited to the single
  accepted negative value `0x80000000`, which `CalcRefNum` clamps to `16`.
- **Not upgraded / remaining proof:** no controlled KRW, KASLR leak, SPTM
  bypass, or jailbreak exists. The `0x22a6de01c`/`0x22a6de738` fallback,
  `0x22a6dd37c`/`0x22a6dd990` runtime invocation, `client+7992` consumers,
  remaining `client+9204` consumers, `[client+8828]` controllability, and
  the §31 audit sites remain unresolved. Any concrete live test still
  requires stating the exact target, prerequisites, and expected effect,
  then obtaining explicit confirmation before contacting the phone or
  control server.

## 34. Live syslog root-cause of `-17691`, kernel DPB range rejection, and positive controls — 2026-12-19

### 34.1 Recovery checkpoint and scope

- Before this append, complete `all.md` was re-read through §33.8:
  1,872 lines, 112,297 bytes, SHA-256
  `c7b8493f61d8f05e6e0a494c9a4f185b1e9a6dd40ca4b8ad1adfc811ddeec7be`.
  Sections §§0–33 were preserved unchanged.
- This section records live **[DEVICE]** work explicitly authorized by the
  user on the physical `iPhone16,2` / iOS 27.0.1 `24A446` target, plus
  **[REPOSITORY]** disassembly cross-checks. No controlled KRW, KASLR leak,
  SPTM bypass, or jailbreak is claimed.

### 34.2 Syslog capture setup and netmuxd repair

- **[DEVICE]** Two `netmuxd` processes were previously listening on the same
  `/run/user/1000/0x1break-installer/netmuxd.sock`, which caused empty `usbmux
  list` results. Both processes were stopped and one was restarted as PID
  `282949`:
  `netmuxd-v0.4.4-x86_64 --plist-storage /var/lib/lockdown --socket-path
  /run/user/1000/0x1break-installer/netmuxd.sock --upstream-usbmuxd
  /run/user/1000/0x1break-installer/no-usbmuxd.sock`.
- **[DEVICE]** `pymobiledevice3 usbmux list --usbmux
  /run/user/1000/0x1break-installer/netmuxd.sock` then returned the target:
  `iPhone16,2`, `27.0.1`, `24A446`, UDID
  `<DEVICE_UDID>`.
- **[DEVICE]** `pymobiledevice3 syslog live --usbmux ... --udid ... --out ...`
  captured device syslog successfully while the control server ran scripts.
  The unfiltered stage2b capture is
  `work/live_test_20261219/syslog_candidate2.jsonl` (1,853,795 bytes; despite
  the extension, the default `--out` format is line-based text, not JSON).
  The filtered positive-control capture is
  `work/live_test_20261219/syslog_positive_controls.log` (905 lines,
  162,042 bytes, SHA-256
  `eb5d51b3b64a00c411d92539e14fb7e46adbca0a60f368e3d8774905f28cb7e1`).

### 34.3 Stage2b live reproduction of `-17691`

- **[DEVICE]** The exact candidate script `stage2_dpb_encode.txt` (13 lines)
  was re-run at 19:10:29 with syslog capture. `vt.create vt0 1280 720 hevc`,
  `ProfileLevel=HEVC_Main_4_0`, `EncoderUsage=1`, and
  `DPBRequirements=dict:NumberOfFrames=0x80000000,AllocateRVRABuffers=true,DPBPixelFormat=0x34323076`
  all succeeded. At line 7, `vt.encode vt0 1` returned
  `status=-17691 flags=0x0`, aborting the script at 7/13 lines. Log:
  `work/live_test_20261219/stage2b_dpb_encode.log` (SHA-256
  `5504aa795a4caf1c9b25667d2160e03c8463e2efef9922dec32d5ce2f1a64124`).
- **[DEVICE]** Because the script aborted before lines 8–13, `vt0` remained
  in the app. A follow-up `state_check_cleanup` script listed `vt0`,
  invalidated and released it, and listed `(none)`. Device status remained
  responsive (`busy=0`, `running=-`), with no panic observed.

### 34.4 Exact syslog chain and underlying AVE error

Relevant `[DEVICE]` syslog lines from the failed 19:10:29 run (abridged only
where marked):

```text
videocodecd{ave.videoencoder}: AVE_Plugin_HEVC_PrepareToEncodeFrames Enter 0x7b9a240000 0
videocodecd{ave.videoencoder}: AVE_Session_HEVC_Prepare Enter 0x7b9a240020
videocodecd{ave.videoencoder}: AVE_UC_Prepare:327 ret == 0 | fail to prepare 0x9acb ... -1001
videocodecd{ave.videoencoder}: AVE_DAL::UCPrepare:792 ret == 0 | fail to prepare 0x7ba31ae300 2240 ... -1001
kernel{AppleAVE2}: AVE_Client_CheckCommonInfo:772 2 <= pInfo->VideoParamsDriver.userDPBnumFrames && pInfo->VideoParamsDriver.userDPBnumFrames <= (((16) > (16) ? (16) : (16)) + 1) | user DPB number is out of range ... 2240 1 -2147483648 [2 17]
kernel{AppleAVE2}: AVE_Client_CheckInfo:995 ret == 0 | video common info is not correct ... 2240 1
kernel{AppleAVE2}: AVE_Client_Verify:1036 ret == 0 | initial info is wrong ... 1 -1001
kernel{AppleAVE2}: AVE_Client_Prepare:2594 ret == 0 | failed to configure client ... 2240 ... -1001
kernel{AppleAVE2}: AppleAVE2UserClient::IO_Prepare Exit ... 0xe00002c2 -1001
videocodecd{ave.videoencoder}: AVE_USL_Drv_Prepare:677 ret == 0 | failed to prepare ... -1001
videocodecd{ave.videoencoder}: AVE_Session_HEVC_Prepare:8598 err == noErr | fail to prepare ... 2240
videocodecd{ave.videoencoder}: AVE_Session_HEVC_Prepare Exit 0x7b9a240020 -1000
videocodecd{ave.videoencoder}: AVE_Plugin_HEVC_PrepareToEncodeFrames:675 ret == 0 | fail to prepare HEVC ... -1000
videocodecd{ave.videoencoder}: AVE_Plugin_HEVC_PrepareToEncodeFrames Exit 0x7b9a240000 2240 748 -1000 -17691
```

- **[DEVICE]** The failure is in **Prepare**, not EncodeFrame/Process:
  `VTCompressionSessionEncodeFrameWithOutputHandler` synchronously triggered
  `AVE_Plugin_HEVC_PrepareToEncodeFrames` -> `AVE_Session_HEVC_Prepare` ->
  `AVE_USL_Drv_Prepare` -> `AVE_DAL::UCPrepare` -> kernel
  `AppleAVE2UserClient::IO_Prepare`.
- **[DEVICE]** The underlying kernel AVE return is `-1001`, coming from
  `AVE_Client_CheckCommonInfo:772` because the passed
  `VideoParamsDriver.userDPBnumFrames` is `-2147483648`
  (`0x80000000`), outside the logged `[2,17]` range. The failure propagates
  through `AVE_Client_Verify`/`AVE_Client_Prepare` to userspace as AVE
  `-1001`, then `-1000` at the session layer, which `AVE_RetCode2OSStatus`
  maps through its unknown-code fallback to OSStatus `-17691`.
- **[DEVICE]/[INFERENCE]** Therefore the live `-17691` stage2 result is not
  evidence of an external-surface validation failure (`-1019`) or a
  memory-safety effect. The plugin's `SetDPBRequirements` acceptance of
  `0x80000000` is overridden by the kernel's common-info check before the
  client can be prepared; the userspace `_VCPCompressionAllocateDPB` call
  had already produced the empty array during property setting, but the
  kernel rejected the settings.

### 34.5 Kernel `AVE_Client_CheckCommonInfo` disassembly cross-check

- **[REPOSITORY]** `AVE_Client_CheckCommonInfo`
  (`0xfffffff0085dcf00`, signature
  `(AVE_Client *, bool, AVE_SessionSettings_UserKernel_Data *)`) contains
  the check at:
  - `0x85dcf6c`: `ldr w8,[x21,#5660]` (settings `Usage` =
    `client+8828`), `cmp w8,#1`, `b.ne 0x85dcf98` — when `Usage != 1`, it
    skips the DPB-count check entirely.
  - `0x85dcf78..0x85dcf84`: with `Usage == 1`, forms
    `x21+6032` (`client+9200`/`pSettings+6032`) and tests bit 0 of the byte;
    if clear, skips the range check.
  - `0x85dcf88`: `ldr w9,[x21,#6036]` (`client+9204`/`NumberOfFrames`),
    then `0x85dcf8c`: `sub w9,w9,#2`; `0x85dcf90`: `cmp w9,#16`;
    `0x85dcf94`: `b.hs 0x85dd394`. Unsigned `(value - 2) < 16` accepts
    exactly values `2..17`; `0x80000000 - 2 = 0x7ffffffe` is rejected.
  - The rejection path at `0x85dd394` logs line 772 with the minimum `2`,
    maximum `17`, and the loaded value; the function's common failure
    epilogue at `0x85dd584` returns `-1001`.
- **[REPOSITORY]** This matches the live log exactly and explains why
  `vt.get DPBRequirements` returned an empty array while the kernel still
  rejected `NumberOfFrames=0x80000000`.

### 34.6 Positive-control live encodes and harness caveat

- **[DEVICE]** `positive_controls.txt` (20 lines) was run under the filtered
  syslog capture after confirming `vt.list` was `(none)`:
  - **Control A (no `DPBRequirements`)**: create 1280×720 HEVC,
    `ProfileLevel=HEVC_Main_4_0`, `EncoderUsage=1`, `encode 2`.
    `encode[0]` and `encode[1]` returned `status=0 flags=0x1`; `complete`
    returned `status=0`; `invalidate`/`release` succeeded.
  - **Control B (`DPBRequirements=dict:NumberOfFrames=2,AllocateRVRABuffers=false,DPBPixelFormat=0x34323076`)**:
    `vt.set` succeeded; `vt.get DPBRequirements` returned a two-element
    array `(290, 542)` (two IOSurface IDs); `encode 2` returned `status=0
    flags=0x1`; `complete` returned `status=0`; cleanup succeeded.
- **[DEVICE]** Syslog for Control B shows kernel
  `DPBAllocateRVRABuffers 0`, `DPBNumberOfFrames 2`, and
  `AVE_Session_HEVC_Prepare Exit ... 0`; its Prepare path passed the
  `AVE_Client_CheckCommonInfo` check that rejected `0x80000000`. Control A
  also passed Prepare (exit 0) without any DPB properties.
- **[DEVICE][Correction]** Both controls subsequently failed asynchronously
  in kernel frame processing with AVE `-1015`:
  `AVE_Client_Enc_Check_Process:121 ... either QP map or slice QP has to be
  set`, then `AVE_Client_Process:3033 ... wrong UCInfo -1015`,
  `AppleAVE2UserClient::IO_Process Exit ... -1015`, and plugin
  `AVE_Plugin_HEVC_EncodeFrame Exit ... -1000 -17691`. The encode helper's
  callback ignores callback status, and the API's `status=0` only means the
  frame was queued, not that an output frame was produced. For Prepare-path
  validation this is sufficient; full output-path tests need a valid slice
  QP or QP map.

### 34.7 Corrected conclusions and next leads

- **[DEVICE]/[REPOSITORY] Falsified path:** The §32.6/§33.4 candidate
  `NumberOfFrames=0x80000000`, `AllocateRVRABuffers=true`, `Usage=1` cannot
  pass kernel `AVE_Client_CheckCommonInfo`; it aborts in Prepare with AVE
  `-1001` -> plugin `-1000` -> `-17691`. It does not demonstrate or reach a
  controlled kernel read/write.
- **[REPOSITORY] New lead (not yet live-tested):** The DPB range check is
  guarded by `Usage == 1` at `0x85dcf6c`. If a permitted HEVC/AVC usage
  value other than 1 (for example 0, 20, or 37 subject to setter behavior)
  can be set while retaining `client+9200` bit 0 and
  `client+9204=0x80000000`, this specific check is skipped. Whether other
  `CheckCommonInfo` checks, `Usage != 1` semantics, surface creation, or the
  `CalcRefNum`/`PSGen::Init` consumers then accept the negative count is an
  open **[INFERENCE]** and the immediate next live/static target.
- **[DEVICE] Harness limitation:** The current encode helper discards the
  asynchronous callback status. To detect real frame-processing success or
  failure, the handler needs to record the callback status (or a valid slice
  QP/QP map must be configured so Process passes).

### 34.8 Integrity report for this append

- **Sources checked:** complete `all.md` through §33.8 (1,872 lines, SHA-256
  `c7b8493f61d8f05e6e0a494c9a4f185b1e9a6dd40ca4b8ad1adfc811ddeec7be`,
  unchanged before this append); `work/live_test_20261219/` scripts and logs
  (`stage2_dpb_encode.txt`, `stage2b_dpb_encode.log`,
  `state_check_cleanup.txt/.log`, `positive_controls.txt/.log`,
  `syslog_candidate2.jsonl`, `syslog_positive_controls.log`);
  `work/ave2_text_exec_2701_fixed.asm` around
  `AVE_Client_CheckCommonInfo` (`0xfffffff0085dcf00`, including the
  `0x85dcf6c..0x85dcf94` guard and `0x85dd394`/`0x85dd584` failure paths);
  and live control-server `info`/`status` outputs.
- **Provenance:** syslog excerpts, control results, DPB array IDs, OSStatus
  values, the `-1001`/`-1000`/`-17691` chain, and device responsiveness are
  **[DEVICE]** receipts. The `AVE_Client_CheckCommonInfo` instruction
  addresses, guard conditions, range arithmetic, and `-1001` epilogue are
  **[REPOSITORY]** static disassembly. The conclusion that the candidate is
  rejected at Prepare and does not reach a memory-safety primitive is
  supported jointly by **[DEVICE]** and **[REPOSITORY]**. The unguarded
  `Usage != 1` bypass idea remains **[INFERENCE]** and was not tested in this
  section.
- **Corrections/refinements:** (1) the live `-17691` is resolved to
  `AVE_Client_CheckCommonInfo` rejection of `userDPBnumFrames=0x80000000`,
  not an unmapped `-1019` surface-check result; (2) the encode API's
  `status=0` in the controls is queued-frame status, not successful frame
  encoding; kernel Process returns `-1015` because no slice QP/QP map is set;
  (3) `vt.get DPBRequirements` returns `(290,542)` for count 2 but empty for
  the rejected negative candidate, matching the allocator behavior.
- **Not upgraded / remaining proof:** no controlled KRW, KASLR leak, SPTM
  bypass, or jailbreak exists. The `Usage != 1` branch, full Process-path
  success, and all previously unresolved §31/§33 audit sites remain open.
  No panic occurred; no claim is made beyond the captured live logs.


## 35. Usage=0 bypasses kernel CheckCommonInfo live; Quality QP reaches Process — 2026-12-19

### 35.1 Scope and prior state

- This append records live **[DEVICE]** runs on the physical `iPhone16,2`
  iOS 27.0.1 `24A446` target and updated static reasoning. No controlled KRW,
  KASLR leak, SPTM bypass, or jailbreak is claimed.
- The prior §34 candidate used `EncoderUsage=1` and was rejected by
  `AVE_Client_CheckCommonInfo:772`.

### 35.2 Live `EncoderUsage=0` DPB-count bypass

- **[DEVICE]** Script `work/live_test_20261219/usage0_neg.txt` (12 lines) was
  run over the control server with live syslog capture to
  `work/live_test_20261219/syslog_usage0_neg.log` (2,471,519 bytes). Sequence:
  `vt.create vt0 1280 720 hevc`, `ProfileLevel=HEVC_Main_4_0`,
  `EncoderUsage=0`,
  `DPBRequirements=dict:NumberOfFrames=0x80000000,AllocateRVRABuffers=true,DPBPixelFormat=0x34323076`,
  `encode 1`, `complete`, `invalidate`, `release`.
- **[DEVICE]** All VT calls returned success (`encode[0] status=0 flags=0x1`,
  `complete status=0`). Syslog shows `AVE_Session_HEVC_Prepare Exit ... 0`,
  `AVE_Plugin_HEVC_PrepareToEncodeFrames Exit ... 0`, kernel
  `AVE_Drv::Process HeartBeat`, firmware `AppleAVE2FW-9013.45.2`, and at close
  kernel `ID: 3660 | Input: 1 0 Process: 1 0 Drop: 0 0 | I: 1 0 P: 0 0 B: 0 0`.
  No `AVE_Client_CheckCommonInfo` rejection, no `-1001`, no `-1015`, and no
  panic occurred.
- **[DEVICE]/[REPOSITORY]** This confirms the §34.7 inference for this run:
  with `Usage=0` (`settings+5660 != 1`), kernel `AVE_Client_CheckCommonInfo`
  skips the `2..17` DPB-count range check, so the plugin-accepted
  `client+9204=0x80000000` and `client+9200` bit 0 reach Prepare/Process.
  The process result is a queue/encode receipt, not proof of memory
  corruption; consumers of `client+9204` remain under audit.
- **[DEVICE]** The same syslog shows the plugin log line `EncoderUsage 0` and
  no kernel rejection. The run completed in 0.24 s.

### 35.3 Live `Quality=0` QP path with the negative DPB count

- **[DEVICE]** Script `work/live_test_20261219/usage0_quality0.txt` (15 lines)
  was run with syslog capture (`usage0_quality0.log`,
  `syslog_usage0_quality0.log`). It repeated the Usage=0 negative-count setup,
  then set `Quality=0` (`vt.set vt0 Quality 0` succeeded; `vt.get vt0 Quality`
  returned `0`), attempted `RCMode=3` (VT returned `-12900`, ignored), and
  encoded two frames.
- **[DEVICE]** Kernel close counters show
  `ID: 3670 | Input: 2 0 Process: 2 0 Drop: 0 0 | I: 1 0 P: 1 0 B: 0 0`; no
  `-1015` QP-map/slice-QP error and no panic occurred. The kernel plugin log
  records `Quality 1 0.000`, `DPBAllocateRVRABuffers 1`, `EncoderUsage 0`.
- **[DEVICE]/[INFERENCE]** Unlike Control A/B in §34.6 (which failed kernel
  Process with `-1015` when no Quality/QP was set), setting `Quality=0` caused
  frames to pass kernel Process under Usage=0. The callback status is not
  recorded by this build, so actual output-frame success is not claimed.

### 35.4 Harness and install status

- **[REPOSITORY]** `exploit/0x1break/main.m` was patched to (1) parse
  `float:` and `int:` scalar values in `vt.set`/dictionary values, and (2)
  count/record VT output-handler callback statuses and byte sizes in
  `LabVTSession` (logged at `vt.complete`). The rebuilt IPA is local-only
  `build/0x1Break-0.3.1.ipa`, 135,235 bytes, SHA-256
  `54ac00b39bc61ed88e96e7f23d52fedbe14efa9f30144dac5ff7f551efcbbf9e`.
- **[DEVICE]** Installing the rebuilt IPA failed before transfer: Splice CLI
  segfaulted (`exit -11`) with the default `ani.iloader.app` and
  `ani.jkcoxson.com` anisette servers, and `ani.stikstore.app` returned
  `DeveloperSession creation failed ... (-20970)`. The device continues to run
  the previous v0.3.1 build, so all §35 live runs used the prior build (no
  callback counters, no `float:` syntax). This install failure is unresolved
  and is not an exploit result.
- **[DEVICE]** The target and control server remained responsive; `status`
  returned `busy=0 running=-`.

### 35.5 Integrity report for this append

- **Sources checked:** `work/live_test_20261219/usage0_neg.txt/.log`,
  `syslog_usage0_neg.log`, `work/live_test_20261219/usage0_quality0.txt/.log`,
  `syslog_usage0_quality0.log`, `work/live_test_20261219/usage0_propcheck.txt/.log`,
  `exploit/0x1break/main.m` callback/float edits, and live control-server
  `status`/`info` output.
- **Provenance:** VT statuses, kernel/plugin syslog lines, device counters,
  absence of panic, and install failure messages are **[DEVICE]**. The
  `Usage!=1` guard at `AVE_Client_CheckCommonInfo` and `pSettings` mappings
  are **[REPOSITORY]** static analysis from §34. The conclusion that
  `client+9204=0x80000000` is accepted into Prepare/Process under Usage=0 is
  supported jointly by live syslog and static guard; no memory-safety effect
  is established yet.
- **Not upgraded / remaining proof:** no controlled KRW, KASLR leak, SPTM
  bypass, or jailbreak. The `client+9204` consumers, `client+7992` bit-18
  uses, and the rebuilt harness install remain open. Subagent static audits
  were launched for consumer tracing, Usage=0/Quality property routing, and
  DPB allocation/firmware copy behavior.

### 35.6 Follow-up live runs (2-frame repro, 8-frame, post-run crash check)

- **[DEVICE]** `work/live_test_20261219/repro_q0.log` (1386 bytes) records a
  fresh interactive-UI/VT repeat of the §35.3 candidate on the existing
  v0.3.1 build: `EncoderUsage=0`, `DPBRequirements` with
  `NumberOfFrames=0x80000000`, `AllocateRVRABuffers=true`,
  `DPBPixelFormat=0x34323076`, `Quality=0` accepted (`vt.get Quality = 0`),
  `RCMode=3` rejected by VT with `-12900`, two queued encodes
  (`status=0 flags=0x1`), `complete status=0`, invalidate/release OK.
  `work/live_test_20261219/syslog_repro_q0.log` (4,128,153 bytes) contains 55
  AVE/AppleAVE2 lines, including `AVE_Session_HEVC_Prepare Exit ... 0`,
  `Quality 1 0.000`, `DPBAllocateRVRABuffers 1`, `EncoderUsage 0`, and kernel
  close counters `ID: 3680 | Input: 2 0 Process: 2 0 Drop: 0 0 | I: 1 0
  P: 1 0 B: 0 0`, with no `-1015` and no panic.
- **[DEVICE]** `work/live_test_20261219/usage0_quality0_8f.txt` and
  `usage0_quality0_8f.log` record an 8-frame run with the same properties;
  all eight `encode` calls returned `status=0 flags=0x1`, `complete`
  returned `status=0`, `vt.get DPBRequirements` returned an empty array
  `(\n)`, and invalidate/release/list succeeded. Control server log offset
  reached 2940. `syslog_usage0_quality0_8f.log` (6,832,433 bytes) captured
  during this run contains **zero** AVE/AppleAVE2 lines (only unrelated
  system daemons), so kernel Process acceptance for the 8-frame run is not
  independently confirmed by that capture; the reliable evidence is the VT
  statuses, empty DPB array, and absence of a panic/crash report.
- **[DEVICE]** After the 8-frame and repro runs the app remained responsive
  (`status` repeated OK with `busy=0 running=- log_size=2940`) and
  `pymobiledevice3 crash ls` showed no new 0x1Break or panic report dated
  after the earlier 2026-12-19T10:59:37 panic; the newest `panic-full` entry
  remained `panic-full-2026-12-19-105937.0002.ips`.
- **[DEVICE]** The follow-up install of the locally rebuilt callback/float
  IPA was still not achieved; the target continues to run the old v0.3.1
  build (133,675-byte IPA, no callback counters, no `float:` syntax).
- **[INFERENCE]** The 8-frame run and 2-frame repro show the malformed
  `Usage=0`/`client+9204=0x80000000`/`Quality=0` state is repeatable without
  an immediate kernel panic, but they provide no evidence of a controlled
  read/write; `client+9204` and `client+7992` consumer analysis remains the
  gating step.

## 36. Rebuilt v0.3.1 install, `usage0_floatq` live output receipt, failed DPB follow-ups, and `client+9204` consumer audit — 2026-12-19

This section supersedes the install-failure statement at the end of §35.6.
It appends new receipts only and does not reinterpret §§0–35.

### 36.1 Rebuilt IPA installed and relaunched

- **[DEVICE]** The locally rebuilt callback/float v0.3.1 IPA was installed
  successfully using the single-threaded installer path:
  `python3 tools/0x1break-install.py --singlethread build/0x1Break-0.3.1.ipa`.
- **[DEVICE]** Installed artifact: `build/0x1Break-0.3.1.ipa`, 135,235 bytes,
  SHA-256 `54ac00b39bc61ed88e96e7f23d52fedbe14efa9f30144dac5ff7f551efcbbf9e`,
  version `0.3.1` (build 7), bundle `com.nottelling.israce.<TEAM_ID>`.
- **[DEVICE]** Relaunched with
  `python3 tools/0x1break-deploy.py --skip-install --host <DEVICE_IP>`;
  process pid 1381, version 0.3.1, control log offset 9942 before the
  follow-up tests. This build includes callback status/byte counters and
  `float:`/`int:` scalar property syntax.
- **[REPOSITORY]** The IPA and build outputs remain ignored/untracked.

### 36.2 Live `usage0_floatq` run on the new build

- **[DEVICE]** `work/live_test_20261219/usage0_floatq.txt` and
  `usage0_floatq.log` record a fresh session on the rebuilt build:
  `vt.create vt0 1280 720 hevc`, `ProfileLevel=HEVC_Main_4_0`,
  `EncoderUsage=0`, `DPBRequirements` with
  `NumberOfFrames=0x80000000,AllocateRVRABuffers=true,DPBPixelFormat=0x34323076`,
  and `Quality=float:0.5`; every set returned `ok`.
- **[DEVICE]** Two encodes returned `status=0 flags=0x1`. Callbacks reported
  `callback[0] status=0 sb=1 bytes=476` and
  `callback[1] status=0 sb=1 bytes=166`; `complete` reported
  `status=0 callbacks=2 ok=2 fail=0 last=0 bytes=166`. `vt.get
  DPBRequirements` returned an empty array `(\n)`. Invalidate and release
  succeeded. This is the first live receipt on the rebuilt harness of real
  output bytes (`sb=1`) under the malformed `Usage=0` /
  `client+9204=0x80000000` state with `Quality=0.5`; it proves accepted
  processing and output only, not memory corruption.
- **[DEVICE]** A rerun (`usage0_floatq_rerun.log`) produced identical
  callbacks (`476`, `166` bytes, `ok=2 fail=0`) and ended at control log
  offset 9942 with no new panic.
- **[DEVICE]** `syslog_usage0_floatq.log` (77,176 bytes) shows plugin/kernel
  acceptance lines: `Quality 1 0.500`, `DPBAllocateRVRABuffers 1`,
  `EncoderUsage 0`, `AVE_Session_HEVC_Prepare Exit ... 0`, kernel close
  counters `Input: 2 0 ... Process: 2 0 ... Drop: 0 0 | I: 1 0 P: 1 0 B: 0 0`,
  and no `-17691`, `-1015`, or panic. (The many `decode: bad range for ...`
  messages are the kernel's symbolic-log decoder, not fault reports.)

### 36.3 Failed DPB follow-ups (clean `-17691` rejection)

- **[DEVICE]** Four follow-up runs on the rebuilt build kept `EncoderUsage=0`,
  `ProfileLevel=HEVC_Main_4_0`, `Quality=float:0.5`, and varied
  `DPBRequirements`:
  - `dpb2_shift0`: `NumberOfFrames=2`, `AllocateRVRABuffers=false`;
  - `dpb20_shift0`: `NumberOfFrames=20`, `AllocateRVRABuffers=false`;
  - `dpb20_shift0_24f`: same as above with 24 queued encodes;
  - `dpb2_true`: `NumberOfFrames=2`, `AllocateRVRABuffers=true`.
- **[DEVICE]** In all four runs VT callbacks returned `status=-17691 sb=0
  bytes=0` (`complete ... ok=0 fail=N last=-17691 bytes=0`); invalidate and
  release still succeeded and the target did not panic.
- **[DEVICE]** Syslog for these runs (`syslog_dpb*.log`) shows kernel
  `AVE_CheckExternalInSurfaces:452 tmpNum == 0 || tmpNum >=
  psSInfoSet->sDPB.iaData[AVE_SIIdx_Num] | surface is not enough` followed by
  `AVE_MD_SVE::CreateExternalSurfaces:2065 ret == 0 | external surfaces are
  wrong` and `CreateExternalSurfaces:877 ret == 0`. The path is rejected
  before external-surface creation; no new crash report was generated.

### 36.4 Subagent quota failures (no results produced)

- **[DEVICE]/[CONVERSATION]** Two background subagents launched for the
  `client+9204` consumer audit (`ses_d7039fca6ffehaGjQ9O4bfJNOE`) and the
  DPB/Usage=0 follow-up audit (`ses_d7039fca5ffeMCCr3ZeOg0Ifw7`) both ended
  with `error: Free usage limit reached` and produced no findings.
  `work/ave_9204_audit/` contains only `show_asm.py`; `work/dpb_audit/` is
  empty. All analysis below is local static work.

### 36.5 `client+9204` consumer decode at `0xfffffff008708a30`

- **[REPOSITORY]** Canonical source: `work/ave2_text_exec_2701_fixed.asm`.
  Large unnamed function at `0xfffffff008708a30`, called from
  `AVE_MD_SVE::CalcSurfaceInfo` (`0xfffffff0086ea38c`, kind-1 branch at
  `0x86ea4d4`) with `x0=[this+32]`, `x1=[this+48]`, and
  `x2=[this+102400+1432]` (the surface-info-set output).
- **[REPOSITORY]** The function loads `[client+9204]` when bit0 of
  `[client+9200]` is set (`0xfffffff008708b88..0x708b90`), storing it at
  `[sp+124]` (`0x708b9c`). It writes fields `[out+216..800]`, including
  `[x19+256]`, `[x19+264]`, `[x19+268]`, and `[x19+688]`.
- **[REPOSITORY]** It passes `w2=[sp+124]` to the internal leaf helper
  `0xfffffff0085a8bb0` (inside `AVE_CalcBufSizeOfCodedData`) at `0x709078`;
  result stored at `[x19+264]`. The helper clamps to upper bound 17
  (`cmp w8,#17; csel w0,w8,#17,lt`) and for negative `w2` forces `w9=1`
  unless `w7==3 && w10==0`, then selects between 0 and
  `w8_arg + w0_arg` (where `w0_arg` can be `0x800`). Observable outputs are
  small (0/4/0x804/17), not an out-of-bounds value.
- **[REPOSITORY]** It passes `x2=w23=0x80000000` to the internal leaf helper
  `0xfffffff0085a9440` (inside `AVE_CalcBufSizeOfDPB`) at `0x7090f4`;
  result stored at `[x19+696]`. That helper derives its flag with
  `cmp w1,#1; ccmn w2,#1,#4,eq` (negative `w2` gives not-greater), then
  selects between constant `2` and `w4+w0`; again bounded small values, not
  an arbitrary write.
- **[REPOSITORY]** `0x708a30` also calls the main `AVE_CalcBufSizeOfDPB` at
  `0x85a8c48` (`0x7090b8`, result `[x19+268]`) and other size helpers;
  `client+9204` is not passed there.
- **[INFERENCE]** No consumer in this function turns the accepted
  `client+9204=0x80000000` into a negative or oversized length that reaches
  an allocation/copy. Remaining literal `[client+9204]` consumers to audit:
  `0xfffffff00857cb28`, `0xfffffff0085ef54c`, `0xfffffff008647878`,
  `0xfffffff0086e3ec0`, `0xfffffff008708860`, `0xfffffff008708954`,
  `0xfffffff008708b90`, `0xfffffff00871c8b4`.

### 36.6 Initial MCTF/LRME setter and kernel-check observations (static only)

- **[REPOSITORY]** The 27.0.1 HEVC property setters
  `AVE_Prop_HEVC_SetLRMERSPassNum` (`0x2bd72d104`),
  `SetMCTFEdgeCount` (`0x2bd72d884`), `SetMCTFEdgeThresh` (`0x2bd72e004`),
  `SetMCTFMaxNextRefNum` (`0x2bd72fdd0`), and `SetMCTFRampUpFrameNum`
  (`0x2bd730550`) all parse a CFNumber as a signed int, reject values with
  bit31 set (`tbnz w8,#31` → `-1001`), and only then store to `pINS`
  (e.g. `LRMERSPassNum` → `pINS+2076`, `MCTFEdgeCount` → `pINS+2428`).
- **[REPOSITORY]** The corresponding 27.2 kernel checks are present as
  `AVE_Client_CheckMCTFInfo` (`0xfffffff0086118cc`) and
  `AVE_Client_CheckLRMEInfo` (`0xfffffff008612450`); new static
  disassemblies are in `work/checkmctf_272.asm` and
  `work/checklrme_272.asm`. These checks and the related 27.2 changes are
  comparison material only; they are not yet tied to a confirmed 27.0.1
  vulnerability or exploit primitive.

### 36.7 Integrity report for this append

- **Sources checked:** `work/live_test_20261219/usage0_floatq.txt/.log`,
  `usage0_floatq_rerun.log`, `syslog_usage0_floatq.log`; the four
  `dpb*.txt/.log` and `syslog_dpb*.log` captures; `work/ave_9204_audit/`;
  `work/ave2_text_exec_2701_fixed.asm`; `work/plugin2701_full.asm`;
  `work/checkmctf_272.asm`; `work/checklrme_272.asm`; live install/relaunch
  output.
- **Provenance:** install success, pid/version/log offset, VT callback
  statuses/byte counts, `-17691` kernel error lines, and absence of panic are
  **[DEVICE]**. Leaf-helper bounds, `client+9204` use sites, and setter/kernel
  check disassembly are **[REPOSITORY]**. The no-exploit conclusion is
  **[INFERENCE]**.
- **Not upgraded / remaining proof:** no controlled KRW, KASLR leak, SPTM
  bypass, or jailbreak. Real output frames under malformed `Usage=0` state do
  not establish memory corruption. The `0x708a30` result does not rule out
  memory-safety misuse in the remaining `client+9204` consumers or in
  allocation/firmware-copy paths; those audits remain open.

## 37. Offline `zsign` signing and `pymobiledevice3` install method for v0.3.2 (build 8) — 2026-12-19

### 37.1 Why this path replaced Splice login

- **[REPOSITORY / DEVICE]** Splice's authenticated install path was not usable today. The trace in `work/install_032_trace.log` shows the anisette headers were obtained, but Apple's first auth POST returned an HTTP 503 HTML page; `Plist.fromXml` returned null and Splice crashed at `0x24558d` (`AppleAccount.login+0xb00`, null deref). Other anisette endpoints failed earlier inside Splice's HTTP client. This is an external Apple-auth failure plus a Splice crash bug, not a certificate or profile failure.
- **[REPOSITORY / DEVICE]** The device already held a valid provisioning profile for the installed bundle ID, and the local Splice state already held the matching signing certificate and private key. That avoids any Apple login, anisette, or 2FA step.
- **[CONVERSATION / REPOSITORY]** Earlier notes in this file described Splice installs as the normal route. The route below is the one that actually completed install of the local v0.3.2 build on 2026-12-19; Splice's login/install path remains blocked while Apple returns the 503 response.

### 37.2 Dump the installed provisioning profiles (device)

Used the already-running netmuxd socket and installed `pymobiledevice3`:

```sh
cd ~/27.0.1-jb
PY=$HOME/.cache/israce-installer/pymobiledevice3-venv/bin/pymobiledevice3
DM=/run/user/1000/0x1break-installer/netmuxd.sock
UD=<DEVICE_UDID>

rm -rf work/provision_dump
mkdir -p work/provision_dump
"$PY" provision dump work/provision_dump --usbmux "$DM" --udid "$UD"
```

- **[DEVICE]** `pymobiledevice3 provision dump` downloaded the installed profiles to `work/provision_dump/*.mobileprovision`.
- **[REPOSITORY]** The profile needed here is
  `work/provision_dump/<PROFILE_UUID>.mobileprovision`:
  - Name: `iOS Team Provisioning Profile: com.nottelling.israce.<TEAM_ID>`
  - UUID: `<PROFILE_UUID>`
  - TeamIdentifier: `<TEAM_ID>`
  - ExpirationDate: `2026-12-26T19:29:03Z`
  - Application identifier entitlement: `<TEAM_ID>.com.nottelling.israce.<TEAM_ID>`
  - ProvisionedDevices includes `<DEVICE_UDID>`
  - Entitlements include `get-task-allow: true`, `com.apple.security.application-groups = [group.com.nottelling.israce.<TEAM_ID>]`, and `keychain-access-groups = [<TEAM_ID>.*]`.
- **[INFERENCE]** Do not trust `state.json`'s cached profile metadata (`<CACHED_TEAM_ID>`) over the device dump; the installed profile's UUID is the one above.

### 37.3 Obtain and verify `zsign` v1.1.3

`zsign` is a standalone iOS codesigner that does not require an Apple login once a certificate/key/profile are present.

```sh
cd ~/27.0.1-jb
mkdir -p work/tools/zsign
cd work/tools/zsign
curl -sSL -m 60 -o zsign.tar.gz \
  https://github.com/zhlynn/zsign/releases/download/v1.1.3/zsign-linux-x86_64.tar.gz
curl -sSL -m 30 -o SHA256SUMS.txt \
  https://github.com/zhlynn/zsign/releases/download/v1.1.3/SHA256SUMS.txt
grep 'linux-x86_64' SHA256SUMS.txt
sha256sum zsign.tar.gz
tar xzf zsign.tar.gz
```

- **[REPOSITORY]** Download SHA-256 matched
  `e384af9432a86d72262436f6df32c39d4193a31fcde5349f1ac6c3c293c8b8b2`
  for `zsign-linux-x86_64.tar.gz`.
- **[REPOSITORY]** Extracted binary is `work/tools/zsign/zsign`
  (version `v1.1.3`, supports `-k` key, `-c` cert, `-m` profile,
  `-b` new bundle ID, `-o` output IPA, `-f` force).

### 37.4 Sign the v0.3.2 app bundle offline

Used the existing signing identity in the installer state directory:

```sh
cd ~/27.0.1-jb
rm -rf work/sign_032_clean
mkdir -p work/sign_032_clean
cd work/sign_032_clean
unzip -q ../../build/0x1Break-0.3.2.ipa

CFG=$HOME/.local/state/israce-installer/sideloader
PROF=../provision_dump/<PROFILE_UUID>.mobileprovision

../tools/zsign/zsign -q -f \
  -b com.nottelling.israce.<TEAM_ID> \
  -k "$CFG/keys/<SIGNING_KEY_ID>/key.pem" \
  -c "$CFG/certs/<TEAM_ID>/cert.pem" \
  -m "$PROF" \
  -o /dev/null \
  Payload/0x1Break.app

rm -rf .zsign_cache .zsign_debug
zip -qry ../0x1Break-0.3.2-offline-signed.ipa Payload
```

Key details from the successful run:

- **[DEVICE / REPOSITORY]** The local source `exploit/0x1break/Resources/Info.plist` remains `CFBundleIdentifier = com.nottelling.israce` (required repo identity). Only the unpacked staging copy is re-bundled by `zsign -b` to the profile's application identifier suffix: `com.nottelling.israce.<TEAM_ID>`. The signed IPA's `Info.plist` reports `0.3.2` / build `8`.
- **[DEVICE]** The first offline signing attempt omitted `-b` and installed as `com.nottelling.israce`; the device rejected it with `ApplicationVerificationFailed ... 0xe8008016` because the executable's application identifier did not match the embedded profile. Adding `-b com.nottelling.israce.<TEAM_ID>` fixed that mismatch.
- **[REPOSITORY]** `zsign` leaves `.zsign_cache/` and `.zsign_debug/` in its working directory and the direct `-o <ipa>` path bundled those into the first signed IPA (377,677 bytes, SHA-256 `04904eab3e1656b4237c66ddbf62096fe43bb3669376fefd7fbafa1efd1319bd`). Removing both directories before zipping produced the clean IPA used for install:
  - Path: `work/0x1Break-0.3.2-offline-signed.ipa`
  - Size: `150049` bytes
  - SHA-256: `f9459fdffc4b91bad4e340cfad37d817d79a401cc2ac19d8216b326147e770ad`
  - Contains `Payload/0x1Break.app/{Info.plist,0x1Break,embedded.mobileprovision,_CodeSignature/CodeResources}`; no `.zsign_*` entries.

### 37.5 Install with `pymobiledevice3` and verify launch

```sh
cd ~/27.0.1-jb
PY=$HOME/.cache/israce-installer/pymobiledevice3-venv/bin/pymobiledevice3
DM=/run/user/1000/0x1break-installer/netmuxd.sock
UD=<DEVICE_UDID>

# Only needed when an older running instance blocks the update:
"$PY" apps uninstall com.nottelling.israce.<TEAM_ID> --usbmux "$DM" --udid "$UD"

"$PY" apps install work/0x1Break-0.3.2-offline-signed.ipa --usbmux "$DM" --udid "$UD"
```

- **[DEVICE]** Installing over the running v0.3.1 app first staged the update, but `installcoordinationd` could not terminate PID 306 (`Target process has a higher termination resistance than the termination context`) and `pymobiledevice3 apps install` timed out after `Upload complete`. The installed app still read back as v0.3.1.
- **[DEVICE]** After `apps uninstall com.nottelling.israce.<TEAM_ID>`, the clean signed IPA installed successfully. Captured stage log in `work/sign_032/install_offline_signed.log`:
  - `Upload complete`
  - `CreatingStagingDirectory`, `ExtractingPackage`, `InspectingPackage`, `PreflightingApplication`, `VerifyingApplication`, `CreatingContainer`, `InstallingApplication`, `PostflightingApplication`, `SandboxingApplication`, `GeneratingApplicationMap`, `InstallComplete`
  - `Installation succeed.` (exit code 0)
- **[DEVICE]** `apps list` confirmed `com.nottelling.israce.<TEAM_ID>`, `CFBundleShortVersionString = 0.3.2`, `CFBundleVersion = 8`, with the expected application identifier and app group.
- **[DEVICE]** Relaunch and sanity check:
  ```sh
  python3 tools/0x1break-deploy.py --skip-install --host <DEVICE_IP> --checks sanity
  ```
  Result: process launched as PID `660`; control server reported version `0.3.2`; sanity completed with `IOServiceOpen kr=0x0`, selectors returning expected values, `IOSurfaceCreate` success, and no panic. Full receipt is `work/sign_032/relaunch_032_sanity.log`.

### 37.6 Integrity report for this append

- **Sources checked:** `work/provision_dump/<PROFILE_UUID>.mobileprovision`,
  `work/tools/zsign/zsign` plus `SHA256SUMS.txt`, `work/sign_032_clean/`,
  `work/0x1Break-0.3.2-offline-signed.ipa`, `work/sign_032/uninstall.log`,
  `work/sign_032/install_offline_signed.log`,
  `work/sign_032/relaunch_032_sanity.log`, and live `apps list` queries.
- **Provenance:** profile fields, install stages, installed version/build,
  launch PID, control version, sanity outputs, and the earlier termination-resistance
  timeout are **[DEVICE]**. Downloaded SHA-256 values, file sizes, signing flags,
  and bundled paths are **[REPOSITORY]**. The reason the first signature was
  rejected (bundle ID versus embedded profile application identifier) is
  **[INFERENCE]** from the `0xe8008016` error and matching profile field; the
  successful re-sign is **[DEVICE]**.
- **Not upgraded:** this establishes only an offline build/sign/install and relaunch
  method for v0.3.2. It does not establish controlled KRW, a KASLR leak, an SPTM
  bypass, or a jailbreak. The source bundle ID and release assets remain unchanged,
  and IPAs/build artifacts remain ignored by git.

## 38. Corrected panic decode, `PSGen::Init` temporal-layer fill geometry, and the real client copy boundary — 2026-12-19

This section consolidates the panic decode and loop mechanics that until now
existed only in `notes/iosurface_112477_patchdiff.md` §§25–27 and in chat. It also
corrects one earlier hypothesis: the `CalcRefNum_Ext` negative-`w24` path is
**blocked by `TuneParam`'s own clamp** in the normal start path.

**Status warning (must remain):** no controlled kernel read/write, no KASLR
leak, no SPTM bypass, and no jailbreak are demonstrated by anything in this
section. The only confirmed kernel effect is an in-object linear overwrite of
the copied user-settings blob, plus a four-byte write past that blob onto the
first surface-pool pointer.

### 38.1 Corrected controlled-panic decode

Two panics captured 2026-12-19 (`work/device_crash_20261219/panic-full-2026-12-19-215111.0002.ips`
and `...-215224.0002.ips`) have slides `0x434d8000` and `0x47124000`.

- **[DEVICE]** Runtime `pc = 0xfffffff04ba51428` / `0xfffffff04f69d428` maps to
  static `0xfffffff008579428` (`_AVE_ComposePosStr+0xb4`), the list-init helper
  `stp x0, x0, [x0]`.
- **[DEVICE]** Runtime `lr = 0xfffffff04bb67364` / `0xfffffff04f7b3364` maps to
  static `0xfffffff00868f364` (`AVE_SurfacePool::Uninit+0xd8`).
- **[DEVICE]** Fault registers: `x19 = 0xf`, `x0 = 0x67`; the faulting address is
  `0x67`.
- **[INFERENCE, high confidence]** `AVE_SurfacePool::Uninit` was entered with
  `this = 0xf`. Its `add x0, x19, #0x58` produces `x0 = 0x67`, and the helper
  stores through that address, giving the observed data abort at far `0x67`.
- **[INFERENCE, high confidence]** Static backtrace chain:
  `0x8579428 ← 0x868f4a8 ← 0x85df730 (AVE_Client_ConfigSurfacePool+0x7a4)
   ← 0x85e29cc (AVE_Client_Uninit+0x404) ← 0x85e36d0 (AVE_Client_Destroy+0xa0)
   ← 0x8600dd8 (AVE_SwC::SendWPCmd_Priority+0x974) ← 0x85f98f0 (AVE_DLB::Keep+0x108)
   ← 0x85f93d4 (AVE_DLB::Alloc+0x3a4) ← 0x85f85cc (AVE_DLB::AssignUnitPreempt+0x644)
   ← 0x86443f4 (AVE_SwC::Process+0xbf0)`.

### 38.2 The exact `PSGen::Init` loop-1 write

Canonical 27.0.1 code at `0xfffffff008687a28..0x876a4c`:

```
ldr  x8, [x23, #8]          ; client
mov  w10, #18040            ; client + 0x4678
add  x10, x8, x10
ldr  w11, [x8, #14176]      ; loop count = N
mov  x12, #-1
str  w24, [x10, x9, lsl #2]
add  x9, x9, #1
add  x12, x12, #1
cmp  x12, x11
b.lo ...
```

- **[REPOSITORY]** The counter starts at `-1` and is compared *after* each
  store, so with `w11 = N = [client+14176]` the loop performs `N+1` stores of the
  32-bit value `w24`, at addresses `client+0x4678 + 4*i` for `i = 0..N`.
- **[REPOSITORY]** `[client+14176]` is written in `AVE_Work_Enc_TuneParam` at
  `0xfffffff0087081ec` (and mirrored to `client+25136` at `...81e8`) as
  `[client+3576] - 1`, but only when reaching the `0x87081dc` branch. In the
  reproduced runs `[client+3576]` is the user-supplied
  `kVTCompressionPropertyKey_NumberOfTemporalLayers` value, so `N = NTL - 1`
  and the loop performs `NTL` stores, with last index `NTL-1`.
- **[DEVICE]** `NTL = 16463` was accepted live (`work/live_test_20261219/pm_usage1_ntl16463.*`)
  and crashed: `N = 16462`, 16463 stores, last address
  `client+0x4678+4*16462 = client+0x147b0`. `NTL = 16462` (`N = 16461`, last
  address `client+0x147ac`) did **not** panic; it failed later at
  `GenerateVPS -1001` / `Client_Start -2795` (`pm_usage1_ntl16462.*`).

### 38.3 `w24` range and the corrected negative path

- **[REPOSITORY]** `AVE_Work_Enc_CalcRefNum` (`0xfffffff00870887c`) returns
  `NumberOfFrames-1` only for `Usage==1` + bit0(`client+9200`) + nonzero
  `[client+9204]`; otherwise it calls `AVE_Work_Enc_CalcRefNum_Ext`
  (`0xfffffff008708538`) and then clamps with signed `min(w0, 16)`.
- **[REPOSITORY]** `CalcRefNum_Ext` has an add path at `0xfffffff008708808`:
  for `Usage ∈ {0,20,37}`, if `[client+8292] > 1` it returns
  `[client+8312] + w0`. A negative `[client+8312]` would survive the final
  signed `min(w0, 15)` clamp and could give arbitrary lower-range `w24`.
- **[REPOSITORY]** **This path is gated off in the normal start path.** `TuneParam`
  at `0xfffffff008707ec4..0x707ed4` does:
  `w9 = [client+8292]; if w9 >= 2 then [client+8292] = 1`. Since the same field
  is then read by `CalcRefNum_Ext`, `[client+8292] > 1` is unreachable after
  `TuneParam`. The negative-`w24` idea is therefore downgraded from "promising"
  to "blocked unless a caller reaches `CalcRefNum_Ext` without `TuneParam`".
- **[INFERENCE]** So the practical fill value is `w24 ∈ 0..16`, set by
  `min(CalcRefNum result, HEVC/AVC MaxDpbSize-1)` in `PSGen::Init`
  (`0xfffffff008687a18..0x876a24`). Zero is reachable with a DPB-1 profile
  (`HEVC_MainStill_4_0`); 16 is reachable with high-DPB profiles/`NumberOfFrames`.

### 38.4 The real copy boundary: loop-1 only crosses one field

`AVE_Client_Verify` (`0xfffffff0085de7ec`) copies the user settings blob into the
kernel client object. For HEVC (`[client+624]==2`, branch `0x85de9ac`):

| destination | source | size |
|---|---|---|
| `client+14168` | `pInfo+6264` | 10960 |
| `client+25128` | `pInfo+17224` | 14568 |
| `client+39696` | `pInfo+31792` | 17152 |
| `client+56848` | `pInfo+48944` | 3016 |
| `client+59864` | `pInfo+51960` | 24024 |

- **[REPOSITORY]** `59864 + 24024 = 83888 = 0x147b0`. The copied blob ends
  **exactly** at the first surface-pool pointer.
- **[REPOSITORY]** `AVE_Client_ConfigSurfacePool` (`0xfffffff0085def8c`) computes
  `x22 = client + 0x14000` and treats `[x22+#1968] = client+0x147b0`,
  `[x22+#1976] = client+0x147b8`, `[x22+#1984] = client+0x147c0` as the three
  `AVE_SurfacePool *` slots; `AVE_CHM_FreeDataInfo_FwBuf` uses the same
  `client+0x147b0`/`0x147b8` pair.
- **[INFERENCE, high confidence]** Therefore `NTL = 16463` ends exactly on
  `client+0x147b0`, the low dword of the first pool pointer. `NTL = 16464` also
  writes the pointer's high dword, etc. Everything from `0x4678` to `0x147af`
  is copied user data, so overwriting it is memory-safe in itself — which is
  exactly why `NTL = 16462` (last address `0x147ac`) did not panic.
- **[INFERENCE]** With `w24 = 0` at `NTL = 16463`, slot 0 is zeroed to `NULL`
  rather than to `0xf`. `ConfigSurfacePool` explicitly handles a NULL slot by
  allocating a new pool, so zeroing should be non-fatal. This is the next live
  test (see 38.5).

### 38.5 Live `w24 = 0` test: zeroing `client+0x147b0` is non-fatal

Two scripts were run (v0.3.2, `work/live_test_20261219/`):

1. `pm_usage1_ntl16463_mainstill` — `HEVC_MainStill_4_0`, `Usage=1`, `RCMode=20`,
   `NTL=16463`, `DPBRequirements NumberOfFrames=17, AllocateRVRABuffers=true`.
   - **[DEVICE]** Set calls all succeeded (including `RCMode=20`), but syslog
     showed `SetRefFrames:150 num_ref_frame <= m_MaxDpbSize... DPB (60):
     num_ref_frame (16) > m_ctx.m_MaxDpbSizeForThisProfileAndLevel (1) fail`,
     `AVE_MD_SVE::InitComponents:309 ... failed to init rc`, and
     `AVE_Client_Start:2795 ... failed to initialize RC`. No panic.
   - **[INFERENCE]** This run proved `HEVC_MainStill_4_0` gives max DPB `1`, but
     `InitRC` failed *before* `PSGen::Init` (the call at `0x86e33dc`), so the
     loop did not run in this first script.
2. `pm_usage1_ntl16463_mainstill_dpb2` — same but
   `DPBRequirements NumberOfFrames=2, AllocateRVRABuffers=true`.
   - **[DEVICE]** Set calls all succeeded; `vt.get DPBRequirements` returned
     4 entries. Syslog shows `AVE_PSGen::Init:273 ... failed to generate VPS`
     and `AVE_MD_SVE::InitComponents:331 ... fail to init PSGen`, i.e. the
     `PSGen::Init` loop ran and reached `GenerateVPS`; `GenerateVPS` returned
     `-1001`. No panic; control server answered `OK PONG` and `OK STATUS` after
     the run (`uptime_ms=423327`).
   - **[INFERENCE]** With max DPB `1`, `NumberOfFrames=2` gives
     `w25 = 1`, DPB term `MaxDpbSize-1 = 0`, and `csel` keeps `w24 = 0`. The
     loop therefore filled `client+0x4678..0x147b0` with zero, including slot 0
     at `client+0x147b0`; teardown did not dereference `0xf` and did not panic.
     This confirms the `NULL`-slot behavior predicted in 38.4, while
     `GenerateVPS -1001` is consistent with the loop having zeroed the copied
     parameter-set blob that `GenerateVPS` reads.
- **Not yet established:** whether a non-zero fill value at a *smaller* `NTL`
  can corrupt a useful field before teardown, or whether a controlled
  transition from this zero-fill state can yield an out-of-bounds or pointer
  primitive. `w24` remains limited to `0..16`.

### 38.6 Integrity report for this append

- **Sources checked:** `work/device_crash_20261219/panic-full-2026-12-19-215111.0002.ips`
  and `...-215224.0002.ips`,
  `work/live_test_20261219/pm_usage1_ntl16463_mainstill*.{txt,log,syslog.log}`,
  `work/ave2_text_exec_2701_fixed.asm`
  (`PSGen::Init`, `CalcRefNum`, `CalcRefNum_Ext`, `TuneParam`,
  `AVE_Client_Verify`, `AVE_Client_ConfigSurfacePool`,
  `AVE_CHM_FreeDataInfo_FwBuf`), `work/live_test_20261219/pm_usage1_ntl16463.*`
  and `pm_usage1_ntl16462.*`, and `notes/iosurface_112477_patchdiff.md` §§25–27.
- **Provenance:** panic slides/registers, the two live NTL runs, and the
  `-1001`/`-2795` results are **[DEVICE]**. The instruction addresses, loop
  bound, `TuneParam` clamp, `CalcRefNum_Ext` add path, the copy table, and the
  `0x147b0` end-of-copy arithmetic are **[REPOSITORY]**. The `this = 0xf`
  interpretation, the backtrace chain, and the single-store reachability
  argument are **[INFERENCE]** with cited static addresses.
- **Downgraded:** the earlier negative-`w24` hypothesis is **not** supported as
  an exploitable path because of the `TuneParam` clamp at
  `0xfffffff008707ec4..0x707ed4`; this correction supersedes the more
  optimistic wording in the notes.
- **Not upgraded:** still no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. Public CVE/PoC claims remain unverified unless matched locally, and
  the release/tag state and source bundle ID are unchanged. IPAs, signing
  material, and build outputs remain ignored by git.

## 39. DPB overflow geometry, live N/TemporalLayer tests, and VPSdata survivorship — 2026-12-20

### 39.1 Scope and provenance

This section records work done after §38.6 without overwriting any prior
section. Source labels: **[DEVICE]** for live control-server/syslog receipts in
`work/live_test_20261220/`; **[REPOSITORY]** for instruction addresses in
`work/ave2_text_exec_2701_fixed.asm`, `work/plugin2701_full.asm`,
`work/hevc_vps_rbsp_2701.asm`, `work/hevc_vps_extension_2701.asm`,
`work/hevc_vpsext_272.asm`, and the 27.0.1/27.2 symbol tables;
**[INFERENCE]** for derived mappings/exploitability judgments. Nothing here
establishes controlled KRW, a KASLR leak, an SPTM bypass, or a jailbreak.

### 39.2 Live receipts in `work/live_test_20261220/`

- **[DEVICE]** `tiny64`: `vt.create <name> 64 64 hevc` succeeded; kernel
  reported an aligned `160x64` session. This made large-DPB tests cheap.
- **[DEVICE]** `base64_n17_ntl2`: baseline `N=17`, `NTL=2`,
  `AllocateRVRABuffers=true` encoded and completed cleanly.
- **[DEVICE]** `alloc1030_tiny64`: `N=1030`, `AllocateRVRABuffers=true`
  returned success in ~0.22 s and invalidated/released cleanly with no panic.
  This allocates 2N=2060 small IOSurfaces and confirms the overlapping stores
  reach at least `VPS+3956..3960` while remaining inside `VPSdata`
  (`session+3144..14103`).
- **[DEVICE]** `dpb42_tiny64_ntl2`: `N=42`, `AllocateRVRABuffers=true`,
  `NTL=2`. `get DPBRequirements` returned 84 IDs. Syslog showed no
  `HEVC_VPS` failure; both encodes returned status 0 and produced bitstreams
  (114 and 21 bytes). Parsed `array2[39..41] = 361,362,363`, so before
  Validate/Prepare the overflow sets `VPS+0/+4/+8 = 361/362/363`.
- **[DEVICE]** `dpb42_tiny64_ntl1`: identical to the previous run except
  `NTL=1`. Both encodes returned status 0 but `bytes=0`, and syslog showed
  `HEVC_VPS::video_parameter_set_rbsp:969 | failed -1001` and
  `HEVC_VPS::Generate:109 | failed to generate VPS 68 -1001` (plus hvcC
  composition failures). No panic; device remained idle and reachable.
  **[INFERENCE]** This is the predicted differential: with `NTL=1`,
  `AVE_ValidateEncoderParameters` does not rewrite `VPS+8` (its rewrite is
  gated on `[session+1984] >= 2`), so the overflow value in `VPS+8` survives
  and the `VPS+8 > 6` serialization gate rejects it. With `NTL=2`, Validate
  writes `VPS+8 = [session+1984]-1 = 1` and generation succeeds.
- **[DEVICE]** `dpb1313_tiny64_ntl2`: `N=1313`, `AllocateRVRABuffers=true`,
  `NTL=2`. The `get DPBRequirements` lists had 2626 entries each; the call
  sequence completed and released with `bytes=0` and no panic. Syslog showed
  `HEVC_FindTierFlag:57 ... wrong parameter 554`,
  `HEVC_VPS::video_parameter_set_rbsp:969 | failed -1001`, and
  `HEVC_VPS::Generate:109 | failed to generate VPS 37 -1001`. The device
  remained reachable.
  **[INFERENCE]** Increasing `N` to 1313 pushes the ramp through the whole
  VPSdata prefix (including PTL/VUI fields), corrupting values that Validate
  and Prepare do not repair; the parser rejects before `vps_extension`.

### 39.3 Corrected array2 -> VPSdata mapping and final-store ordering

- **[REPOSITORY]** Plugin `session+2920` is array1; `session+2988` is array2,
  which is 17 dwords after array1. `VPSdata` begins at `session+3144`, i.e.
  array-relative dword `j=56`. Therefore `array2[i]` is dword `j=17+i` and
  lands at `VPS + 4*(i-39)` (`VPS` base is 39 dwords after array2 base).
  `VPS` dword `k` is `j=56+k`.
- **[REPOSITORY]** `AVE_SetDPBRequirements` loop at
  `0x2bd6f68bc..0x2bd6f6a00`: per `i` it stores `array1[i]` at `j=i`, and when
  `AllocateRVRABuffers` is set it stores `array2[i]` at `j=17+i`; then sets
  `session+2912=1`, `session+2916=count`. For `AllocateRVRABuffers=true`, the
  final memory is: `j=0..N-1` = `array1[j]`; `j=N..N+16` = `array2[j-17]`.
- **[INFERENCE]** Consequently for `N>56`, `VPS` dword `k` (`j=56+k`) ends as
  `array1[56+k]` when `k < N-56`, otherwise as `array2[39+k]` when
  `N-56 <= k <= N-40`. With `AllocateRVRABuffers=false`, `array2` is never
  written and overflow past `VPSdata` starts at `N>=57` (`VPS+0 = array1[56]`).
  Required counts: `VPS+3960` (`k=990`) needs `N>=1030`; `VPS+5092` (`k=1273`)
  needs `N>=1313`; `VPS+6720` needs `N>=1720`; `VPS+10960` needs `N>=2780`.

### 39.4 Prepare/Start copy timing and what Prepare actually repairs

- **[REPOSITORY]** `AVE_Session_HEVC_Prepare` passes `&session+3144` to
  `AppleAVEVA_InitSettings+3872`. `AVE_USL_Drv_Prepare` at
  `0x2bd61a12c..0x2bd61a13c` copies 10960 bytes to driver state `x19+6648` =
  `pSettings+6264`; kernel `AVE_Client_Verify` then copies `pSettings+6264` to
  `client+14168` (`VPSdata`). The same 10960-byte copy occurs in
  `AVE_USL_Drv_Start` at `0x2bd62f37c..0x2bd62f38c` on every
  `AVE_HEVC_Encode`; it occurs **after** that frame's
  `AVE_ValidateEncoderParameters` and `AVE_PrepareVideoAndSequenceHeader`
  writers. `Complete` performs no VPS copy.
- **[REPOSITORY]** Writer stores in the plugin observed in disassembly:
  `AVE_ValidateEncoderParameters` writes `VPS+8` (and `session+14112`) when
  `[session+1984]>=2`; `AVE_PrepareVideoAndSequenceHeader` writes `VPS+4`,
  `+8`, `+12`, PTL fields, and `VPS+3956/+3960` in specific branches.
  `TuneParam` at `0xfffffff0087081ec` overwrites kernel `client+14176` with
  `[client+3576]-1` (driving the PSGen loop with `NTL-1`).
- **[DEVICE, dpb1313 second get]** Comparing the same 2626-entry region before
  and after encode shows that in the normal `NTL=2` 64x64 path only VPS dwords
  `k=2,3,6,7,19` (`VPS+8=1`, `VPS+12=513`, `VPS+24=1`, `VPS+28=65836`,
  `VPS+76=9`) changed. `VPS+4` (the `>=2`-layer branch at `0x2bd64ce78` was not
  taken because `[session+792]=1`) and the PTL/VUI region survived the ramp.
  **[INFERENCE]** This explains the `N=42` success (ramp reaches only
  `VPS+0..+8`, and Validate repairs `VPS+8`) and the `N=1313` failure (ramp
  overwrites the PTL/VUI and other un-repaired fields; `FindTierFlag` reports
  `554`, then VPS generation fails `-1001`).
- **[REPOSITORY]** `[session+792]` is written by
  `AVE_Prop_HEVC_SetMVHEVCVideoLayerIDs` at `0x2bd707bd8`. When
  `[session+792]>=2`, `AVE_PrepareVideoAndSequenceHeader` at
  `0x2bd64ce40..0x2bd64ce7c` writes `VPS+4 = w21` (small: `w22` or 3),
  `VPS+8 = 0`, `VPS+12 = 1` before the Start copy. **[INFERENCE]** That
  branch is a candidate way to reset `VPS+4`/`VPS+8` after the ramp, but it
  does not restore the PTL/VUI region and the key/value mapping was not yet
  exercised live.

### 39.5 NTL, VPS+8, and remaining DPB route notes

- **[REPOSITORY]** `AVE_Prop_HEVC_SetNumberOfTemporalLayers` at `0x2bd6f4370`
  writes only `session+74808` (positive input) and never writes
  `session+3152`/`VPS+8`. The getter at `0x2bd6f4830` reads `session+1984`.
  The live `NTL=1` vs `NTL=2` differential above confirms the two paths differ
  exactly as predicted for `VPS+8` repair, though the exact setter-to-`1984`
  dispatch remains unresolved.
- **[REPOSITORY]** `VPS+4<=63` and `VPS+3960<=63` are enforced only inline in
  `vps_extension` (27.0.1 at `0x86a6c30` / `0x86a7004`), and the total low
  byte must be `<=64` (`0x86a6fb0`). 27.2 adds
  `AVE_HEVC_CheckVPSExtBounds` at `0xfffffff00860ef08`, called from
  `AVE_HEVC_CheckInfo`, `AVE_Client_CheckDMVInfo`, `CheckGGMInfo`,
  `CheckMCTFInfo`, and `CheckLRMEInfo`; it checks `VPS+4<64`, a sum of
  `VPS+3960 + byte[VPS+6720] + 1 + byte[VPS+10821] <= 64`, entry bytes
  `VPS[6139+i]<64`, and a matrix-entry sum `<65`.
- **[INFERENCE]** With `N` large enough to set `VPS+5092` (extension flag),
  the same ramp necessarily sets `VPS+4 = array1[57]`/`array2[40]` (an
  IOSurface ID, currently hundreds and growing), which exceeds 63 and would
  be rejected by the inline `vps_extension` check (and by 27.2 bounds) even if
  the main RBSP parse succeeded. Without a way to overwrite `VPS+4` and the
  PTL/VUI fields after the ramp, the direct DPB-overflow -> `vps_extension`
  route is blocked. Live `N>=1720`/`N>=2780` tests were not run because the
  `N=1313` result predicts failure at the parser and larger allocations add
  panic risk without a predicted gain.
- **[REPOSITORY]** `vps_extension` reads `VPS[6139+...]` bytes as indices into
  64-byte-stride tables (e.g. `0x86a7470`, `0x86a7514`, `0x86a76f0`). Full
  mapping of whether these are reads only or can reach an OOB write is
  delegated to a pending subagent; this log does not claim a leak from them.

### 39.6 Subagent and integrity report for this append

- **[CONVERSATION]** Per `all.md` line 5, static subagents were launched for
  (a) auditing which VPSdata offsets survive plugin writer calls and
  (b) tracing `vps_extension`'s `VPS+6139` stack-index accesses. Earlier
  workers (`rbsp-oob-write`, NTL/posta-alloc) failed with no result; only
  older `ave-client-overflow-map`, `ave-other-cves`, and `ave-audit` had
  previously succeeded. Any new subagent output must be re-checked against
  the disassembly before it is treated as validated.
- **Sources checked locally:** `work/live_test_20261220/` receipts
  (`tiny64`, `alloc1030_tiny64`, `base64_n17_ntl2`, `dpb42_tiny64_ntl2`,
  `dpb42_tiny64_ntl1`, `dpb1313_tiny64_ntl2`), `work/plugin2701_full.asm`
  (`AVE_PrepareVideoAndSequenceHeader`, `HEVC_FindTierFlag`, DPB loop),
  `work/ave2_text_exec_2701_fixed.asm` (`AVE_ValidateEncoderParameters`,
  `PSGen::Init`, `TuneParam`, `AVE_Client_Verify`), `work/hevc_vps_rbsp_2701.asm`,
  `work/hevc_vps_extension_2701.asm`, `work/hevc_vpsext_272.asm`, and the
  27.0.1/27.2 symbol JSONs.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or jailbreak is
  established. The only `NTL=1`/`NTL=2` and `N=1313` results are controlled
  kernel-request outcomes and error logs, not exploitation. Public CVE/PoC
  claims remain unverified unless matched locally. Release/tag state, source
  bundle ID `com.nottelling.israce`, v0.2.2 assets, signing material, and
  `login.txt` remain untouched; no private artifacts are committed.

## 40. Tier repair post-ramp, alpha composition reachability, and helper non-termination — 2026-12-20

### 40.1 Scope and provenance

This section appends work done after §39.6 without overwriting any prior
section. **[DEVICE]** = live receipts in `work/live_test_20261220/` (hex_ *,
paired_*, tier*, alpha_tier*) on `iPhone16,2` iOS 27.0.1 `24A446`, app
v0.3.3/build 9 (source `exploit/0x1break/main.m` now also dumps callback
sample hex via `CMBlockBufferCopyDataBytes`, first 256 bytes, and attempts
an `hvcC` extension dump which produced no lines on this build).
**[REPOSITORY]** = `work/plugin2701_full.asm`, `work/ave2_text_exec_2701_fixed.asm`,
`work/hevc_vps_rbsp_2701.asm`, `work/hevc_vps_extension_2701.asm`, fresh
`work/dis.py` decodes (`/tmp/opencode/helper5fac.asm`, `tune_707ca8.asm`,
`vps_54b4.asm`, `writer_8731fac.asm`). **[INFERENCE]** = derived reachability.
**Status warning (must remain):** no controlled KRW, KASLR leak, SPTM bypass,
or jailbreak is established.

### 40.2 The `N=1313` tier gate is `VPS+20`, and it is repairable post-ramp

- **[REPOSITORY]** Kernel PTL writer `0xfffffff008732024` (called from
  `HEVC_VPS::video_parameter_set_rbsp` at `0x86a5b60` with `x0=VPS+16`,
  `w2=VPS+8`) reads tier dword `VPS+20` at `0x8732070` and passes it to
  `HEVC_FindTierFlag` `0xfffffff00871f164` (valid only `{1,2}`:
  `sub w8,w0,#1; cmp #2; b.hs` error; invalid prints subsystem 209 line 57
  and returns 0). Level dword `VPS+24` goes to `0x8680d30` (valid 1..10).
- **[DEVICE]** In `dpb1313_tiny64_ntl2`, `VPS+20 = array1[61] = 554`, matching
  syslog `HEVC_FindTierFlag:57 … wrong parameter 554` exactly. `VPS+20` is
  **not** repaired by Validate/Prepare in the tiny64/Main_5_1/NTL=2 config
  (dump-diff k=5 unchanged; repaired set is only k=2,3,6,7,19). The following
  `-1001` prints (`video_parameter_set_rbsp:969`, `Generate:109`) follow in the
  same PTL invocation; the exact `-1001` sub-gate at kernel-copy time
  (kernel `VPS+8` timing vs plugin dump showing 1) remains unresolved.
- **[REPOSITORY]** The only HEVC-path writers to plugin `session+3164`
  (`VPS+20`) are in `AVE_ManageSessionSettings` (`0x2bd673f0c`, called from
  `AVE_Session_HEVC_Prepare` at `0x2bd66c02c`, i.e. at Prepare/encode time,
  **after** the DPB property-set ramp has been stored):
  (a) `0x2bd6746a0..6a8`: `VPS+20=2` iff
  `((([748]<<4)+240)&~0xff) * [1728] * sbfx([752]+15,4,28) >= 0x7593c000`
  (1,975,695,360), where `[748]/[752]` are the session dimensions and
  `[1728]` is `ExpectedFrameRate` (setter `0x2bd670100` accepts 1..99999,
  rejects 100000 via `(v-1)<100000` unsigned check; live: 99999 accepted,
  100000 rejected `-12900`);
  (b) `0x2bd6753b0`: `VPS+20=2` iff `[14180]==18` (surrounding flow at
  `0x2bd67539c` sets `w20=-1001` first; reachability not fully decoded).
- **[DEVICE]** Store (a) fires live: `tier4096x17_fps16000_n1313`
  (`4096x17`, `HEVC_Main_6_2`, `ExpectedFrameRate=16000`, NTL=2, N=1313)
  dump2 shows `VPS+20: 410 -> 2` (also `+8: 407->1`, `+12: 408->257`,
  `+24: 411->1`, `+28: 412->65948`, `+76: 424->13`). Product at this shape:
  `65536 * 16000 * 2 = 2.097e9 >= 1.976e9`. The small height matters:
  `sbfx(17+15,4,28)=2` doubles the product relative to sample rate, making
  the threshold reachable under the level-6.2 sample-rate cap (~7.13e9).
  Controls: fps=99999 at 256x256/Main_5_1 fails earlier in
  `PrepareHEVCLevel` (`AVE_ManageSessionSettings:7480 … FIG:
  AVE_PrepareHEVCLevel failed`, encode `-12902`); 64x64/Main_6_2/fps30/N=1313
  still shows tier ramp (`wrong parameter 410`), so store (b) is not taken
  by `HEVC_Main_6_2` alone. Level boundaries probed live at 256x256
  Main_5_1: fps 2000 passes, 10000 fails `-12902`.

### 40.3 Kernel copy path: no reset of the alpha-written fields (except loop-1/TuneParam)

- **[REPOSITORY]** `AVE_Client_Verify` HEVC branch (`0x85de9ac`) copies
  10960 bytes `pSettings+6264 -> client+14168` verbatim (only when kernel
  `[client+624]==2`). `AVE_Work_Enc_TuneParam` store at `0x87081ec` writes
  `client+14176` (`VPS+8`) (clamped path `<=3`, or fallback `[client+3576]-1`
  unclamped) and nothing else on the list. `HEVC_VPS::Generate`
  (`0x86a55c0`) writes only `VPS+0` before rbsp. `video_parameter_set_rbsp`
  (`0x86a59ec`) reads `+3956/+3960` (gate `+3956>62` at `0x86a5cd0`), loops
  `row=1..+3960, col=0..+3956` reading `VPS+3964+row*64+col` bit0
  (`0x86a5ce4..d38`, full-word row bound), then extension gate
  `VPS+5092&1` (`0x86a5e50..e90`). `AVE_CHM_MakeFwCmd_Start_HEVC`
  (`0x85afe38`) only copies VPSdata out to the FW command.
- **[REPOSITORY]** Exceptions: PSGen loop-1 (`0x8687a3c`, base `VPS+3872`,
  count `VPS+8` post-TuneParam, value `w24<=16` in all decoded paths except
  the `[client+8828]==1` shortcut whose origin remains unresolved) overwrites
  `+3956` at count>=21, `+3960` at >=22, `+5092` at >=305, `+6720` at >=712;
  and the `HEVC_VPS` helper at `0x86a54b4` (called from `PSGen::Init`
  `0x8687d98`, skipped if `w4&1` from `[client+8736]` bit0) writes
  `VPS+3900+4*(c-1)` (0/2) and `VPS+3872+4*(c-1)` (=4) for
  `c=[client+8272]` (NTL-derived; reaches `+3956` at c=15, `+3960` at c=16/23,
  `+5092` at c=299) — values are only 0/2/4, never 64..255.
- **[REPOSITORY]** Plugin-side: `session+2548` has **no store anywhere** in
  `plugin2701_full.asm` (reads only; zero-initialized), so the alpha gate
  `[2548]==0` holds by default. All `strb` stores to `[session+8132,#104]`
  (`VPS+5092`) in Prepare write `1`; no writer clears it. All `+3960`
  (`[session+7104]`) writers in Prepare write small values (MV: `[792]-1` or
  3; merged: 1) except the alpha block, which does not write `+3960` at all.

### 40.4 DPB ramp cannot seed a small `VPS+3960` (data-mined)

- **[DEVICE]** All `get DPBRequirements` lists in `live_test_20261220/`
  parsed (dpb42 x2, dpb1313 x2): the list is two overlapping physical reads
  (`seg2[0..N-18]==seg1[17..N-1]`, 0 mismatches); `VPS(k)=mem[56+k]`.
  dpb1313: `VPS+3956=1538`, `VPS+3960=1539`, `VPS+5092=3118` (even),
  `VPS+4=550`. Ramp in a1 regime is `VPS(k)=549+k` (base `B1=493`).
- **[INFERENCE]** `VPS+3960` via ramp is `>=1046+B1` in every regime
  (a1 index 1046 fixed; a2 regime even larger). No observed IOSurface ID is
  <178. **No N gives `VPS+3960` in 1..63 or 64..255 via the ramp.** The same
  holds for `VPS+3956<=62` and `VPS+4<=63` via ramp alone.

### 40.5 Alpha composition: reachability evidence and the helper spin

- **[DEVICE]** Small-N differential (new hexdump harness, paired interleaved
  runs): alpha=1 and alpha=2 reproducibly alter callback byte 51
  (alpha1 = base+20, alpha2 = base+10 in paired runs r1-r3, with carry into
  byte 50 at r3); lengths are otherwise time-varying in both modes
  (114->113 over minutes, driven by an adjacent varying ue field).
  Alpha=63 fails with empty callbacks (consistent with `VPS+3956=63>62`
  gate); alpha=2..62 encode normally at N=17. Exact bit-field attribution
  of byte 51 is unresolved (adjacent time-varying field), so this is
  suggestive, not conclusive, evidence that alpha reaches serialization.
- **[DEVICE]** Full composition `alpha_tier4096x17_n1313` (tier-shape above +
  `RequiredHEVCVideoParameterSetAlphaLayerID=1` + N=1313, NTL=2):
  `vt.encode` queued with `status=0` but blocked ~110s before returning;
  callback `status=-17691 sb=0`; `vt.invalidate` likewise blocked ~120s
  before succeeding; no panic, device remained pingable throughout, session
  then released cleanly. The identical shape **without** alpha returns
  immediately (`sb=0`, compose-VPS-failed in plugin). **[INFERENCE]** The
  ~110s/~120s driver-timeout-shaped stalls match the kernel reaching the
  RBSP layer loop (`row=1..1396` at `+3960=1396`, reading
  `VPS+3964+row*64+col` beyond the 10960-byte VPSdata into the rest of the
  client object) and then `vps_extension` helper phase 1
  (`0x86a6378..63dc`), whose outer compare `fullword(+3960)=1396 >= uxtb(R)`
  can never fail — a non-terminating cyclic loop writing popcount bytes
  (`0..2` at `+3956=1`) to caller stack `A[0..255]` (canary at `A[64..71]`,
  saved regs/LR above) and to `HEVC_VPS+24+R*64+col` up to `C+16406`,
  until the driver timeout aborts it (`-17691`). This is an uncontrolled
  kernel write loop, **not** a controlled read/write: values are popcounts
  of matrix bits, the loop never returns normally, and no sample/leak is
  delivered (callback carries no buffer).
- **[DEVICE]** With `NTL=24` (same composition otherwise) the encode
  completes immediately (`sb=0`, fast invalidate/release):
  **[INFERENCE]** PSGen loop-1 (fallback `VPS+8=23`) overwrites
  `+3956/+3960` with `w24<=16` after the plugin copy, bounding both the
  layer loop and helper phase 1 — confirming loop-1 ordering
  (Prepare alpha -> Start copy -> TuneParam -> loop-1 -> Generate).

### 40.6 Helper phase-2 (static, unreachable in the spin state)

- **[REPOSITORY]** Helper phase 2 (`0x86a63e0..6574`), if reached with
  `VPS+6720=1`, is bounded: outer `k` runs once (`k=0`), inner loops
  `j,c = 1..N-1` (`N=w23<=64` node count from phase 0, itself gated by
  `VPS+4<=63` at `0x86a60d0` and `VPS[6139+i]<=63` at `0x86a6198`), destination
  row `r = (k+1)+byte(+3960)` checked `<=63`, writes `C+24+r*64+0..63` and
  `A[r]`. No OOB in phase 2 for those values. But the caller rejects
  `fullword(+3960)>63` at `0x86a7004` after the helper, and the low-byte
  total check (`<=64`) at `0x86a6fb0` runs before the consumer loop — both
  after any phase-1 writes. Phase 2 is unreachable whenever
  `fullword(+3960)>255` (phase-1 spin) and useless whenever `+3960>=64`
  (post-helper rejection + canary at `A[64]` overwritten by row-64 popcount
  unless that popcount coincidentally equals canary byte 0, in which case
  row 64 performs no heap write either).

### 40.7 Remaining blockers / next actions

1. **Attainable `+3960` states are exhausted:** ramp (>255, spin),
   loop-1/MV/aux/merged (<=16, bounded), negative shortcut (gate fails at
   `+3956>62` first). No known writer yields `+3960` in 64..255, which is
   the only terminating-OOB window. Re-audit for other `+3960` writers
   (setters mapping into `client+18128`, `54b4` indexed reach with
   `[8272]` unclamped while loop-1 count stays <22 — requires TuneParam
   clamp/fallback split decodable from `ConfigEUMap` entry+20/24).
2. **Leak-loop delivery:** the RBSP layer loop reads client memory beyond
   VPSdata and emits bit0s into the VPS bitstream, but delivery requires
   Generate success + plugin compose + callback. With alpha the extension
   spin prevents delivery (`-17691`, no buffer). A composition with
   `+5092=0` (ramp parity even), `+3956<=62`, `+3960` large, tier repaired,
   and loop-1 count <22 would leak — but every known `+3956<=62` writer
   except alpha also writes `+3960` small. Search for a `+3956` writer
   that preserves `+3960` and leaves `+5092` untouched.
3. **`[client+8828]==1` origin** (CalcRefNum shortcut to negative/large
   `w24`) remains unresolved; it maps to `pINS+2540` — note
   `session+2540` is read in Manage (`0x2bd6746c0`, compared to 37/0) but
   no store was found in this segment's greps; decode its setter/default.
4. **PSGen `0x86a54b4` reachability:** decode `[client+8736]` bit0 (skip
   condition) and whether `[8272]` can be >=299 while loop-1 count <22
   (TuneParam sub-paths at `0x8707d48` vs `0x87081c8`).
5. Do **not** re-run the alpha+tier+N1313 NTL=2 composition casually: each
   run costs ~110s+120s of wedged session and exercises an uncontrolled
   kernel write loop. Bounded variants only (NTL>=24, or alpha<=62 at
   small N).

### 40.8 Integrity report for this append

- **Sources checked:** `all.md` through §39.6 (re-read §§30-39 for this
  append), `work/live_test_20261220/` receipts (`alpha_n17_ntl2`,
  `hex_base/alpha*`, `paired_*`, `tier256_fps99999_n1313`,
  `tier62_64_n1313`, `tier4096x17_fps16000_n1313`,
  `alpha_tier4096x17_n1313`, `alpha_tier4096x17_n1313_ntl24` logs/syslogs),
  `work/plugin2701_full.asm` (Prepare alpha/MV/aux/merged blocks,
  ManageSessionSettings tier stores, ExpectedFrameRate setter, DPB setter),
  `work/hevc_vps_rbsp_2701.asm`, `work/hevc_vps_extension_2701.asm`,
  `work/ave2_text_exec_2701_fixed.asm`, and fresh `dis.py` decodes listed in
  §40.1. Three static subagents were launched this segment; the kernel-copy
  audit, DPB data-mine, and tier audits completed and were spot-checked
  against disassembly before use; the helper-phase-2 subagent returned no
  text and the Manage/level subagent hit the free-usage limit — their
  missing pieces were re-derived locally (Manage flow, TuneParam, `54b4`)
  and are labeled accordingly.
- **Provenance:** instruction addresses/behaviors **[REPOSITORY]**; live
  dump values, callback bytes/lengths, `-17691`/`-12902` outcomes, stall
  timings, and the `410 -> 2` tier repair **[DEVICE]**; spin/leak-loop
  mechanism attribution **[INFERENCE]** from the conjunction of the
  timeout-shaped stalls with the static non-termination proof — kernel
  syslog for the alpha run was not captured (capture contained no
  AppleAVE2 lines), so the layer-loop/helper attribution, while strongly
  supported, is not directly logged.
- **Corrections to prior notes:** (i) `VPS+5092=1` alpha store is
  `[x27,#104]` with `x27=session+8132` (session+8236) — a DPB-mine grep
  initially missed it; (ii) HEVC level-6.2 sample-rate cap is ~7.13e9
  samples/s, not 6.68e8 — this makes the Manage product threshold
  reachable at small heights via `sbfx` rounding; (iii) `ExpectedFrameRate`
  plugin bound is exactly 99999 (100000 rejected live and statically).
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak is established. The alpha+tier+ramp stall demonstrates an
  uncontrolled, non-terminating kernel write loop aborted by driver
  timeout — evidence of reachability, not exploitation. Source bundle ID
  `com.nottelling.israce` (Info.plist, now v0.3.3 build 9), v0.2.2 assets,
  and release/tag state remain untouched; `login.txt`, IPAs, signing
  material, `.zsign_*`, and `work/sign_*` staging remain uncommitted.
## 41. Shortcut and `54b4` leads closed; writer enumerations complete — 2026-12-20

### 41.1 Scope

Append-only closure of two §40.7 leads, plus complete writer enumerations
for `VPS+3956/+3960/+5092`. **[REPOSITORY]** plugin/kernel disassembly;
**[DEVICE]** previously recorded live receipts only. No new live test was
run for this section, and the wedged-session composition of §40.5 was not
repeated.

### 41.2 `[client+8828]` is `EncoderUsage`; the CalcRefNum shortcut is dead

- **[REPOSITORY]** `client+8828` maps (Verify chunk map, §31.2) to
  `pSettings+5660 <- pINS+2540`. The only non-zero writers to
  `session+2540` in `plugin2701_full.asm` are the Usage setters:
  `AVE_Prop_HEVC_SetUsage` (`0x2bd7111b0`) accepts 0 (stores 0), 1 (stores
  1 at `0x2bd7115fc`), 20 (stores 20), 37 (stores 0); all other values
  return `-2004`. `AVE_Prop_AVC_SetUsage` (`0x2bd6ba24c`) is the AVC twin.
  Session creation zero-initializes `[2540]` (`0x2bd63bdb4`).
- **[REPOSITORY]** Therefore the `AVE_Work_Enc_CalcRefNum` shortcut
  (`[8828]==1 && bit0([client+9200]) && [client+9204]!=0 -> w24=[9204]-1`,
  §31.4/§38.3) requires `EncoderUsage=1` + `AllocateRVRABuffers=true`.
  But kernel `AVE_Client_CheckCommonInfo` (`0x85dcf6c..f94`, §34.5) applies
  exactly under `Usage==1 && bit0(9200)` and requires
  `([9204]-2) < 16` unsigned, i.e. `9204 in 2..17`. Hence shortcut
  `w24 in 1..16`, then the signed `min(w0,16)` clamp. **No negative or
  >=64 `w24` is reachable through the shortcut** — the check that guards
  the same condition pair closes it. With bit0(9200) clear the check is
  skipped but the shortcut is also not taken, and `CalcRefNum_Ext` paths
  return bounded small values (`AVE_DRC::calcRefNum` 1..9; the
  `Usage in {0,20,37}` add path is gated off by TuneParam's
  `[client+8292]>=2 -> 1` rewrite, §38.3).

### 41.3 `0x86a54b4` indexed writer cannot rescue `+3956` under the PTL gate

- **[REPOSITORY]** `0x86a54b4` (fresh decode `/tmp/opencode/vps_54b4.asm`):
  skipped when `w4&1` (`w4` = bit0 of `[client+8736]` from PSGen::Init);
  branch A (`c=[x1,#48]=[client+8272]>=2`) stores `([x1,#16]!=0 ? 2 : 0)`
  to `VPS+3900+4*(c-1)` — computed as `sbfiz(c<<2)-4`, i.e.
  `VPS+3896+4c` — and `4` to `VPS+3868+4c`. Branch B writes only
  `VPS+3900`.
- **[INFERENCE]** `c=15` would write `VPS+3956=0/2` while preserving ramped
  `+3960`, but `c` is the NTL-derived `[8272]` (unclamped only on
  TuneParam's fallback path `0x87081d0`, which simultaneously sets kernel
  `VPS+8=[3576]-1=14` for NTL=15). PTL's sublayer gate (`VPS+8 in 1..6`,
  enforced in the PTL writer called before the extension section) then
  fails before the layer loop. On the clamped path `c<=4` and no
  `+3956` write occurs. `c=299` (for `+5092=0/2`) needs `VPS+8=298` on
  the fallback path — same PTL failure. **Dead end.**

### 41.4 Complete writer enumerations (plugin, for `+3956/+3960/+5092`)

- **[REPOSITORY]** Grep over `plugin2701_full.asm`:
  `+3956` (`[session+7100]`): exactly 4 stores, all in
  `AVE_PrepareVideoAndSequenceHeader` — MV branch (`0x2bd64cee0`,
  `0x2bd64cff0`), alpha branch (`0x2bd64cf78`, `alpha&0xff`), merged block
  (`0x2bd64d33c`, min over layer IDs). `+3960` (`[session+7104]`): exactly
  4 stores, same branches — MV (`=3`, `=[792]-1`), merged (`=1`, twice);
  alpha branch has none. `+5092` (`[session+8132,#104]`): exactly 3 stores,
  each `strb 1` (alpha `0x2bd64cf50`, MV-common `0x2bd64d03c`, merged
  `0x2bd64d380`). No setter, Manage, or Validate writes any of the three.
  Kernel-side writers are loop-1 (`w24`, §40.3) and `0x86a54b4` (0/2/4)
  only. **The attainable-state table of §40.5/§40.7 is therefore complete
  for the current writer set:** `+3960 in 64..255` has no writer.
- **[REPOSITORY]** PTL writer tail (`0x87322ac..258c`, fresh decode
  `/tmp/opencode/ptl_writer.asm`) reads per-sublayer bytes with index
  bounded by the `VPS+8` count loop and masks every byte `&1` before
  writing — ramped bytes at `VPS+340..420` are bit-flags only, no
  indexed/stack access. Dead end.

### 41.5 Integrity report for this append

- **Sources checked:** `work/plugin2701_full.asm` (SetUsage HEVC/AVC,
  Manage `[2540]` read at `0x2bd6746c0`, PrepareVideo store greps),
  `work/ave2_text_exec_2701_fixed.asm` (`0x86a54b4` fresh decode,
  TuneParam `0x8707ca8..81f0` fresh decode, PTL writer
  `0x8732024..25ac` fresh decode, CalcRefNum/CheckCommonInfo as recorded
  in §§31.4/34.5/38.3), and live receipts cited in §40. One Manage/level
  subagent hit the free-usage limit with no output; all claims above were
  re-derived locally.
- **Not upgraded:** still no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. §40.5's stall remains an uncontrolled kernel write loop
  aborted by driver timeout. Release/tag state, source bundle ID
  `com.nottelling.israce`, v0.2.2 assets, signing material, and
  `login.txt` remain untouched; no private artifacts are committed.
## 42. TuneParam branch table, SPS/PPS/slice generation audit, MV wedge, and skip-path closure — 2026-12-20

### 42.1 Scope

Append-only. **[REPOSITORY]** = fresh `work/dis.py` decodes + two static
subagent audits (TuneParam branch table; SPS/PPS/slice generation audit)
spot-checked locally against `work/plugin2701_full.asm` /
`work/ave2_text_exec_2701_fixed.asm`. **[DEVICE]** = new live receipts
(`mv_tier4096x17_n1313`). A third subagent (RPS/slice user-data) returned
no text; its slice-generation portion is covered by §42.3's audit, and
the user-RPS setter bounds remain open (§42.5). No controlled KRW, KASLR
leak, SPTM bypass, or jailbreak is established.

### 42.2 TuneParam complete branch table (corrections to §§27.3/38.3/41.3)

- **[REPOSITORY]** Top level (`0x8707d04`): `w23=entry+20` (from
  `ConfigEUMap` `0x8709fbc` via `ConfigDLB`).
  `w23==0`: if `entry+24<2` → `0x8707e6c` (zero it, exit `0x87082f4`);
  if `>=2` → clear bits, exit. **Both sub-paths touch neither
  `[8272]` nor `VPS+8`** (the "skip path"). `w23∉{0,1}` → error exit,
  also untouched. `w23==1` → middle path below.
- **[REPOSITORY]** Defaults, no SVE properties: cfg1 (`S_AVE_Cfg` static
  image) all zero; cfg2 Runtime units (`session+2600+48*i`, set by
  `AVE_SetEncoderDefault_HEVC` `0x2bd61df10`) have `+4=-1,+8=0,+12=0`.
  So `ConfigEUMap` takes `w21<0` with `w8<1` dispatch:
  `entry+20=DecideSchedMode(client)` (`0x8709ce0`, returns 1 iff
  `[Dev+28]>1 && w28>1 && w28>w27`, cancelled if `[Dev+12]==26 &&
  [6996]==1`), `entry+24=min(dispatchA,dispatchB)`. **[INFERENCE]**
  Normal HEVC sessions take `entry+20=1` (matches all live runs where
  TuneParam effects were observed). Deterministic `entry+20=0`
  requires `Runtime+4>=0` — via property `SVESchedMode` (setter
  `0x2bd719df8`, unsigned `<2`, writes `session+2604`) — **and**
  `w8>=1` (Runtime+12, or Runtime+8 via `SVEMap` string
  `AVE_DLB_ParseCfg` `0x2bd766ae8`: `'N'->+8`, `'G'->` list count at
  `+12`); with `Runtime+4=0,w8>=1` ConfigEUMap stores
  `entry+20=0,entry+24=w8` (`stp wzr,w8` at `0x870a044`) — the crafted
  skip. Property key strings present in the plugin binary: `SVESchedMode`,
  `SVEMap`, `DLBType` **[REPOSITORY, strings]**.
- **[REPOSITORY]** Middle path (`w23==1`): `[8240]` (default `-1` from
  HEVC_Create `0x2bd63bdc4`; `SetAllowFrameReordering` true->3,
  false->0 with `[8244]=1`) decides: `[8240]<=2` or `[8244]<=2` →
  **direct** `0x8707f10` (`w9=[8272]` raw, `[8272]` untouched) →
  merge `0x87081c8`. Else encType block -> log2 loop over `[8016]` ->
  **clamp head** `0x8708110`: `w9=min_s(max-driven w9,4)`,
  `str w9,[8272]` at `0x8708160`. Merge `0x87081c8`: `w9>1` →
  `VPS+8=w9-1` (`0x87081dc`, unclamped on direct entry); `w9<=1` →
  reload `[3576]`, `VPS+8=[3576]-1` if `>=2` (unclamped), else
  untouched. Second clamp-exit store: `[8016]==[8876]` sub-path sets
  `[8272]=1` at `0x87081bc` then falls into the `[3576]` reload.
- **[REPOSITORY]** Field origins: `[3576]` <- Verify chunk2 <-
  plugin `session+74808` (memcpy site `ProcessTile 0x2bd626e6c`:
  src `session+73728+664`), sole writer
  `AVE_Prop_HEVC_SetNumberOfTemporalLayers` (`0x2bd6f4370`): signed
  `>0` only, **no upper bound in 27.0.1**. `[8272]` <- chunk1 <-
  `session+1984`; writers: default 1, Manage copy
  `[1984]=[FrameSettings+908]` if `>=1` (`0x2bd6758ec`; FrameSettings
  here is the static per-profile defaults table entry `x20`, **not**
  the VT property — small sane defaults), `SetAllowFrameReordering`
  (->1), Validate small assignments, and
  `AVE_Prop_HEVC_SetNumOfTemporalLayer` (`0x2bd7230c8`, `(v-1)<4` ->
  1..4 -> `[1984]`). `[8736]` bit0 <- `session+2448`, sole store
  `SetUserRPSForFaceTime` (`strb 1` when array count>0; never cleared).
- **[INFERENCE, corrected]** Normal first-Start path is **direct**
  (`[8240]=-1<=2`): `VPS+8=[1984]-1` with `[1984]` = Manage table
  default (small). The §38 live `VPS+8=16462` at NTL=16463 therefore
  came from the `w9<=1` exit reloading `[3576]=74808` (setter value),
  **not** from `[8272]`. `[3576]` (setter) and `[8272]` (Manage) are
  independent fields that coincide numerically only because VT feeds
  the same property into both paths. §41.3's conclusion stands
  numerically (`[8272]>=15` with `VPS+8<=6` impossible on the middle
  path) but by the direct/clamp/fallback split above, not by a single
  clamp.

### 42.3 SPS/PPS/slice generation: all bounded (audit)

- **[REPOSITORY]** PSGen::Init order fixed: loop-1
  (`client+18040`, count `[14176]`), loop-2 entries x2
  (`client+25128`/`+32412` SPSdata copies +508, count `[entry+8]`,
  fill `w24`), byte store `w24->client+8464`, HEVC_VPS ctor
  (`0x8687d4c`), `0x86a54b4` (`0x8687d98`), SPS alloc loop (7284B
  memcpy ctors + SPS-init helper `0x87328b8`), PPS/RPS ctors (constant
  memcpy 8576/3016/24024), `HEVC_RPS::Init`, then `GenerateVPS`
  (`0x868804c`) — **non-zero aborts Init; SPS/PPS generation not
  reached**. VPS gate `[VPS+8]<=6` unsigned (`0x86a5aa4`) bounds
  loop-1 to <=7 stores before any SPS generation: reachable loop-2
  fill is `SPS+508..`, <=7 dwords of `w24<=16`. Loop-2 entry-1's
  `[SPS1+8]` is the user-blob value below loop-1-overwrite threshold
  but is itself plugin-default small; NTL>=3596 would be capped by
  loop-1's `w24` overwrite to <=17 — still in-array (arrays
  `+508/+536/+564`, 7 dwords each, next scalars at `+592`).
- **[REPOSITORY]** Every SPS RBSP loop is pre-checked: PTL sublayer
  (`[SPS+8]<=6` at `0x8733130`), short-term ref pic sets
  (`[RPS+0]<=64` at `0x8733d0`, rechecked `0x873794`), delta-POC
  loops (`<=16` gates at `0x873934/0x873b34/0x873bac`), long-term
  (`<=16` at `0x87344c`), scaling-list and VUI fixed. PPS
  `GenerateAll` count `<=10` signed (`0x734e54`), PTL helper gates
  `idx<=7` (`0x7342a0`), `[+8508]<=5`, `[+104]/[+108]<=256` — all
  arrays in-allocation. SyntaxWriter UE/SE/Bits do **not** reject
  oversize values but capacity-check every byte store (`-1019`) and
  terminate. Slice generation: fixed copies/loops, clamped
  arithmetic, no SPS/PPS array indexed by slice/RPS fields;
  `HEVC_SetSliceRPS` consumes fixed FrameInfo blocks.
  **Verdict: no terminating OOB in SPS/PPS/slice generation.**

### 42.4 Init-time indexed writers and the skip path — closed by `[1984]` provenance

- **[REPOSITORY]** SPS-init helper `0x87328b8` (call `0x8688180`)
  writes `4 -> SPS+508+4*(c-1)`, `0/2 -> SPS+536+4*(c-1)`,
  `c=[client+8272]`; VPS helper `0x86a54b4` writes
  `VPS+3900+4*(c-1)`, `VPS+3872+4*(c-1)`. On the TuneParam skip path
  (`entry+20=0`) `c` retains its Verify value `session+1984`.
- **[REPOSITORY + INFERENCE]** But `[1984]` is overwritten by Manage
  from the static defaults table every Prepare (`[FS+908]>=1` ->
  `[1984]=[FS+908]`, small profile defaults), and its only other
  writers store 1 or 1..4. No VT property writes `[1984]` unbounded
  (the unbounded setter writes `74808`, which maps to `[3576]`, a
  different field). **Skip-path `c` is therefore small; the Init-time
  OOB-write candidate is not reachable with a large index.** The
  remaining skip-path effect (retained plugin `VPS+8`) is bounded by
  Validate/Prepare writes (<= `[1984]-1` small, or MV/alpha 0/1).

### 42.5 New live observation: MVHEVC composition wedges `CompleteFrames`

- **[DEVICE]** `mv_tier4096x17_n1313` (tier shape + `InputPixelFormat=
  0x34323076` accepted (getter `875704438`) + `MVHEVCVideoLayerIDs=
  arr:0,1` accepted + N=1313, NTL=2): `vt.encode` returned `status=0`
  (queued) but `vt.complete` blocked >230s with no callback; app was
  relaunched via `tools/0x1break-deploy.py --skip-install` (new pid
  1011), control server recovered, no panic, device stayed reachable.
  **[INFERENCE]** Contrary to the static prediction (MV branch
  `+3960=1` bounded), the MV composition reaches a long kernel/plugin
  spin downstream of queueing (unlike alpha's ~110s Start abort,
  `CompleteFrames` has no timeout in the harness). Exact spin site
  unresolved (no kernel syslog captured for this run); **do not
  repeat MV compositions without a kill plan**. Whether the MV setter
  actually set `[792]=2` in this run is inferred from set-acceptance
  only (no getter exists in the harness for it).

### 42.6 Remaining open items

1. User-RPS setter bounds (`AVE_HEVC_ST_RPS_RetrieveArray`
   `0x2bd6dda5c`) and kernel RPS object capacity vs user entry counts
   (`HEVC_RPS::Init` itself is pre-checked `<=64`/`<=16` per §42.3,
   but plugin-side RetrieveArray field clamps for
   `NumNegativePics/NumPositivePics/delta_poc` are unaudited).
2. MV spin site (§42.5) — needs kernel syslog capture with a bounded
   wait + app-relaunch recovery plan.
3. `SVESchedMode=0` + `SVEMap` composition to force the TuneParam
   skip path deterministically, **only** to confirm retained-field
   behavior (no large-`c` payoff expected per §42.4).
4. PSContext slice-offset arithmetic in `HEVC_VPS::Generate`
   (`[PSContext+0]` -> `w22` offset, `0x86a55ec..5618`): PSContext is
   zeroed (336B at `client+9432`) before `GenerateVPS` per §42.3;
   who increments `[PSContext+0]` across VPS/SPS/PPS Generate calls
   is unaudited.

### 42.7 Integrity report for this append

- **Sources checked:** fresh `work/dis.py` decodes (TuneParam
  `0x8707ca8..83f0`, clamp region `0x8708100..8200`, PSGen::Init
  `0x86877f4..7b00`, SPS writer `0x8732ecc..353c`, PTL writer,
  GenerateVPS `0x8688edc..8fa4`), `work/plugin2701_full.asm`
  (SetSVESchedMode/SVEMap/DLBType strings + Runtime unit defaults,
  MVHEVC setter `[792]` stores, Manage `[1984]` copy, Validate
  `[1984]` stores, NTL setters), `work/live_test_20261220/
  mv_tier4096x17_n1313.log`, and the two completed subagent audits
  (branch table; SPS/PPS/slice) spot-checked against the fresh
  decodes. The RPS subagent returned no text.
- **Provenance:** branch tables/gates **[REPOSITORY]**; MV wedge
  **[DEVICE]** (timings, recovery); skip-path closure
  **[INFERENCE]** from `[1984]` writer enumeration; `entry+20=1`
  normal-path claim **[INFERENCE]** (DevCap table values not
  extracted on-device).
- **Corrections:** §27.3's `[8292]`-clamp-on-w23=0 claim is wrong
  (skip-path exits before it); §38.3/§41.3's single-fallback mechanism
  is superseded by the direct/clamp/fallback split in §42.2; default
  `[8240]=-1` forces the direct path, making clamp a
  second-call/property-dependent state.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. Release/tag state, bundle ID, v0.2.2 assets, signing
  material, and `login.txt` remain untouched.
## 43. UserRPSForFaceTime plugin overflow audit — 2026-12-20

### 43.1 Scope

Append-only closure of §42.6 item 1 (plugin side). **[REPOSITORY]** =
`work/plugin2701_full.asm` decodes (`AVE_Prop_HEVC_SetUserRPSForFaceTime`
`0x2bd6f7aa0`, `AVE_HEVC_ST_RPS_RetrieveArray` `0x2bd6dda5c`,
`AVE_HEVC_ST_RPS_Retrieve` `0x2bd6dd5ec`) + kernel gates from §42.3.
**No live test was run for this section** (harness cannot yet build the
required nested CFArray-of-CFDictionary value; see §43.3). No controlled
KRW/KASLR/SPTM/jailbreak is established.

### 43.2 Setter and RetrieveArray: unbounded count and per-entry arrays

- **[REPOSITORY]** `SetUserRPSForFaceTime`: value must be CFArray;
  count `w24=CFArrayGetCount` checked only `>0`
  (`0x2bd6f7b08 cmp #0; b.le` error). Stores count at
  `session+74832` and `session+48840`, sets `session+2448=1`
  (kernel `client+8736` bit0 — the `0x86a54b4` skip flag, §42.2), then
  calls `RetrieveArray(array, session+48844, &session+48840)`.
- **[REPOSITORY]** `RetrieveArray`: `*count<=0` -> `-1001`. Then
  `memset(out=session+48844, 0, 356*(*count))` (stub `0x2c00e6280`,
  length `umull` at `0x2bd6ddaa0..aac`) — **no cap against the
  session allocation**. Loop bound `w23=min(*count, CFArrayGetCount)`
  (equal here), per entry `Retrieve(dict[i], out+356*i)`; any entry
  error aborts with `-1001` (entries already written remain).
  With a large user array this is a plugin-heap overflow inside
  videocodecd at property-set time (memset first, then parsed-field
  stores), before any kernel copy.
- **[REPOSITORY]** Per-entry `Retrieve` (356-byte `HEVC_SHORT_TERM_RPS`):
  `entry+48=NumNegativePics`, `entry+52=NumPositivePics` (SInt32 from
  dict, **no clamp found**); if `+48!=0`, reads dict array key and
  loops `i < (count & 0x7fffffff)` storing SInt16 at `entry+56+2*i`
  (`0x2bd6dd894..8c0`) — capacity to entry end is `(356-56)/2=148`
  halfwords, **no cap**. If `+52!=0`, loops storing SInt32 at
  `entry+104+4*i` (`0x2bd6dd958..988`) — capacity `(356-104)/4=63`
  dwords, **no cap**. Used-by flags are then derived from scalar
  delta_poc SInt16s (NEON fill at `entry+88`/`+168`, 16B). Keyword
  strings are CFString constants in the plugin image (adrp targets
  around `0x2bd6dd83c..`); exact key spellings were not extracted in
  this segment.
- **[INFERENCE]** Overflow direction is upward from `session+48844`
  (away from VPSdata at `session+3144`; toward chunk-2 copy source
  `session+74392` and aux/NTL fields at `session+74808+`). Reaching
  `session+74392` from entry *k*'s negative array needs roughly
  `(74392-(48844+356k+56))/2` elements in entry *k* (e.g. ~464 in
  entry 69). Values written are user SInt16/SInt32 elements —
  controlled 16/32-bit stores at attacker-offset positions, but in
  the **videocodecd userspace heap**, not kernel memory. Kernel-side,
  the fixed 24024-byte RPS copy (`client+59864`) truncates at ~67
  entries and `HEVC_RPS::Init`/SPS RPS loops re-gate counts
  (`<=64` entries, `<=16` delta-POCs, §42.3), so no kernel-side
  unbounded loop was found via this setter.

### 43.3 Harness limitation and next steps

- **[REPOSITORY]** The lab harness (`labVTSet`) builds flat scalars,
  flat `arr:` NSNumber arrays, and flat `dict:` dictionaries; it
  cannot currently express CFArray-of-CFDictionary with nested
  CFArray values, which `UserRPSForFaceTime` requires. A live test
  needs a harness extension (e.g. an `rps:` value builder emitting
  `[{NumNegativePics=N, NegativePocTmp=[...]}, ...]` with the exact
  key strings from the plugin image).
- **Next:** (1) extract exact dict key strings from the plugin
  binary; (2) extend harness minimally; (3) bounded live probe
  (count=70, one entry with 200 negative POCs — contained within the
  RPS array region) to confirm set-acceptance and encode outcome,
  with syslog; (4) only then escalate counts toward the chunk-2
  source region. Treat this as a videocodecd userspace-heap issue
  unless a kernel-bound copy of the overflowed fields yields a
  kernel-relevant controlled corruption (§42.6 item 4 PSContext
  audit remains open and lower priority).

### 43.4 Integrity report for this append

- **Sources checked:** `work/plugin2701_full.asm`
  (`0x2bd6f7aa0` setter segment, `0x2bd6dda5c` RetrieveArray,
  `0x2bd6dd5ec` Retrieve, `0x2bd6ddc10` slice twin for layout
  cross-check), §§40–42 writer enumerations, and kernel RPS gates as
  recorded in §42.3. The RPS subagent returned no text; this section
  is a local re-derivation.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. The overflow identified here is in the videocodecd
  plugin heap at property-set time; no kernel read/write is claimed.
  Release/tag state, bundle ID, v0.2.2 assets, signing material, and
  `login.txt` remain untouched; no live device write was performed
  for this section.
## 44. UserRPS harness builder and bounded live probes — 2026-12-20

### 44.1 Scope

Append-only follow-up to §43. **[DEVICE]** = two live probes on
v0.3.3 (hexdump+rps build); **[REPOSITORY]** = key-string resolution.
No controlled KRW/KASLR/SPTM/jailbreak is established.

### 44.2 Key strings resolved; harness `rps:` builder added

- **[REPOSITORY]** CFString keys for `AVE_HEVC_ST_RPS_Retrieve`
  resolved by length + file-cluster order around `NumNegativePics`
  (file offset `0x1af624` in `work/plugin2701/ave.videoencoder`;
  CFString objects are chained-fixup pointers, lengths 15/15/16/19/
  16/19 at the six reference sites): `NumNegativePics`,
  `NumPositivePics`, `DeltaPOCS0Minus1` (negative array),
  `UsedByCurrPicS0Flag`, `DeltaPOCS1Minus1` (positive array),
  `UsedByCurrPicS1Flag`. Prediction-branch keys (same cluster):
  `InterRefPicSetPredictionFlag`, `DeltaIdxMinus1`, `DeltaRPSSign`,
  `AbsDeltaRPSMinus1`, `UsedByCurrPicFlag`, `UsedDeltaFlag`.
- **[REPOSITORY]** `exploit/0x1break/main.m` `labVTSet` now accepts
  `rps:count=N,neg=M,pos=K,val=V`: builds CFArray of N dicts
  `{NumNegativePics:(M?1:0), NumPositivePics:(K?1:0),
  DeltaPOCS0Minus1:[SInt16 V x M], DeltaPOCS1Minus1:[SInt16 V x K],
  UsedByCurrPicS0Flag:0, UsedByCurrPicS1Flag:0}` (bounds-checked
  0..100000 in harness). Rebuilt/re-signed offline (`zsign`,
  bundle `com.nottelling.israce.<TEAM_ID>`), installed via
  `pymobiledevice3`, relaunched (pid 1011 era build; version still
  reports 0.3.3).

### 44.3 Bounded probes

- **[DEVICE]** `rps_neg200` (count=1, neg=200, pos=0, val=0; normal
  64x64 encode): set accepted, both callbacks `status=0 sb=1`
  (113/21 bytes), clean invalidate/release. The 200-element negative
  array overflows entry 0 into `session+48844+56+400` region without
  observable failure — plugin-side overflow is silent at this size.
- **[DEVICE]** `rps_neg13000` (count=1, neg=13000, val=0x1122):
  set accepted (`ok`), encode fails immediately
  `status=-12912` (callback `sb=0`), session auto-invalidated
  (subsequent `vt.invalidate` -> "no VT session", `vt.release` ok,
  `vt.list (none)`), app and control server remain alive, no panic.
  No `AVEIOP0 ERR`/`AVE ERR` lines captured (syslog capture window
  missed kernel lines again — same intermittency as §42.5).
  **[INFERENCE]** The 13000-element write reaches
  `session+74392..` (chunk-2 copy source, §43.2 arithmetic:
  `48844+56+2*12746 ~= 74392`) with `0x1122` halfwords; Prepare/
  Validate then rejects the corrupted settings before kernel Start
  (clean `-12912`, no crash).

### 44.4 Assessment

- **[INFERENCE]** The UserRPS overflow is a real videocodecd
  userspace heap corruption with controlled 16-bit values at
  controlled offsets, but escalation past the chunk-2 source region
  fails cleanly in Prepare validation, and the kernel-bound fields
  reachable from chunk 2 (`client+3160..6967`) contain no known
  unbounded loop consumer beyond `[3576]` (already property-
  controlled). Kernel-relevant chunk-1 fields (`[7036]/[7040]`,
  `[8272]`, `[8464]`) sit in `session+688..2159`, **below** the RPS
  array and unreachable by this upward overflow. Recorded as a
  plugin bug; not pursued as the KRW path without a sandbox-escape
  chain. Larger-count probes (memset `356*count`) risk videocodecd
  crash and were not run.

### 44.5 Integrity report for this append

- **Sources checked:** `work/live_test_20261220/rps_neg200.*`,
  `rps_neg13000.*` (logs + syslogs), `exploit/0x1break/main.m`
  (`rps:` builder), plugin binary strings/CFString lengths
  (`work/plugin2701/ave.videoencoder`), §§40–43.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. Device left clean (`vt.list (none)`, ping OK).
  Release/tag state, bundle ID, v0.2.2 assets, signing material
  (new `work/0x1Break-rps-signed.ipa`, `work/sign_rps/` remain
  gitignored/untracked), and `login.txt` remain untouched.
## 45. MV wedge localized; PSContext slice offset assessed — 2026-12-20

### 45.1 Scope

Append-only. **[DEVICE]** = `mv_spin_probe` live run with kernel
syslog; **[REPOSITORY]** = `HEVC_VPS::Generate` entry decode and
§42.3 PSContext facts. No controlled KRW/KASLR/SPTM/jailbreak.

### 45.2 MV composition: Prepare fails with ramp; wedge was Process-side without ramp

- **[DEVICE]** `mv_spin_probe` (tier shape + `InputPixelFormat=420v` +
  `MVHEVCVideoLayerIDs=arr:0,1` + DPB N=1313, NTL=2) completes
  immediately: encode/ callback `-17691 sb=0`, clean
  invalidate/release. Kernel syslog chain:
  `AVE_CheckExternalInSurfaces:458 tmpLayer == 0 || tmpLayer >=
  psSInfoSet->sDPB.iaData[AVE_SIIdx_Layer] | surface is not enough
  1640 0 1 2` -> `AVE_UC_Prepare ... -1019` ->
  `CreateExternalSurfaces ... -1019` -> `AVE_Client_Prepare:2628` ->
  plugin `AVE_Session_HEVC_Prepare Exit -1000`. Plugin also warns
  `kVTCompressionPropertyKey_MVHEVCViewIDs never received`.
  **[INFERENCE]** With the DPB ramp, MV Prepare fails at external
  surface accounting (layer vs DPB surface count) before Generate;
  the §42.5 wedge (>230s at `CompleteFrames`, no ramp in that
  script) is therefore a downstream Process-side MV spin when
  Prepare succeeds with default view IDs — a separate MVHEVC
  multi-layer processing hang, recovered by app relaunch, no panic.
  Do not repeat MV-without-ramp compositions.
- **[REPOSITORY]** This also means the MV branch's `+3956/+3960`
  writes (§40) are not reachable to Generate in the ramped
  composition: Prepare aborts before Start copy/Generate. MV is
  closed as a ramp-to-Generate vehicle in tested form.

### 45.3 PSContext slice offset in `HEVC_VPS::Generate`

- **[REPOSITORY]** Entry (`0x86a55ec..5618`): `v=[PSContext+0]`
  (full dword); if 0, `w22=0`. Else slice pointer =
  `PSContext+4+16*v-8` (the `csel` PAC-tagged alternate at
  `0x86a5610` is taken only on 32-bit overflow of `16*v-8`, i.e.
  `v>=2^27`, which would dereference a tagged garbage pointer);
  `w22 = dword[slice] + dword[slice+4]`, writer buffer length
  `2048-w22` at `PSContext+340+w22` (`0x86a563c..5654`, capacity-
  checked by the SyntaxWriter per §42.3).
- **[REPOSITORY]** PSContext is kernel-owned: zeroed 336B at
  `client+9432` immediately before `GenerateVPS` in Init (§42.3),
  and slice table entries are written by `AVE_PSInfo_Make`
  (`0x8699744`, called at Generate success `0x86a58e8`). No plugin
  copy reaches `client+9432` (Verify copies end at
  `client+8724..9431` chunk; `9432` is the first byte past it, in
  the zeroed region). **[INFERENCE]** `v=[PSContext+0]` is a
  kernel-maintained slice count (small), not user-controlled; the
  `v>=2^27` PAC-fault branch is unreachable from VT properties.
  Closed as a vehicle; full PSInfo_Make audit not pursued.

### 45.4 Integrity report for this append

- **Sources checked:** `work/live_test_20261220/mv_spin_probe.*`
  (log + syslog), `HEVC_VPS::Generate` entry decode
  (`0x86a55c0..56c0` fresh `dis.py`), §42.3 PSContext zeroing fact.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. Device left clean. Release/tag state, bundle ID,
  v0.2.2 assets, signing material, and `login.txt` remain untouched.
## 46. TuneParam skip-path live discriminator — 2026-12-20

### 46.1 Scope

Append-only. **[DEVICE]** = `skip_control_ntl300`, `skip_sched0_ntl300`
live runs; **[REPOSITORY]** = `AVE_DLB_ParseCfg` (`0x2bd766ae8`)
decode and NTL setter/getter field split (§42.2, re-verified live).
No controlled KRW/KASLR/SPTM/jailbreak is established.

### 46.2 ParseCfg format and skip composition

- **[REPOSITORY]** `AVE_DLB_ParseCfg` parses `<char><int>` tokens
  (strtol): `T`=1 -> unit+0 `(v!=0)`; `M`=2 -> unit+4 `(v!=0)`;
  `N`=3 -> unit+8 (range-checked `v-5` vs `#4` at `0x2bd766ccc`);
  `G`=4 -> append `v` (must be `<=3`, `0x2bd766c64`) to list at
  unit+16, `unit+12++`; `D`=0 -> select unit; `P`=5, `S`=6 modes.
  So `SVEMap="G0"` yields Runtime unit0 `+12=1`.
- **[REPOSITORY]** Skip composition used live: `SVESchedMode=0`
  (setter `0x2bd719df8`, unsigned `<2`, writes `session+2604` =
  Runtime+4; getter verified returns 0) + `SVEMap=str:G0`
  (Runtime+12=1). Per §42.2 ConfigEUMap then yields
  `entry+20=0, entry+24=1` deterministically for unit 0.

### 46.3 NTL field split re-verified live

- **[DEVICE]** `vt.set NumberOfTemporalLayers 300` and `7` both
  accepted; `vt.get NumberOfTemporalLayers` returns `1` in both
  cases. **[REPOSITORY]** Consistent with §42.2: setter
  (`0x2bd6f4370`) writes only `session+74808` (unbounded `>0`);
  getter reads `session+1984` (Manage table default = 1 here).
  Kernel `[3576]` copies the setter field; `[8272]` copies
  `[1984]`. The two diverge by construction.

### 46.4 Discriminator results (NTL=300, 64x64, Usage0, Main_5_1)

- **[DEVICE]** Control (no sched properties): both callbacks
  `status=0 sb=0` returned **immediately**; complete/invalidate/
  release clean. Interpretation per §42.2: direct path
  `w9=[1984]=1` -> `[3576]` fallback -> kernel `VPS+8=299` ->
  RBSP PTL gate (`<=6`) fail -> empty callbacks.
- **[DEVICE]** Skip composition (`SVESchedMode=0` + `SVEMap=G0`):
  set/get accepted; `encode[0]` queued `status=0`, callback[0]
  `sb=0` arrived, but `vt.complete` **blocked ~110s** before
  callback[1] `sb=0` and clean complete/invalidate/release. No
  panic; device pingable throughout.
  **[INFERENCE]** The ~110s stall (same magnitude as the §40.5
  alpha and §42.5 MV timeouts) indicates the skip composition
  reaches a different kernel state than control — consistent with
  TuneParam being skipped (kernel `VPS+8` retained at plugin value
  0/Validate value instead of fallback 299, so RBSP passes its
  `<=6` gate and generation/Process proceeds into a timeout-shaped
  stall) — but the stall site is **not localized** (kernel syslog
  capture for this run contained no AppleAVE2 lines; capture
  intermittency noted in §§40/42). The discriminator is therefore
  **divergent but inconclusive**: skip-path reachability is
  supported, not proven.
- **[INFERENCE]** Even if taken, the skip path gains no large index:
  `[8272]` retains `[1984]`=1 (§46.3), loop-1 count is the retained
  plugin `VPS+8` (small), and §42.4's closure stands. The stall is
  recorded as a further timeout-shaped kernel hang composition;
  do not repeat without syslog capture + relaunch recovery.

### 46.5 Integrity report for this append

- **Sources checked:** `work/live_test_20261220/skip_control_ntl300.*`,
  `skip_sched0_ntl300.*` (logs; syslog contained no kernel AVE lines),
  ParseCfg decode (`0x2bd766ae8` segment), NTL getter live check,
  §§40–45.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. Device left clean. Release/tag state, bundle ID,
  v0.2.2 assets, signing material, and `login.txt` remain untouched.
## 47. AVC generation closed; attainable-state table final — 2026-12-20

### 47.1 Scope

Append-only. **[REPOSITORY]** = fresh decodes of AVC SPS generation
(`0xfffffff00857d59c` Generate, `0xfffffff00857dc60` RBSP writer) and
PSGen encType dispatch (`0x86879a0..7b04`). **[DEVICE]** = capture
timing analysis for §46. No controlled KRW/KASLR/SPTM/jailbreak.

### 48. Live device run from hackintosh — 2026-12-25

- **[DEVICE]** Physical iPhone 15 Pro Max (`iPhone16,2`, `D84AP`, A17 Pro),
  iOS 27.0.1 `24A446`, connected at `192.168.1.37`. The 0x1Break v0.3.3
  (build 9) app is installed and running (PID 660, confirmed via control
  server). Signed offline with zsign v1.1.3 using local provisioning profile.
- **[DEVICE]** App control server responsive: `status` returns `busy=0 running=-`.
- **[DEVICE]** Current live test targets with app open:
  - `run sanity` / `run live` / `run stale` — standard IOSurface race checks.
  - `run v33 32` — 32-attempt v33 stale-orchestration probe.
  - `run ave 16463` — AppleAVE2 NTL=16463 trigger (panic-capable; capture
    panic receipt before running).
  - `run ave 1775` — safe AVE temporal-layer probe (w24=1, smaller N).
  - `run dpbreq 0x80000000` — DPBRequirements with negative count under
    Usage=0 (already validated in §35 live runs).
- **[REPOSITORY]** From the hackintosh host, the following are available for
  on-device execution via `tools/0x1break-ctl.py` or `tools/0x1break-deploy.py`:
  - Build and re-sign new IPA variants (Theos `make` in `exploit/0x1break`).
  - Wi-Fi sideload via `tools/0x1break-install.py` (credentials in
    `login.txt`, pair via netmuxd at `:23230`).
  - Autonomous build/install/relaunch via `tools/0x1break-deploy.py --build --host 192.168.1.37`.
  - Remote control commands: `run <check> [args]` through the control server.
  - Syslog capture via `pymobiledevice3 syslog live --usbmux ...` (currently
    netmuxd repaired and listening).
- **[INFERENCE]** The app is running on device but no new KRW/KASLR/SPTM
  bypass or jailbreak has been established from this session. The primary
  research path remains AppleAVE2 CVE-2026-112705 temporal-layer OOB fill
  (section §§0–39), with the confirmed panic at NTL=16463/w24=1 and the
  kernel check rejection at `AVE_Client_CheckCommonInfo:772` (range [2,17])
  when Usage=1. Usage=0 bypasses that check, allowing the malformed settings
  into Prepare/Process ( §35 live receipts ), but no controlled read/write
  primitive has been derived from the accepted client+9204=0x80000000 /
  client+7992 state.
- **Next immediate steps (from hackintosh host):**
  1. Run `./tools/0x1break-ctl.py run sanity` to confirm device state.
  2. Run `./tools/0x1break-ctl.py run live` for the IOSurface Live Oracle.
  3. Run `./tools/0x1break-ctl.py run v33 32` for the v33 stale probe.
  4. If running AVE triggers, capture panic receipts immediately via the
     control server `log` command before rebooting.
  5. Explore the Usage=0 / client+9204=0x80000000 / Quality=0 path ( §35 )
     with new callback/float syntax from v0.3.3 build.
  6. Attempt the AVE probe (`run ave <n> [profile]`) with small N values
     first (e.g. `run ave 1775`) to map the panic boundary.
  7. Investigate whether the `client+7992` bit-18 lead ( §33.5 ) or the
     `client+9204` consumer chain ( §33.6 ) can be married to the AVE fill
     loop for a combined primitive.
- **Status warning (must remain):** no controlled kernel read/write, no KASLR
  leak, no SPTM bypass, and no jailbreak are demonstrated. The only confirmed
  kernel effect is the fixed-start small-constant fill loop in
  `AVE_PSGen::Init` (CVE-2026-112705) plus the four-byte write past the
  copied settings blob onto the first surface-pool pointer. All hypotheses
  remain unproven until live device testing is completed.

This section appends the hackintosh live-device context and does not modify
§§0–47. The app is currently open on the phone at 192.168.1.37.

## 49. KRW path analysis and required live experiments — 2026-12-25

### 49.1 Goal: controlled kernel read/write

The primary objective of the 0x1Break project is a **controlled kernel read/write
(KRW) primitive** on iPhone 15 Pro Max (`iPhone16,2`, A17 Pro), iOS 27.0.1
`24A446`. No such primitive exists yet in this repository. Every section until
this point documents hypotheses, live receipts, and dead ends — all leading toward
this goal.

### 49.2 The two research arcs converging on KRW

This project maintains two parallel research arcs that could each independently
yield KRW, or whose combination might be required:

#### Arc 1: AppleAVE2 CVE-2026-112705 temporal-layer OOB fill

- **Confirmed effect:** `AVE_PSGen::Init` writes `N` dwords of `w24` starting at
  `client+0x4678`, where `N = [client+14176] + 1` (NTL from VideoToolbox) and
  `w24 = min(CalcRefNum, max(CalcMaxDpbSize,1)-1)` controlled by profile.
- **Confirmed panic:** `NTL=16463`, `w24=1` overwrites `client+0x147b0` (first
  surface-pool slot low dword), causing `AVE_SurfacePool::Uninit(0x1)` panic with
  fault `x19=0xf`, `x0=0x67` (reproduced twice at different KASLR slides).
- **Confirmed bypass:** `Usage=0` (`client+8828 != 1`) skips the `2..17` DPB count
  range check at `AVE_Client_CheckCommonInfo:772`, allowing malformed settings
  into Prepare/Process (validated in §35 live receipts with `callback status=0`,
  no panic).
- **Open question:** Does the OOB fill + Usage=0 bypass give us a **controlled
  pointer/value write** somewhere in the kernel? The fill is fixed-start with
  small constant `w24 ∈ 0..16` (or negative via `SetDPBRequirements` 0x80000000
  candidate, blocked by TuneParam clamp). We need to identify a consumer that:
  (a) reads or writes a pointer/value at an address derived from the filled
  region, (b) without an overriding bounds check, (c) that gives us read or
  write of arbitrary kernel memory.

**Critical consumers to audit (from §§31–44):**
- `client+9204` (= `NumberOfFrames` after `SetDPBRequirements`): 8+ literal
  loads, but all consumers are bounded (clamp to 16, `CalcRefNum` 1..9, or
  reject at kernel check). The only "accepted" negative value is `0x80000000`
  with `AllocateRVRABuffers=true`, but this is rejected at
  `AVE_Client_CheckCommonInfo` when Usage=1, and accepted when Usage=0 but
  then consumed by `CalcRefNum` which clamps `0x80000000-1 → 16`.
- `client+7992` (= bit 18 of `pINS+1704`, mapped via `pINS+2912 → pSettings+6032 → client+9200`):
  loads at 9 sites, not yet tied to a consumer that produces OOB.
- Surface-pool slot 0 at `client+0x147b0`: overwritten by loop-1 when
  `NTL ≥ 16463` and `w24=1`. Teardown calls `AVE_SurfacePool::Uninit(0x1)` and
  panics. If we can overwrite it with a **controlled value** (not just `0x1` or
  `0x0`), and if teardown processes it as a pointer, we might get a write.
- `VPSdata+3956` (`+3960`) at offsets 3872+: loop-1 writes `w24` starting at
  `client+0x4678`; index 21 = `VPS+3956`, index 22 = `VPS+3960`, index 305 =
  `VPS+5092` (extension flag). The `vps_extension` helper reads bit 0 of
  `VPS+5092`, and rows 64+ can write beyond VPSdata. But `w24 ≤ 16` in all
  decoded paths, and `VPS+3960` is overwritten with small values by loop-1.
  To get OOB via this path we need `VPS+3960 ∈ [64,255]` or negative (`0xffffffff`),
  but no writer produces these values independently after loop-1.
- `HEVC_VPS::vps_extension` helper: phase 1 OOB loop (`0x86a6378..0x86a63dc`)
  reads matrix bits and writes bytes to `HEVC_VPS+24 + (u8(w10)<<6) + u8(w9)`.
  With `VPS+3960 ≥ 64` it can write beyond the VPS object into adjacent heap.
  But no known path sets `VPS+3960 ≥ 64` after loop-1 overwrite.
- **MCTF/LRME setters** ( §36.6 ): `SetLRMERSPassNum`, `SetMCTFEdgeCount`,
  `SetMCTFEdgeThresh`, `SetMCTFMaxNextRefNum`, `SetMCTFRampUpFrameNum` — all
  reject values with bit 31 set (`-1001`), but smaller values pass through to
  `pINS` and then into the client blob. These could potentially write
  controllable values into fields that later consumers read.

#### Arc 2: IOSurfaceRootUserClient registry race (CVE-2026-112477)

- **Confirmed:** Race in `register`/`remove_by_owner` can produce a stale node
  with dangling `owner` pointer. Walker calls `_sendAsyncResult64` using stale
  node fields and dangling owner. If owner address is reclaimed by a live UC,
  the notification contains stale-data leak.
- **Blocked by:** iOS 27.2 fix sets sticky `owner+0xf1 = 1`, preventing later
  `register` for that UC. No moresenders teardown (`v3.0–v3.2`) cannot fire
  while in-flight selector-17 calls exist. v3.3–v3.6 normal-close window race
  produced no stale hit; v3.6 proved held target calls were counted past
  `__ipc++` (post-`__ipc++`), not parked in the uncounted gap.
- **Open question:** Can we reliably park a selector-17 caller in the
  uncounted pre-`__ipc++` gap (between outer lookup/CHECK and
  `callExternalMethod`'s `__ipc++`), so that `remove_by_owner` sweeps before
  the caller's `register` inserts a node? If so, can we reclaim the owner slot
  with a same-type UC bearing useful fields at `+0xd8`/`+0x108`/`+0x110`/
  `+0x118` for a kernel pointer leak? Or can a cross-type reclaim in bucket 368
  give us an object with useful fields?
- **Current status:** No stale node hit in any device run (v3.3–v3.6). The gap
  remains unparked. Next: instrument which pre-`__ipc++` step (lookup/CHECK,
  filterLock, optional filter callback, OOL descriptor) a target occupies when
  frozen, and log the exact sentinel init failure reason.

### 49.3 The missing link: what converts OOB fill + bypass into KRW?

The **critical unanswered question** is: what consumer of the AppleAVE2-filled
region gives us a **controlled read or write of arbitrary kernel memory**?

Current state of candidates:

| Consumer | Status | Next step |
|---|---|---|
| `client+9204` loads (8 sites) | All bounded (clamp, calcRefNum); no unbounded consumer found | Decode every `ldr ..., [client+9204]` site; determine if any uses it as pointer/index without clamp |
| `client+7992` bit 18 loads (9 sites) | Not yet tied to a consumer that produces OOB | Decode each load site; test if bit-18 enables a write path |
| Surface-pool slot 0 at `client+0x147b0` | Overwritten with `0x1` (panic) or `0x0` (no panic); `Uninit(0x1)` panics | Overwrite with other values (e.g. `0x2..0xf`) and observe teardown behavior; does `Uninit` use the value as pointer? |
| `VPS+3956` / `VPS+3960` / `VPS+5092` | `w24 ≤ 16` after loop-1; `VPS+3960 ≥ 64` would enable OOB helper but no writer | Search for other writers to `VPS+3960` outside loop-1 (setters, Manage, Validate branches) |
| `vps_extension` helper phase 1 OOB loop | Reads matrix bits, writes to `HEVC_VPS+24 + idx*64 + col`; needs `VPS+3960 ≥ 64` | Decide if any writer can set `VPS+3960 ∈ [64,255]` without triggering infinite loop or canary failure |
| MCTF/LRME pINS fields | Small values pass through; no OOB consumer identified | Audit MCTF/LRME consumer kernel checks for unbounded use of stored fields |
| `SetDPBRequirements` + `Usage=0` | Gets past kernel check; `client+9204=0x80000000` accepted into Prepare/Process | What does Process do with this state? Decode `AVE_Client_Process` consumers of `client+9204` |

### 49.4 Required live experiments from hackintosh (192.168.1.37)

To make progress toward KRW, the following live device experiments should be
run from the hackintosh host. Prioritized in order of likelihood:

1. **`run ave 1775`** — Safe AVE probe with NTL=1775. Map exactly which NTL
   values cause panic vs. no-panic. This defines the boundary of loop-1 reach
   and helps identify viable `N`/`w24` combinations.

2. **`run ave 16463` with panic capture** — Reproduce the confirmed panic,
   then immediately run `log` via `0x1break-ctl.py` to capture the full
   panic receipt (`slide`, `pc`, `lr`, `x19`, `x0`, panic strings). This gives
   the exact fault site for post-mortem analysis.

3. **`run dpbreq 0x80000000` under Usage=0** (v0.3.3 float:`int:` syntax) —
   Validate that `SetDPBRequirements` with `NumberOfFrames=0x80000000`,
   `AllocateRVRABuffers=true`, `DPBPixelFormat=0x34323076` passes
   `AVE_Client_CheckCommonInfo` under Usage=0, then encodes two frames.
   Capture syslog to see if `client+9204=0x80000000` reaches any consumer
   that uses it as a pointer or length.

4. **`run dpbreq` with Quality=0/float:** — From §35, `Quality=float:0.5` gave
   two callbacks with `sb=1` bytes. Does varying Quality change what kernel
   consumers of `client+9204` execute? Does Quality=0 vs. Quality=1 change
   the code path?

5. **`run mctf <value>`** — Activate MCTF/LRME setters with values 0, 1, 2,
   3, 20, 37. Capture syslog for `-1001` rejections vs. acceptance. If accepted,
   does the encode/complete path read back the stored value? Can we set a
   value that later consumer reads as a pointer/length?

6. **`run rps <count> <neg> <pos> <val>`** — From §44, the UserRPS overflow
   writes controlled 16-bit values at controlled offsets in the plugin heap.
   Does any field written by RPS later reach the kernel via the `client+9200`/
   `client+9204` path? Even if contained in plugin heap, does it combine with
   the AVE fill to cross the boundary?

7. **`run svsched 0` + `run sve map G0`** — Force the TuneParam skip path
   (§46.2). This retains `VPS+8` at the plugin value (0) instead of falling
   back to `[3576]-1` (299). Does this change what happens with the AVE fill
   loop? The skip path is a different code branch through PSGen::Init.

8. **Combine AVE + IOSurface race** — Run `run ave <n>` while simultaneously
   running the IOSurface stale-orchestration (`run v33 32`). Can the AVE fill
   and the stale node co-exist to produce something neither can produce alone?
   The two arcs (AVE fill + IOSurface race) are the project's two parallel
   KRW paths.

### 49.5 Hypothesis: Combined AVE fill + client+9204 write = KRW

**Hypothesis:** If `SetDPBRequirements` with `NumberOfFrames=0x80000000`,
`AllocateRVRABuffers=true` under `Usage=0` accepted into Prepare/Process, and
if the **Process** stage reads `client+9204` as a length/size parameter (not
just as a clamp operand), the accepted `0x80000000` could give us a large
allocation size or copy size that overflows into kernel memory.

**Evidence against:** All decoded consumers of `client+9204` clamp or bound the
value (`CalcRefNum` clamps to 16, kernel check rejects [2,17], etc.). But
these consumers were decoded in the **Prepare** path; Process may have
different code. The §35 live runs showed Process succeeded (callbacks with
`sb=1` bytes, no `-1015` QP-map error) when `Quality=0` was set, but the
callback carried no kernel-pointer leak — only output frame metadata.

**Needed test:** Run `run dpbreq 0x80000000` with `Quality=0` and capture
full syslog including all AppleAVE2 lines. Then single-step the kernel
disassembly at `AVE_Client_Process` to see which `client+9204` loads execute
and what they do with the value. If any `ldr ... [client+9204]` in Process
uses the value as a pointer, size, or index without a subsequent clamp, we
might have a write primitive.

### 49.6 Hypothesis: Surface-pool overwrite + controlled teardown = KRW

**Hypothesis:** If loop-1 overwrites `client+0x147b0` (surface-pool slot 0) with
a value **other than 0x0 or 0x1**, and if `AVE_SurfacePool::Uninit` processes
that value as a pointer (e.g., dereferences it, adds an offset, passes to
`iokit`, etc.), we might get a kernel write.

**Evidence:** With `w24=1`, `NTL=16463` overwrites slot 0 with `0x1`, and
`Uninit(0x1)` panics with `x19=0xf`, `x0=0x67` (fault at `0x67` because
`this = 0xf`, `add x0, x19, #0x58 → x0 = 0x67`). The panic confirms the
value is dereferenced.

**Test:** Overwrite slot 0 with `0x2`, `0x3`, … `0xf` (while keeping `NTL ≥ 16463`
and `w24=1`). Does each value produce a different panic address? If `0x2`
gives fault at `0x68`, `0x3` at `0x69`, etc., we're dereferencing the value
as a pointer base. If we can make it point to a kernel text address or a
controlled data address, we might get a write.

But: loop-1 only writes `w24` dwords, and `w24 ∈ 0..16` in all decoded
paths. To get `w24 ∉ {0,1}` we need a profile or DPB settings that produce
a larger `w24`. `HEVC_Main_5_1` gives `w24=1`; `HEVC_MainStill_4_0` gives
`w24=0`. What profile/properties give `w24 ∈ 2..16`? This depends on
`CalcRefNum` and `CalcMaxDpbSize` values.

### 49.7 Section integrity

- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or jailbreak
  established. This section documents the analysis path and required live
  experiments only.
- **Required from hackintosh:** Live device runs via `0x1break-ctl.py` at
  `192.168.1.37`, syslog capture, panic receipt capture.
- **Provenance:** Analysis derived from §§0–48 of `all.md`, decoded
  disassembly in `work/`, and live receipts in `work/live_test_*`:
  `[REPOSITORY]` for instruction addresses/behaviors, `[DEVICE]` for syslog
  outcomes, `[INFERENCE]` for gap judgments.
- **Next:** Execute the prioritized live experiments (items 1–8) from the
  hackintosh host and record results in `all.md` §49 addenda.

This section appends the KRW path analysis and does not modify §§0–48.

### 47.2 AVC path

- **[REPOSITORY]** PSGen::Init encType dispatch: `==1` (AVC) computes
  `w24=min(w25, AVC_CalcMaxDpbSize(...))` (`0x86879bc..9dc`) and goes
  **directly** to the byte-store tail (`0x8687ad4`:
  `strb w24,[client+11852]`) — **no fill loops at all** (loop-1/2 are
  HEVC-only, `encType==2` at `0x86879e0`). `==3` stores
  `strb w25,[client+8464]` (`0x8687aa8`) and likewise skips loops;
  `GenerateVPS` dispatch (`0x8688f6c..88`) returns early for
  encType 1/3 (`w21=0` at `0x8688f7c`) and only calls
  `HEVC_VPS::Generate` for `==2`.
- **[REPOSITORY]** AVC_SPS::Generate (`0x857d59c`) is logging +
  writer alloc + RBSP call (`0x857d878` -> `0x857dc60`). RBSP writer
  scalar gates include profile_idc `<=56` unsigned (`0x857dd4c cmp #56;
  b.hi` fail) and chroma_format_idc `<8` (`0x857ddf0 cmp #8; b.hs`
  fail) before any loop; remaining loops are the standard fixed
  scaling-list/HRD structures with small plugin-written counts.
  DPB ramp values (~500+) in profile/chroma fields fail these gates
  immediately; plugin Prepare repair of AVC SPS fields is analogous
  to HEVC but leaves only bounded counts. **AVC closed** as a
  ramp-to-OOB vehicle (no fill loops, early scalar gates).

### 47.3 Skip-stall capture lesson

- **[DEVICE]** The §46 skip run's kernel syslog contains no
  AppleAVE2 lines because capture was stopped ~62s in, before the
  ~110s wedge resolved; the `syslog.err` copy is byte-identical to
  the `.log` (pymobiledevice3 writes both). `idevicesyslog` over the
  custom netmuxd unix socket does not connect (`idevice_id -l`:
  "Unable to retrieve device list" with `USBMUXD_SOCKET_ADDRESS`
  set; waits without it). Future stall localization must run
  `pymobiledevice3 syslog live` for >=150s spanning the resolution
  and grep both output files. Not re-run: all observed stalls are
  timeout-shaped with no buffer delivery, so localization has low
  marginal value for the KRW goal.

### 47.4 Final attainable-state table (VPS extension route)

| `VPS+3960` source | Range | Extension outcome |
|---|---|---|
| DPB ramp (alpha preserves) | >=1046+B1 (>255) | layer loop reads OOB; helper phase-1 **non-terminating spin** (§40.5) |
| Loop-1 (`w24`) | 0..16 | bounded, in-bounds |
| MV (`[792]-1`) / aux / merged | 1 or 3 | bounded |
| CalcRefNum shortcut | 1..16 (CheckCommonInfo-capped, §41.2) | bounded |
| `54b4` indexed | 0/2/4 (c<=4 by TuneParam, §42) | bounded |
| Needed for terminating OOB | **64..255** | **no writer exists** (§§41–42 enumerations) |

- **[INFERENCE]** The VPS `vps_extension` route is exhausted barring
  a new writer discovery: every writer of `+3956/+3960/+5092` in
  plugin and kernel is enumerated, and the conjunction
  (`+3956<=62` ∧ `+3960∈[64,255]` ∧ tier repaired ∧ `VPS+8<=6`)
  is unattainable. Remaining observed kernel effects are
  timeout-shaped hangs/spins (alpha+ramp spin, MV Process wedge,
  skip-path stall) with no sample delivery, plus the videocodecd
  userspace heap overflow (§§43–44). **No controlled kernel
  read/write has been achieved.**

### 47.5 Integrity report for this append

- **Sources checked:** fresh decodes `0x857d59c..e600`
  (`/tmp/opencode/avc_sps_gen.asm`, `avc_sps_rbsp.asm`), PSGen
  dispatch segment `0x86879a0..7b04`, §46 receipts and capture
  files, `idevice_id -l` probe output.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. Device left clean. Release/tag state, bundle ID,
  v0.2.2 assets, signing material, and `login.txt` remain untouched.
## 48. Allocator descriptors, spin adjacency, and consolidation — 2026-12-20

### 48.1 Scope

Append-only. **[REPOSITORY]** = fresh `PSGen::Init` segment decodes
(`0x8687b00..7e00`) and allocator-descriptor reads from the
27.0.1 kernelcache. No controlled KRW/KASLR/SPTM/jailbreak.

### 48.2 PSGen allocation order and descriptor sizes

- **[REPOSITORY]** Allocator calls use descriptor table at
  `0xfffffff007e2d8b0 + 64*n` (via `0x873ba48` =
  `kalloc_data_require` chain, §31.2). Decoded entries (64B each;
  size dword at `+44`): AVC SPS/PPS descriptors at `+2224/+2288/+2352`
  show size word `0x20` at `+44` with flags word `0x64` at `+40`
  (descriptor layout differs from HEVC entries; AVC object sizes are
  descriptor-driven elsewhere — not pursued, AVC closed in §47).
  HEVC_VPS descriptor at `+2416` (`0xfffffff007e2d970`): flags
  `0x64` at `+40`, **size `0x1018` (4120) at `+44`** — matches the
  constructor's 4096-byte zeroing at `this+24` (§30.2).
- **[REPOSITORY]** Allocation order in HEVC Init: HEVC_VPS (4120)
  first at `0x8687d28`, then SPS objects loop (7284B memcpy ctors),
  8576B PPS, 3016B PPS, 24024B RPS (§42.3) — all different size
  buckets from 4120. KeyFrame helper at `0x8687d70` is called between
  VPS ctor and `0x86a54b4` (args `x1=client+8224`, `x2=[client+7076]`,
  `x3`=helper result, `w4=bit0([client+8736])`).

### 48.3 Spin-write adjacency assessment

- **[INFERENCE]** Helper phase-1 heap writes (alpha+ramp spin,
  §40.5) target `HEVC_VPS+24+R*64+col` for `R=64..255`, i.e.
  object offsets `4120..16406` — past the 4120-byte request into
  same-bucket (4120-class) neighbor allocations in the zone page
  and beyond. Neighbors are not AVE's own SPS/PPS/RPS objects
  (different buckets, allocated afterward); they are
  system-wide same-class allocations with no VT control over
  identity or content. Write values are column indices
  `0..62` (alpha=62) / popcounts `0..63` to the caller stack.
  The spin never returns (driver timeout abandons it), teardown
  survived in all observed runs, and no heap-grooming API is known
  from VT to place a chosen object after HEVC_VPS. **Not a
  controllable primitive without a separate heap-adjacency
  research effort** (e.g. identifying same-bucket neighbors via
  repeated spin+panic outcomes — destructive and slow).

### 48.4 Consolidated primitive inventory (end of 20.12 session)

| Effect | Trigger | Delivery | Assessment |
|---|---|---|---|
| Kernel write spin (§40.5) | alpha=1 + tier shape + N=1313 ramp, NTL=2 | none (timeout `-17691`) | uncontrolled cyclic small-byte writes; DoS-grade |
| Loop-1 slot0 overwrite (§38) | NTL=16463, w24=15/16 | teardown panic | known geometry, crash only |
| Plugin heap overflow (§§43–44) | UserRPSForFaceTime nested arrays | videocodecd userspace | controlled 16-bit stores, wrong process |
| MV Process wedge (§42.5) | MVHEVC w/o ramp | hang >230s | availability only |
| Skip-path stall (§46) | SVESchedMode=0 + SVEMap G0 + NTL=300 | ~110s stall, `sb=0` | site unlocalized |
| Tier repair (§40.2) | 4096x17 + fps16000 + Main_6_2 | `VPS+20: 410->2` | useful enabler, no corruption alone |

### 48.5 Integrity report for this append

- **Sources checked:** fresh decodes `0x8687b00..7e00`
  (`/tmp/opencode/psgen_init3.asm`), descriptor reads at
  `0xfffffff007e2d8b0..970` via `work/dis.py` Kernel reader,
  §§40–47.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. Device left clean. Release/tag state, bundle ID,
  v0.2.2 assets, signing material, and `login.txt` remain untouched.
## 49. Kernel RPS Init/update audit: wrap trick closed — 2026-12-20

### 49.1 Scope

Append-only audit of the kernel side of the UserRPSForFaceTime path
(§§43–44 plugin side). **[REPOSITORY]** = fresh decodes
`HEVC_RPS::Init` (`0xfffffff008736950`),
`update_sps_rps_internal_variables` (`0xfffffff008736c80`),
`short_term_ref_pic_set` (`0xfffffff00873376c`). No live test run for
this section. No controlled KRW/KASLR/SPTM/jailbreak.

### 49.2 Findings

- **[REPOSITORY]** `HEVC_RPS::Init`: user-RPS branch (stack-arg byte
  at `x29+16` != 0) gates entry count `[RPSobj+0] <= 64` unsigned
  (`0x736990 cmp #64; b.hi` -> `-1001` at `0x736a6c`), then per entry
  calls `update_sps_rps_internal_variables(entry)` (356B stride).
- **[REPOSITORY]** Update helper: prediction-flag entries
  (`entry+0` bit0) take the error/exit path at `0x737078`.
  Otherwise `NumDeltaPocs = entry+48 + entry+52` (signed 32-bit add,
  wraps) stored at `entry+352` (`0x736cb4..cc0`). Gate at
  `0x736dbc`: `cmp [352],#16; b.gt` (signed) and `cmp #1; b.lt` —
  a wrapped negative sum **passes** the `>16` check. The following
  loop (body `0x736e00`, tail `cmp x25,x8; b.lt` at `0x737068`,
  signed, bound = `[352]`) then executes **at most one iteration**
  for a negative bound (do-while body once, `1 < negative` false).
  No unbounded iteration; reads/writes are `entry+56+2i`,
  `entry+88+i`, `entry+104+4i`, `entry+168+i`, `entry+192+i`,
  `entry+208+i`, `entry+224+4i`, `entry+288+4i` for `i<=15` in the
  non-wrapped case — all inside the 356B entry.
- **[REPOSITORY]** SPS writer `short_term_ref_pic_set` independently
  gates the **individual** counts unsigned: `entry+48 <= 16`
  (`0x733b34 cmp #16; b.hi`), `entry+52 <= 16` (`0x733bac`), plus
  signed `[352]>16` (`0x733934`). The wrap trick (`NumNeg=0x7fffffff,
  NumPos=2`) fails the unsigned per-count gates. Writer SyntaxWriter
  capacity checks (`-1019`) bound emission regardless (§42.3).
- **[INFERENCE]** Kernel RPS consumption of user dict values is
  bounded on every path: entry count `<=64`, per-entry delta counts
  `<=16` (unsigned, direct fields), signed-sum loops exit
  immediately on wrap. The §44 plugin overflow remains userspace
  only; no kernel read/write/leak via UserRPS was found.

### 49.3 Integrity report for this append

- **Sources checked:** fresh decodes `/tmp/opencode/rps_init.asm`,
  `rps_update.asm`, `sps_st_rps.asm` (via `work/dis.py` on
  `inputs/27.0.1_24A446.kernelcache.decoded`), §§42–44.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. Release/tag state, bundle ID, v0.2.2 assets, signing
  material, and `login.txt` remain untouched.
## 50. Descriptor scan, videocodecd crash boundary, MV wedge localization — 2026-12-20

### 50.1 Scope

Append-only. **[REPOSITORY]** = allocator-descriptor table scan
(`0xfffffff007e2d8b0 + 64*n`, 300 entries) and PSGen free-path
decodes. **[DEVICE]** = `rps_c70n500` crash probe and
`mv_wedge_long` 240s capture. No controlled KRW/KASLR/SPTM/jailbreak.

### 50.2 Descriptor table: HEVC_VPS is the only 4120-class AVE object

- **[REPOSITORY]** Scanning 300 descriptors (size dword at `+44`):
  exactly two entries have size `0x1018` — index 3
  (`0xfffffff007e2d970`, the HEVC_VPS allocation at `0x8687d28`) and
  index 11 (`0xfffffff007e2db70`). Index 11's uses
  (`0x8687640`, `0x8688a58`) are **free calls** (`0x873b9e8` with the
  object pointer in `x1`, then `[PSGen+40]=0` / `[PSGen+56]=0`) — i.e.
  the HEVC_VPS destructor path, same size class. PSGen's own
  descriptor (`0x8687...` InitComponents alloc at `0xe2e730`) has
  size `0x60` (96 bytes). **No other AVE allocation shares the
  4120 bucket**; spin-write neighbors (§48.3) are system-wide
  same-class allocations, not groomable from VT. Closed.

### 50.3 UserRPS count=70/neg=500 crashes videocodecd

- **[DEVICE]** `rps_c70n500` (count=70 dicts, each neg array 500,
  val=0): set accepted by VT, then videocodecd (pid 1017) crashed
  during the run — kernel syslog: `videocodecd[1017] Corpse allowed
  1 of 5` + ReportCrashService corpse capture; encode callback
  `-12912 sb=0`, session auto-invalidated, app control server
  unaffected (ping OK, clean release/list afterwards). Contrast
  §44: count=1/neg=13000/val=0x1122 reached `session+74898`
  without crashing (clean `-12912` at encode). **[INFERENCE]** The
  crash boundary lies in the `session+48844+356*70` memset/spill
  region (~`session+73392..74462`): either the 24,920-byte memset
  plus per-entry spills corrupt a pointer-bearing field in that
  range, or entry 69's spill (`+74462`) crosses the session
  allocation. Either way: confirmed plugin heap corruption with a
  hard crash at moderate counts; kernel-bound chunk-2 fields
  remain unreachable in practice because Prepare validates/
  rewrites them and the surviving field (`[3576]`) is already
  directly property-controlled.

### 50.4 MV wedge localized downstream of Start

- **[DEVICE]** `mv_wedge_long` (same MV no-ramp composition as
  §42.5, 240s syslog capture): kernel DumpInfo at Start shows
  `ID: 1690 Enc Type: 2 Mode: 1 View: 2 Layer: 2`, properties incl.
  `MVHEVCVideoLayerIDs 0 1`, `InputPixelFormat 0x34323076`,
  `FrameRate: 16000`; then `AVEIOP0: FW: AppleAVE2FW-9013.45.2`;
  **no further AVE kernel lines for 240s+** while
  `vt.complete` remained blocked (client timeout 240s; server
  script still busy at 270s, recovered by app relaunch pid 1051,
  `vt.list (none)`, no panic). **[INFERENCE]** Start/Generate
  complete (DumpInfo is printed by Start after PSGen Init);
  the hang is in Process/FW submission for the 2-layer MV session
  with default ViewIDs — consistent with a wait on second-layer
  input/surface that the single-frame harness never supplies, or a
  kernel Process spin. A static audit of the MV Process path +
  ViewIDs defaulting was launched; result pending at append time
  and must be re-checked before use.

### 50.5 Integrity report for this append

- **Sources checked:** descriptor scan output (300 entries),
  free-path decodes at `0x8687640`/`0x8688a58`,
  `work/live_test_20261220/rps_c70n500.*` (log + syslog incl.
  corpse lines), `mv_wedge_long.*` (log + 46MB syslog, AVE tail),
  §§40–49.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. Device left clean after relaunch. Release/tag state,
  bundle ID, v0.2.2 assets, signing material, and `login.txt`
  remain untouched.
## 51. Skip-path stall localized: FW wait + SKIP CMD timeout — 2026-12-20

### 51.1 Scope

Append-only correction/localization of §46. **[DEVICE]** =
`skip_long` 170s capture (filtered AVE lines committed;
full 21MB capture retained locally only). **[REPOSITORY]** = §42.2
branch table. No controlled KRW/KASLR/SPTM/jailbreak.

### 51.2 Findings

- **[DEVICE]** Skip composition (`SVESchedMode=0` + `SVEMap=G0` +
  NTL=300, 64x64) with long capture: kernel logs
  `HEVC_VPS::video_parameter_set_rbsp:969 | failed -1001` and
  `HEVC_VPS::Generate:109 | failed to generate VPS 0 -1001` at
  Start — i.e. GenerateVPS **failed** in the skip composition too
  (correcting §46.4's inference that PTL might pass: retained
  kernel `VPS+8` is not <=6-passing here, whether because the
  skip path was not taken or retained plugin `VPS+8` is large).
- **[DEVICE]** Driver HeartBeats every 5s show client 1700 pending
  (`(1|0)` -> `(2|1)`), then at ~100s:
  `AVE_HwC::ProcessInputCmd_Process:1776 SKIP CMD ... 1700 ... |
  1 -1 0x700`, plugin `FrameDone:3964 encoding error -1004`,
  frame dropped, `CompleteFrames` returns, clean
  invalidate/destroy (`Input: 2 Proc: 2 Drop: 2`). Callbacks
  `status=0 sb=0` throughout; no panic; server idle after.
- **[INFERENCE]** The ~110s stall is a **firmware-completion wait
  timeout** (HwC skips the command after ~100s), not a kernel
  spin loop: the kernel thread parks on FW completion while the
  HeartBeat workqueue continues. The frame was submitted despite
  GenerateVPS failure (plugin queues to FW with no valid PS),
  and FW never completes it. No kernel memory corruption is
  implicated; control-vs-skip difference is only in how far the
  failed-Generate session proceeds before dropping frames.
- **[INFERENCE]** Combined with §50.4 (MV: silence after FW load,
  no SKIP CMD within 240s), MV's hang is longer-lived than the
  skip HwC timeout — different mechanism (MV audit pending).

### 51.3 Integrity report for this append

- **Sources checked:** `work/live_test_20261220/skip_long.log`,
  `skip_long.syslog.log` (AVE-filtered excerpt committed as
  `skip_long.syslog.filtered.log`, 506 lines; full capture not
  committed), §§40–50.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. Device left clean (`busy=0`). Release/tag state,
  bundle ID, v0.2.2 assets, signing material, and `login.txt`
  remain untouched.
## 52. AVC scaling loop bound; MVHEVCViewIDs cap — 2026-12-20

### 52.1 Scope

Append-only. **[REPOSITORY]** = decodes of AVC RBSP scaling loop
(`0xfffffff00857de40..dee4`), `AVE_Prop_HEVC_SetMVHEVCViewIDs`
(`0x2bd707de8`), `AVE_CheckExternalInSurfaces`
(`0xfffffff0086d2068`). No controlled KRW/KASLR/SPTM/jailbreak.

### 52.2 Findings

- **[REPOSITORY]** AVC scaling-list loop (`0x857de64..dee4`): count =
  `chroma_format_idc==3 ? 12 : 8` (`csel x8,x24(12),x28(8)`,
  fixed), reads within the scaling struct selected via the
  `chroma<8` table (`0x857ddf0 cmp #8; b.hs` gate). No
  field-bounded loop in AVC RBSP/VUI writers (all backward branches
  audited: scaling loop only). AVC closed definitively.
- **[REPOSITORY]** `MVHEVCViewIDs` setter: `count=CFArrayGetCount`;
  `count>2` -> error log + reject (`-2003` path at `0x2bd7080b4`);
  `count<1` -> stores 0 to `session+788`; `1..2` -> duplicate-check
  loop (`cmp w9,w28,uxtb`) then stores count to `session+788` and
  `session+75664`. `[788]` (and hence any kernel view-count loop
  bound) is capped at 2. Dead.
- **[REPOSITORY]** `AVE_CheckExternalInSurfaces` (`0x86d2068`):
  category count checks `found >= required` against SurfaceInfoSet
  fields `[x20+256]` (layer surfaces), `[x20+260]`, `[x20+264]`;
  error line 458 is the layer-category check (`[x20+256]`, signed
  `b.ge` pass at `0x6d216c`). The MV+ramp failure (found 1 <
  required 2) is a surface-accounting mismatch from the ramped
  DPB configuration; no bypass identified (required counts are
  kernel-built from SPS/DPB info, not directly property-set).

### 52.3 Integrity report for this append

- **Sources checked:** `/tmp/opencode/avc_sps_rbsp.asm` (full
  backward-branch audit), `work/plugin2701_full.asm`
  (`0x2bd707de8` segment), `/tmp/opencode/checkext.asm`
  (`0x86d2068..2400`), §§40–51.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. Release/tag state, bundle ID, v0.2.2 assets, signing
  material, and `login.txt` remain untouched.
## 53. Heap-grooming spin experiment: cross-session wedge; MV audit integrated — 2026-12-20

### 53.1 Scope

Append-only. **[DEVICE]** = groom1–6 live sequence (scripts in
`/tmp/opencode/groom*.txt`, receipts via control log);
**[REPOSITORY]** = MV Process audit subagent (spot-checked against
§§50.4/52.2 decodes). No controlled KRW/KASLR/SPTM/jailbreak.

### 53.2 Grooming sequence and results

- **[DEVICE]** `ga`+`gb` (4096x17 tier shape) each small-encoded
  OK (280-byte callbacks). Setting alpha=62+ramp on already-started
  `ga` and re-encoding: immediate `status=0`, frame silently
  dropped (no callback) — Generate runs only at Start, and with
  `+3956=62` the layer loop itself overflows the 2048B writer
  (`63 cols x 1396 rows` bits) before extension. `ga` freed.
- **[DEVICE]** `ga2` (alpha=62 preset): first encode returns in
  0.5s, callback `sb=0` — fast writer-overflow fail, no spin
  (consistent with layer-loop overflow above, not extension).
- **[DEVICE]** `ga3` (alpha=1 preset, first encode): spins
  **120.5s**, callback `-17691 sb=0` — the §40.5 spin reproduced
  from the freed/reused slot. Immediately after, pre-existing
  `gb` encode queues `status=0` but `vt.complete` **wedges >98s**
  with no callback (baseline gb complete was instant). App
  relaunch (pid 1059) recovers control server, but the first new
  `vt.create` fails `-12912`; after ~30–60s a retry succeeds and
  baseline encode works normally (113/21-byte callbacks, clean
  release). No panic at any point; device pingable throughout.
- **[INFERENCE]** The spin corrupts shared kernel state beyond its
  own session (own-frame saved registers/LR via `A[64..]` writes
  and/or same-bucket heap neighbors, §48.3): effects persist
  across client close/relaunch until driver timeout cleanup
  (~2–3 min) frees the wedged work. Cross-session impact is
  demonstrated, but write values remain popcounts/col-indices
  (0..63) at cyclic offsets with no terminating return — still
  not a controlled read/write. Deterministic neighbor identity
  (gb's VPS object) could not be confirmed (gb wedge may equally
  be driver-workqueue poisoning from the corrupted spin thread).

### 53.3 MV audit integrated (from subagent, spot-checked)

- **[REPOSITORY]** Kernel Process/Complete/Dispatch paths contain
  **no unbounded wait and no MV-count loop**: `CondWait` call sites
  are idle-only; sole `CondTimedWait` is off-path (WorkPool,
  1s deadline). MV counts in kernel (`client+7076`=session+788,
  `+7080`=session+792) are ≤2 by setter gates (VideoLayerIDs
  count==2 exactly; ViewIDs count 1..2; Validate rejects `[792]>=3`);
  `[7080]` is used only in the HwC modulo gate (`>=2` guarded).
  ViewIDs defaulting (Validate `0x2bd652b80`) writes only
  plugin-side bytes (`+9347/+9348/+2904`), leaving kernel dword
  view array (`client+4400/+4404`) zero — mismatched view state
  for FW submission. Verdict: **FW-side deadlock** (layer-1 job
  never acked), not a kernel spin/wait. No terminating OOB in MV
  Process path. `iaData[Layer]=min(DLBentry+24,2)` (not DPB count);
  ramp failure at :458 is populated-rows accounting, §52.2.

### 53.4 Integrity report for this append

- **Sources checked:** control-server logs for groom1–6 sequences
  (session list/callbacks/timings quoted above), MV audit subagent
  output (addresses spot-checked: setters `0x2bd707220/0x2bd707de8`,
  Validate defaulting `0x2bd652b80`, HwC gate `0x865f5dc`,
  CheckExternal `0x86d2068`), §§40–52.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. Device left clean (`vt.list (none)`, ping OK, baseline
  encode verified post-recovery). Release/tag state, bundle ID,
  v0.2.2 assets, signing material, and `login.txt` remain untouched.
## 54. ParseCfg SVEMap modes audit: bounded writes — 2026-12-20

### 54.1 Scope

Append-only. **[REPOSITORY]** = `AVE_DLB_ParseCfg` (`0x2bd766ae8`)
mode decodes. No controlled KRW/KASLR/SPTM/jailbreak.

### 54.2 Findings

- **[REPOSITORY]** Token modes (char + strtol value):
  `T`(1) -> unit+0 `(v!=0)`; `M`(2) -> unit+4 `(v!=0)`;
  `N`(3) -> unit+8 = `v` full int32, gate `(v-5)+4` unsigned
  (`0x2bd766ccc`: rejects only `v<1`; **no upper bound**);
  `G`(4) -> append `v` (gate `v<=3` unsigned at `0x2bd766c64`) as
  dword at `unit+16+8*count`, `unit+12++` — **no count cap**;
  `D`(0) -> select unit, gate `idx<=5` (`0x2bd766ce4`);
  `P`(5)/`S`(6) -> search unit list for `v`, store flag
  `(mode!=5)` at entry+4 (not-found -> error exit).
- **[INFERENCE]** Reachable writes from `SVEMap` string:
  (a) `N<big>` writes arbitrary int32 only to DLB unit+8
  (`session+2600+48*idx+8`, idx<=5) — kernel `cfg2+8` feeds
  ConfigEUMap `w8` fallback, clamped by dispatch-min there;
  (b) repeated `G` tokens write dwords `0..3` at
  `session+2616+8k` unbounded k — reaching `VPS+3960+0`
  (`session+7104`, k=561) but only values 0..3, and missing
  `+3956/+5092/+9204` by 8-alignment. Neither yields
  `+3960∈[64,255]` (§47.4 table stands). DLB `+12` count via
  `G` overflow feeds `entry+24` (unclamped on the `+12` branch)
  but TuneParam consumes it only in comparisons (no loop bound).
- **[INFERENCE]** SVEMap is closed as a corruption vehicle beyond
  the §46 skip composition (which needs only `G0`).

### 54.3 Integrity report for this append

- **Sources checked:** `work/plugin2701_full.asm` ParseCfg segment
  (`0x2bd766ae8..6d94`), §§42/46/53.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. Release/tag state, bundle ID, v0.2.2 assets, signing
  material, and `login.txt` remain untouched.
## 55. IOSurface parse_properties overflow checks; surface creation hardened — 2026-12-20

### 55.1 Scope

Append-only initial audit of the IOSurface creation path as a
potential crafted-descriptor vehicle (AVE input/DPB surfaces).
**[REPOSITORY]** = decodes of `IOSurfaceRoot::create_surface_internal`
(`0xfffffff00a0237a4`, 2019 insns) and `IOSurface::init`/
`parse_properties` (`0xfffffff00a00a484..0xa00ed24`, 4648 insns).
No controlled KRW/KASLR/SPTM/jailbreak.

### 55.2 Findings

- **[REPOSITORY]** `create_surface_internal` contains **no
  multiply instructions** — it is registration/id assignment;
  all size computation lives in `IOSurface::parse_properties`
  (inlined into `IOSurface::init`).
- **[REPOSITORY]** `parse_properties` size clusters are followed
  by systematic unsigned-overflow branches: e.g. `mul x10,x9,x8`
  (`0xa00b3b8`) with `b.lo` fail exits at `0xa00b404` (-> `+0x1d3c`),
  `mul x8,x8,x25` (`0xa00b488`) -> `b.lo` at `0xa00b4e4`,
  `mul x8,x8,x9` / `mul x9,x27,x10` (`0xa00b69c`) -> `b.lo` at
  `0xa00b6d0`, `umull`/`madd` chains (`0xa00bcec..c014`) with
  `b.lo` guards at `0xa00bf9c`/`0xa00bfe0`, plus scalar range gates
  (`cmp #128`, `#127` at `0xa023a84`/`0xa023adc` in the caller).
  The `mul; cmp; b.lo -> error` idiom is the compiler pattern for
  `__builtin_mul_overflow` checks — present after every size
  multiply cluster in the audited range.
- **[INFERENCE]** IOSurface property parsing on 27.0.1 performs
  overflow-checked size computation; the external F1-style
  32-bit slice/size wrap (GPU/Metal path, A15, unverified in §29)
  has no counterpart in the audited parse path. AVE DPB surfaces
  are kernel-created (`AVE_Surface::CreateIOSurface` with
  kernel-computed sizes) and input surfaces arrive via
  CVPixelBufferCreate (framework-validated sizes). Crafted-descriptor
  IOSurface creation from the app remains theoretically possible
  via direct IOSurfaceCreate, but no unchecked multiply was found
  in the audited range; a full 4648-insn audit for a missed cluster
  is possible future work with low expected yield.

### 55.3 Integrity report for this append

- **Sources checked:** `/tmp/opencode/ios_create_full.asm`,
  `ios_init_full.asm` (fresh `work/dis.py` decodes),
  `inputs/27.0.1_24A446.kernelcache.decoded.symbols.json`.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. Release/tag state, bundle ID, v0.2.2 assets, signing
  material, and `login.txt` remain untouched.
## 56. Spin lifetime: timeout suspension, no deterministic termination — 2026-12-20

### 56.1 Scope

Append-only. **[DEVICE]** = groomseq2–6 sequence (ga3 spin, gb
wedge x2, ga3 invalidate, gb fast-fail, gc recovery);
**[REPOSITORY]** = `CalcRefNum_Ext` w5==1 branch decode
(`0xfffffff0087085f4..8684`). No controlled KRW/KASLR/SPTM/jailbreak.

### 56.2 Groom sequence results

- **[DEVICE]** `ga` small-encoded, `gb` small-encoded, `ga` freed.
  `ga3` (alpha=1 + ramp preset, first encode): spin reproduced
  (120.5s, callback `-17691`). `gb` encode then wedges at
  `vt.complete` (>90s client timeout, server still busy); after
  driver timeout (~110s) complete returns `-17691` with no new
  callback for the wedged frame. Second `gb` encode wedges again
  identically. `ga3` invalidate takes 133.7s then succeeds;
  release OK. `gb` next encode fails **fast** `-12912` (session
  already dead from timeout invalidation). After `gb`
  invalidate/release, fresh `gc` (same tier shape, small DPB)
  encodes normally (280-byte callback, clean release). No panic
  at any point; baseline 64x64 encode verified after recovery.
- **[INFERENCE]** The wedge is per-session/driver-queue poisoning
  cleared by `ga3` teardown + timeout, not persistent neighbor
  object corruption: a fresh session (`gc`) reusing the allocator
  afterwards behaves byte-identically to baseline. The spin
  thread does not exit through its epilogue (no canary panic in
  any of three reproduced spins); driver timeout (~120s)
  suspends/abandons it and releases the client lock, freeing the
  client only on invalidate. Cyclic heap/stack writes therefore
  run for a bounded ~120s window per spin and cannot be made
  terminating or deterministic from VT: exit-by-reuse would
  require `[+3960]` in freed/reused memory to become <=255 while
  the thread is live, which instead yields the canary check at
  `vps_extension` epilogue (popcount-overwritten canary) — a
  panic path, not a controlled return. No writer sets
  `+3960` to 64..255 (§47.4 table stands).

### 56.3 CalcRefNum_Ext w5==1 branch closed

- **[REPOSITORY]** `AVE_Work_Enc_CalcRefNum_Ext` (`0x8708538`),
  `w5==1` branch (`0x87085f4`): constants via csel chains
  (0/8/10 by DevInfo + `[client+7036]*[7040]` vs 16M + level
  compare), optional `[8240]==3` bump, final `min_s(w0,15)` at
  `0x870867c..684`. Returns `<=15` always. Combined with the
  wrapper clamp (`min_s(·,16)`, §31.4) and §41.2 shortcut cap,
  `w24<=16` on every live path. No new `+3960` writer.

### 56.4 Integrity report for this append

- **Sources checked:** groomseq2–6 control logs (timings,
  callbacks, `-12912`/`-17691` outcomes quoted above),
  `/tmp/opencode/calcbuf2.asm` fresh decode, §§40–55.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. Device left clean (`vt.list (none)`, ping OK,
  baseline encode verified). Release/tag state, bundle ID,
  v0.2.2 assets, signing material, and `login.txt` remain untouched.
## 57. Direct-IO bypass blocked by aocp-client entitlement — 2026-12-20

### 57.1 Scope

Append-only. **[REPOSITORY]** = `AppleAVE2UserClient` method-table
decode (`0xfffffff007e29630`, 16×40B entries) and
`newUserClient`/`Create`/`AVE_Entitlement_Check` decodes.
**[DEVICE]** = `io.open` type probes. No controlled
KRW/KASLR/SPTM/jailbreak.

### 57.2 Method table (selector -> struct sizes)

- **[REPOSITORY]** `externalMethod` (`0x872056c`) validates
  selector 1..16, dispatches via table at `0xfffffff007e29630`
  (40B entries: chained func ptr, scalarIn=0 for all,
  structIn/structOut sizes):
  sel1 `IO_Open` (func `0x8720784`) in=1896 out=56;
  sel2 `IO_Close` (`0x872129c`) in=40 out=32;
  sel3 `IO_Config` (`0x8721aa4`) in=56 out=32;
  sel4 `IO_Prepare` (`0x8722364`) in=77256 out=32;
  sel5 `IO_Start` (`0x8722e3c`) in=77272 out=336;
  sel6 `Start` (`0x872344c`) in=48 out=32;
  sel7–11 (`IO_Process` family) in=48 out=32;
  sel12–16 in=0 out=0 (Flush/Reset/etc.).
  The 77KB Prepare/Start inputs are the full settings blobs —
  direct calls would bypass all plugin writers (§47.4) if a
  connection could be opened.

### 57.3 Entitlement wall (verified live)

- **[REPOSITORY]** `AppleAVE2Driver::newUserClient`
  (`0x872e470`) -> `AppleAVE2UserClient::Create` (`0x8727964`):
  type low nibble must satisfy `(type&0xf)-1 < 5` (types 1..6);
  bit11 (`0x800`) triggers `AVE_Entitlement_Check`
  (`0x872a4c4`: `tbz w2,#11` skip, else entitlement lookup for
  `aocp-client` on the calling task).
- **[DEVICE]** `IOServiceOpen("AppleAVE2Driver", type)` from the
  app: type 0 -> `0xe00002bd` (701, Create type gate);
  types 1–5 -> `0xe00002e2` (unregistered at IOKit dispatch);
  types 2048/2049/2050 (bit11) -> `0xe00002bd` (entitlement
  denied). No type yields a connection. The app's provisioning
  profile entitlements (get-task-allow, app groups, keychain —
  §37.2) do not include `aocp-client`, a restricted entitlement
  held by videocodecd; it cannot be added via zsign (amfid
  enforces profile ⊆ entitlements).
- **[INFERENCE]** Direct-IO crafted-blob bypass is **blocked**:
  the only registered encode-client types require an entitlement
  this app cannot hold. All kernel AVE work must go through the
  videocodecd plugin (VT properties), where §§40–56 enumerations
  apply. This closes the last identified writer-bypass avenue;
  combined with §47.4, no deterministic terminating kernel write
  primitive is currently reachable from the app.

### 57.4 Integrity report for this append

- **Sources checked:** method-table read at
  `0xfffffff007e29630`, decodes of `externalMethod`/`Create`/
  `Entitlement_Check`/`newUserClient`, live `io.open` probes
  (types 0–5, 2048–2050), §§40–56.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. Device left clean. Release/tag state, bundle ID,
  v0.2.2 assets, signing material, and `login.txt` remain untouched.
## 58. Client allocation geometry: loop-1 range is data-only — 2026-12-20

### 58.1 Scope

Append-only. **[REPOSITORY]** = `AVE_Client_Create` (`0xfffffff0085e2b80`)
allocator descriptor read and loop-1 range arithmetic vs §38 hints.
No controlled KRW/KASLR/SPTM/jailbreak.

### 58.2 Findings

- **[REPOSITORY]** AVE client allocation descriptor at
  `0xfffffff007e2b5b0` (referenced at `0x85e3228`): size dword
  `0x147c8` (**83,912 bytes**), flags `0x74`. This matches
  `AVE_Client_Init`'s 83,912-byte clear (§31.2). Verify copies end
  at `client+83888` (`59864+24024`), and the three SurfacePool
  slots sit at `client+83888/+83896/+83904` (ConfigSurfacePool
  base `client+0x14000` +1968/+1976/+1984) — the allocation ends
  exactly after slot 2. (Corrects §38.4's `0x147b0=84144` slip:
  slot0 is at decimal 83888 = `0x14750`; live panic geometry at
  NTL=16463 is unchanged.)
- **[REPOSITORY + INFERENCE]** Loop-1 writes dwords `w24<=16` at
  `client+18040+4*i` for `i<=VPS+8` (TuneParam-set). The reachable
  range `[18040, 83888)` contains **only copied data blobs**
  (VPSdata tail, SPSdata, PPSdata, RPS blob) — no kernel pointers
  (PSContext at `client+9432` and all header pointers are below
  the range; SPS/PPS/RPS objects are separate allocations).
  Terminating writes are therefore data-only overwrites with
  values 0..16 at an NTL-chosen end offset; the sole pointer
  targets are the three pool slots at the very end, whose
  corruption is the known teardown panic (§38) or NULL-safe
  zeroing (§38.5). No deterministic terminating write to a
  dereferenced kernel pointer exists in the loop-1 range.
- **[REPOSITORY]** Loop-2 (SPSdata+508 / second SPS entry) counts
  come from `[entry+8]` dwords in the copied blobs (TuneParam
  mirror for entry 0), capped by the same VPS gate ordering
  (§42.3): in-bounds data writes only.

### 58.3 Integrity report for this append

- **Sources checked:** `AVE_Client_Create` decode segment
  (`0x85e2b80..3400`), descriptor read at
  `0xfffffff007e2b5b0`, Verify copy table (§38.4), pool-slot
  offsets (§38.4, corrected arithmetic above), §§40–57.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. Device left clean. Release/tag state, bundle ID,
  v0.2.2 assets, signing material, and `login.txt` remain untouched.
## 59. Computed-offset writer scan: +4988 writer found, +3960 unchanged — 2026-12-20

### 59.1 Scope

Append-only closure of the computed-base gap in writer enumeration.
**[REPOSITORY]** = full-plugin scan for `add xN,x19,#imm` +
`str [xN,#imm2]` effective offsets, kernel `#3960/#3956` site review.
No controlled KRW/KASLR/SPTM/jailbreak.

### 59.2 Findings

- **[REPOSITORY]** Plugin scan (all functions, 15-insn base window):
  **zero** computed-base stores with effective offset
  7100/7104/8236/9864/8152/8132. Direct `[x27,#imm]` stores
  (x27=session+8132) were previously enumerated (§41.4); `[x20,#imm]`
  PTL-copy stores max at session+6644 (§54/59 analysis).
- **[REPOSITORY]** One previously missed writer found:
  `AVE_Prop_HEVC_SetSEIFeatureOn` (`0x2bd72a418`) and Manage
  (`0x2bd675a48`, gated on `session+690` bit0) store `1` to
  `session+8132` = **VPS+4988** (the RBSP `+5008`-count loop gate
  byte, §40.5). `[INFERENCE]` Effect bounded: with alpha+ramp the
  `+5008` loop reads plugin-copied SPSdata-region dwords and emits
  ue bits within writer capacity, then reaches the same extension
  spin; without alpha the `+3956` gate still blocks. No new
  primitive, but +4988 is now property-controllable
  (`SEIFeatureOn`) for future compositions.
- **[REPOSITORY]** Kernel `#3960` sites outside VPS paths reviewed:
  `AVE_CHM_SetFwBuf` (`0x85b8cf0`) increments a SurfaceSet counter
  at `+3960` (struct-local statistic, read-modify-write +1 — not
  VPSdata); remaining `#3960/#3956` sites are address computations
  for unrelated structs. No kernel computed writer to
  `client+18128` exists beyond loop-1/`54b4` (§§40–42).

### 59.3 Integrity report for this append

- **Sources checked:** full-plugin computed-store scan (script in
  session transcript), `SetSEIFeatureOn` segment (`0x2bd72a418`),
  Manage segment (`0x2bd675a30`), kernel `#3960` site list,
  §§40–58.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. Device left clean. Release/tag state, bundle ID,
  v0.2.2 assets, signing material, and `login.txt` remain untouched.
## 60. Setter-wide store audit: no +3960 writer (complete) — 2026-12-20

### 60.1 Scope

Append-only. **[REPOSITORY]** = systematic scan of every
`AVE_Prop_HEVC_Set*` function's store offsets (direct `[x19,#imm]`
plus computed bases) in `work/plugin2701_full.asm`, followed by
full decodes of the three setters touching the VPSdata range.
No controlled KRW/KASLR/SPTM/jailbreak.

### 60.2 Findings

- **[REPOSITORY]** Setter-wide scan (all `AVE_Prop_HEVC_Set*`
  functions, direct + `add`-base stores): only three setters touch
  `[3144,14104]`:
  - `SetUserParameterSetsIds` (`0x2bd6fc560`): count gate
    `1..21` (`cmp #21 b.gt`, `cmp #1 b.lt`); elements SInt32,
    negative rejected (`tbnz #31`); stores byte `<=15` (cmp #16)
    to `session+3144` (VPS+0), halfwords `<=63` (cmp #64) to
    `session+2188+2i` / `session+74952+4i`, count to
    `session+2208`. Loop `i<count<=21` — offsets bounded well
    below `+7104`.
  - `SetTemporalIDNestingFlag` (`0x2bd706d04`): bool byte to
    `session+3156` (VPS+12) + mirrors. Bounded 0/1.
  - `SetRequiredMVHEVCSequenceParameterSetIDs` (`0x2bd70946c`):
    count gate `==2` exactly (`cmp w24,#2; b.ne`); loop i=0,1
    stores element SInt32 to `session+75692+4i`, low byte to
    `SPSdata+444+7284i` (`session+14104` base) and PPS-area byte
    `session+28672+7+8576i`; tail stores `2` to
    `session+75688`. All bounded.
- **[REPOSITORY]** Combined with §§41/54/58/59 enumerations
  (Prepare direct+computed, Manage/Validate direct+computed,
  kernel loop-1/`54b4`/SPS-helper), **no writer in plugin or
  kernel sets `VPS+3960` to 64..255**. The writer enumeration is
  now complete at setter granularity.

### 60.3 Integrity report for this append

- **Sources checked:** setter-wide scan script (all
  `AVE_Prop_HEVC_Set*` ranges), full decodes of the three flagged
  setters (`0x2bd6fc540..720`, `0x2bd706d04` segment,
  `0x2bd70946c..5a0`), §§40–59.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. Device left clean. Release/tag state, bundle ID,
  v0.2.2 assets, signing material, and `login.txt` remain untouched.

## 61. Skip-path `c` and entry+24 closure — 2026-12-20

### 61.1 Scope

Append-only. **[REPOSITORY]** = Manage copy-site decodes;
**[DEVICE]** = prior live encodes across five profiles.
No controlled KRW/KASLR/SPTM/jailbreak.

### 61.2 Findings

- **[REPOSITORY]** The `[1984]` copy at `0x2bd6758ec`
  (`if ([table+908]>=1) [1984]=[table+908]`) reads the static
  per-profile defaults struct. Direct table extraction was not
  completed in this segment (pointer chain via `[x27]` profile
  struct), but live evidence bounds it: every tested profile
  (Main_4_0, Main_5_1, Main_6_2, MainStill_4_0) encodes normally
  at small NTL, which on the direct TuneParam path requires
  `VPS+8=[1984]-1<=6`, i.e. `[1984]<=7`. **[INFERENCE]** No tested
  profile yields `c=[8272]>=16` on the skip path; the
  `54b4`/SPS-init indexed writes (§§42/52) stay in-bounds.
- **[REPOSITORY]** `entry+24` via Runtime+12 (SVEMap `G` count,
  unbounded token count) reaches TuneParam only as `w21`
  comparisons (`>=2`, `==w21-1` vs `[8240]`) and
  `CalcSurfaceInfo`'s `min_s(entry+24,2)` for `iaData[Layer]`
  (§53.3) — clamped at the only loop-adjacent consumer. No loop
  bound reads `entry+24` raw.
- **[INFERENCE]** Skip-path (`SVESchedMode=0`) composition is
  fully closed: retained fields are small ([1984]<=7 by live
  evidence), loops are count-1/small, and the observed stall is
  FW-wait timeout (§51), not a kernel write.

### 61.3 Integrity report for this append

- **Sources checked:** Manage copy sites (`0x2bd6758a0..910`),
  TuneParam branch table (§42.2), CalcSurfaceInfo iaData
  derivation (§53.3), live encode receipts across profiles
  (§§34–53), §§40–60.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. Device left clean. Release/tag state, bundle ID,
  v0.2.2 assets, signing material, and `login.txt` remain untouched.

## 63. AVE_Surface/DART descriptor audit: wrapped sizes fail at IOSurface creation — 2026-12-20

### 63.1 Scope

Append-only audit of AVE surface descriptor construction from
plugin-controlled inputs (session dims, DPBPixelFormat,
NumberOfFrames). **[REPOSITORY]** = decodes of
`AVE_CalcBufSizeOfDPB` (`0xfffffff0085a8c48`), `CalcSurfaceInfo`
helper (`0xfffffff008708a30`), `AVE_Surface::CreateIOSurface`
(`0xfffffff0086c438c`), `AVE_Surface::CreateDict`
(`0xfffffff0086c3cb4`). No controlled KRW/KASLR/SPTM/jailbreak,
and no live device write was performed for this section.

### 63.2 Findings

- **[REPOSITORY]** `AVE_CalcBufSizeOfDPB`: all arithmetic is
  32-bit (`mul w12,w10,w11; mul w26,w12,w9` at `0x85a8cc8` etc.,
  block counts `((dim+35)>>5)`, strides via clz round-ups) —
  products wrap modulo 2^32 for huge dims. Result feeds
  `iaData[Size]` (SurfaceInfoSet `[+268]`, §52.2) and surface
  allocation sizes.
- **[REPOSITORY]** `AVE_Surface::CreateDict` contains **no
  multiply at all**: it packs caller-supplied w/h/allocsize into
  an OSDictionary via OSNumber helpers. `CreateIOSurface` passes
  `CalcBufSizeOfDPB`'s (wrapped) size through as AllocSize.
- **[REPOSITORY]** IOSurface-side `parse_properties` (§55)
  recomputes plane sizes from Width/Height with per-multiply
  `b.lo` overflow checks and AllocSize consistency validation;
  a wrapped-small AllocSize mismatches the checked plane-size
  computation and creation fails. AVE surfaces are created by
  the kernel with CalcBufSize-derived sizes, so the failure
  surfaces at Prepare/CreateExternalSurfaces (`-1019` class,
  §50.4) — no short allocation with a large descriptor survives
  to DART mapping or CopyData.
- **[INFERENCE]** No size/stride overflow in AVE_Surface/DART
  descriptor construction yields a deterministic terminating
  kernel write: the 32-bit wrap in CalcBufSizeOfDPB is caught by
  IOSurface's checked re-computation at creation time. Input-frame
  surfaces via CVPixelBufferCreate are framework-sized. Closed
  without a live probe (creation failure is statically certain
  from the validation chain; a device probe would only reconfirm
  the clean `-1019`/`-17691` failure class already observed).

### 63.3 Integrity report for this append

- **Sources checked:** `/tmp/opencode/calcbufsize.asm`,
  `calcsurf.asm`, `surf_create_ios.asm`, `surf_createdict.asm`
  (fresh `work/dis.py` decodes), §55 IOSurface parse audit,
  §§40–62.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. Device left clean. Release/tag state, bundle ID,
  v0.2.2 assets, signing material, and `login.txt` remain untouched.

## 77. Chunk-2 kernel consumers: only TuneParam [3576] — 2026-12-20

### 77.1 Scope

Append-only audit of kernel consumers for chunk-2 fields
(`client+3160..6967`, reachable via UserRPS overflow extent
§§43–44/50/62) and DW_Retrieve field writers.
**[REPOSITORY]** = kernel `#3576/#3404/#5832` reference scan +
`AVE_Prop_Cfg_HEVC_Print` decode. No controlled
KRW/KASLR/SPTM/jailbreak.

### 77.2 Findings

- **[REPOSITORY]** Kernel references to `[reg,#3576]`: TuneParam
  fallback (`0x87081d0`, §42.2) and three loads inside
  `AVE_Prop_Cfg_HEVC_Print` (`0x86bb55c/59c/5d4`) which are
  `%lld` logging of a PropCfg struct field (x19=cfg pointer,
  not client) — no functional consumption. No kernel references
  to `#3404]` or `#5832]` exist (chunk-2 DW_Retrieve fields at
  `session+73728+off` have no direct kernel consumers; they act
  only through plugin Manage/Validate copies already audited).
- **[INFERENCE]** The UserRPS overflow's kernel-reachable extent
  (chunk-2 source `session+74392..`) contains exactly one
  functional kernel consumer field, `[3576]` — already directly
  controllable via the NTL setter (§46.3). Surgical overflow
  crafting to other chunk-2 offsets has no kernel effect.
  Combined with §§50/62 (Prepare validation rejects corrupted
  chunk-2 fields before Verify in practice), the plugin overflow
  remains a videocodecd-local issue with no kernel write path.

### 77.3 Integrity report for this append

- **Sources checked:** kernel immediate-reference scans
  (`#3404/#3576/#5832`), `AVE_Prop_Cfg_HEVC_Print` segment
  decode, DW_Retrieve inventory, §§40–76.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. Device left clean. Release/tag state, bundle ID,
  v0.2.2 assets, signing material, and `login.txt` remain untouched.

## 76. KernelMap + IOSurfaceRoot bind probe: no crafted-offset write — 2026-12-20

### 76.1 Scope

Append-only audit of `AVE_Surface::KernelMap`
(`0xfffffff0086c7cc0`) and live IOSurfaceRoot bind probes with
crafted IDs. **[REPOSITORY]** = KernelMap decode;
**[DEVICE]** = bind probe (`io.open`/`io.call` selector 4).
No controlled KRW/KASLR/SPTM/jailbreak.

### 76.2 Findings

- **[REPOSITORY]** `AVE_Surface::KernelMap` obtains the kernel VA
  via the IOSurface object's own vtable (`[this+120]` descriptor
  at `+232`, map at `+120`, results cached at `[this+128/+152]`);
  no offset/length arithmetic on plugin data — mapping length is
  the IOSurface allocation's own (creation-validated, §§55/64).
  CopyData chunk offsets feeding these maps are min-bounded
  (§71). No crafted-offset kernel copy/write exists here.
- **[DEVICE]** IOSurfaceRoot bind (selector 4, scalar ID in,
  3176-byte struct out): ID 65 -> `kr=0xe00002c2` (not found,
  clean error, zeroed scalars); crafted IDs `0x41414141` and `0`
  likewise clean-fail with no panic/timeout (script completed,
  device responsive, `vt.list (none)`). Bind is a fixed-size
  copy-out + handle retain; no kernel-memory write is reachable
  via crafted IDs.

### 76.3 Integrity report for this append

- **Sources checked:** `/tmp/opencode/kernelmap.asm` fresh
  decode, live bind-probe log (quoted `0xe00002c2` outcome),
  §§55/63/64/71, §§40–75.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. Device left clean. Release/tag state, bundle ID,
  v0.2.2 assets, signing material, and `login.txt` remain untouched.

## 75. SVE RC and UCInfoPool: fixed inline arrays, no dims allocation — 2026-12-20

### 75.1 Scope

Append-only audit of remaining kernel allocation consumers.
**[REPOSITORY]** = decodes of `AVE_SVERC::Init`
(`0xfffffff0086fc9d0`) and `AVE_Client_InitUCInfoPool`
(`0xfffffff0085da624`). No live test run for this section.
No controlled KRW/KASLR/SPTM/jailbreak.

### 75.2 Findings

- **[REPOSITORY]** `AVE_SVERC::Init`: all state arrays are inline
  in the client object (bases `client+57344`, `+59528`, `+59660`,
  `+59704`, `+60152`, `+60224`); loops are fixed-count
  (4x12 init at `0x86fcb3c..b78` gated `cmp #4`, 8-iteration
  bit-ratio init, 3-iteration tail) with index math
  `mul x8,x8,#1240` over the fixed array — no dims-driven
  allocation and no loop bound from session width/height.
  Arg gates `cmp #4/#9 hi` reject out-of-range modes.
- **[REPOSITORY]** `AVE_Client_InitUCInfoPool`: fixed 128-byte
  entries into the inline client pool region (`client+1464..`),
  count from the kernel-internal Init caller (not plugin data).
  No user-sized allocation.
- **[INFERENCE]** No remaining kernel consumer reachable via VT
  session properties allocates or iterates by plugin-controlled
  dimensions/counts outside the already-closed paths
  (generation loops §§42–49, descriptors §§63–64/71/74, info
  checks §72, allocation geometry §58/62). The VT→AVE surface
  is exhausted for deterministic terminating writes.

### 75.3 Integrity report for this append

- **Sources checked:** `/tmp/opencode/sverc_init.asm` fresh
  decode, UCInfoPool segment decode, §§40–74.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. Device left clean. Release/tag state, bundle ID,
  v0.2.2 assets, signing material, and `login.txt` remain untouched.

## 74. DARTMap length construction: surface-mask bounded — 2026-12-20

### 74.1 Scope

Append-only audit of `AVE_Surface::DARTMap`
(`0xfffffff0086c8068`) and CHM wrappers
`AVE_CHM_DARTMapInInput` (`0xfffffff0085c1790`) /
`AVE_CHM_DARTMapInReady` (`0xfffffff0085c1cf8`).
**[REPOSITORY]** = fresh decodes. No live probe was run (no
candidate sink found). No controlled KRW/KASLR/SPTM/jailbreak.

### 74.2 Findings

- **[REPOSITORY]** `AVE_Surface::DARTMap(plane, dart, length)`:
  plane gated `<=3` (`cmp w1,#3; b.hi`); effective length =
  `length & [surface+272]` then `& ~cacheAttrBits` where
  cacheAttr = `([surface+288] >> plane*2) & 3`
  (`0x86c8470..8578`). `[surface+272]` is the kernel surface
  object's own plane-size mask (set at surface creation from the
  validated IOSurface allocation, §§55/63/64), and the masked
  length is passed to `AVE_DART::Map` with the surface's
  `IOMemoryDescriptor` (`[surface+120]`), which clamps to the
  descriptor length internally.
- **[REPOSITORY]** CHM wrappers call `DARTMap` with requested
  length **`-1`** (all-ones) at every site
  (`mov x3,#-1` at `0x85c1870/18e8/1960/19d8` et al.) and plane
  index from the kernel cmdInfo struct (`[x19+40]`). No
  plugin-controlled length or offset reaches the mapper:
  effective length always resolves to the surface mask.
- **[INFERENCE]** No mismatch sink exists between
  CalcBufSize-derived allocation sizes and DART map lengths:
  both trace to the same kernel IOSurface object created with
  validated sizes (§64 live rejection of under-allocated
  surfaces). FW-command descriptor construction (§71) reads
  these same kernel surface objects. Closed without a live
  probe (no candidate sink to probe).

### 74.3 Integrity report for this append

- **Sources checked:** `/tmp/opencode/dartmap.asm`,
  `chm_dart_in.asm` (fresh `work/dis.py` decodes), §§55/63/64/71,
  §§40–73.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. Device left clean. Release/tag state, bundle ID,
  v0.2.2 assets, signing material, and `login.txt` remain untouched.

## 72. CheckDMVInfo/HEVC_CheckInfo: scalar validators, no loops — 2026-12-20

### 72.1 Scope

Append-only audit of per-feature kernel info checks on 27.0.1.
**[REPOSITORY]** = decodes of `AVE_Client_CheckDMVInfo`
(`0xfffffff0085dd804`, 505 insns) and `AVE_HEVC_CheckInfo`
(`0xfffffff0085dc4c0`, 565 insns). No live test run for this
section. No controlled KRW/KASLR/SPTM/jailbreak.

### 72.2 Findings

- **[REPOSITORY]** `AVE_Client_CheckDMVInfo`: no backward
  branches (no loops), one scalar `cmp #1` gate plus logging
  calls. `AVE_HEVC_CheckInfo`: scalar gates only
  (`cmp #1/#2/#9` at `0x85dc4f8/508/840` et al.) plus logging;
  no loops, no multiplies, no copies with blob-derived lengths.
  Neither reads `VPS+3956/+3960` (consistent with §39.5: bounds
  checks for extension fields are 27.2 additions; 27.0.1 relies
  on the RBSP-internal gates at `0x86a5cd0`/`0x86a7004`).
- **[INFERENCE]** Per-feature info checks on 27.0.1 contain no
  blob-count-bounded loop consumer. Combined with §§40–71, every
  kernel consumer of plugin-controlled session fields reachable
  via VT properties has been audited: generation writers (gated),
  RPS/slice (pre-checked), surface descriptors (creation-validated,
  min-bounded copies), info checks (scalar), and allocation
  geometry (chunk-bounded). No deterministic terminating kernel
  write primitive and no `VPS+3960∈[64,255]` writer remain
  unexamined in this surface.

### 72.3 Integrity report for this append

- **Sources checked:** `/tmp/opencode/checkdmv.asm`,
  `hevc_checkinfo.asm` (fresh `work/dis.py` decodes), symbol
  inventory for `AVE_*_Check*Info`, §§40–71.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. Device left clean. Release/tag state, bundle ID,
  v0.2.2 assets, signing material, and `login.txt` remain untouched.

## 65. Profile sweep: defaults [908]<=7 for all profiles — 2026-12-20

### 65.1 Scope

Append-only live closure of the §61 inference. **[DEVICE]** =
profile sweep (Main_4_1, Main_5_2, Main_6_1 small encodes);
**[REPOSITORY]** = §42.2 direct-path mechanism. No controlled
KRW/KASLR/SPTM/jailbreak.

### 65.2 Results

- **[DEVICE]** All three additional profiles encode normally
  (113-byte callbacks, clean complete/invalidate/release,
  `vt.list (none)` afterwards). Combined with prior Main_4_0,
  Main_5_1, Main_6_2, MainStill_4_0 receipts, every VT HEVC
  profile level string tested passes the PTL `VPS+8<=6` gate on
  the direct TuneParam path, bounding Manage defaults
  `[1984]=[table+908]<=7` for all of them.
- **[INFERENCE]** Skip-path `c=[8272]` (from `[1984]`) is <=7 on
  every profile: `54b4` writes reach at most `VPS+3928` and
  SPS-init helper at most `SPS+532` — in-bounds. The §61 closure
  is now live-backed rather than inferred from defaults-table
  extraction (which remains unextracted and unnecessary).

### 65.3 Integrity report for this append

- **Sources checked:** profile-sweep live log (callbacks quoted
  above), §§42/61 mechanisms, §§40–64.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. Device left clean. Release/tag state, bundle ID,
  v0.2.2 assets, signing material, and `login.txt` remain untouched.

## 66. Validate [1984] store sources: all bounded — 2026-12-20

### 66.1 Scope

Append-only. **[REPOSITORY]** = per-site source decode of every
Validate `[1984]` store. No controlled KRW/KASLR/SPTM/jailbreak.

### 66.2 Findings

- **[REPOSITORY]** Validate `[1984]` stores:
  `0x2bd652540` = `[1960]` (only on `==1` branch -> 1);
  `0x2bd652fec` = constant 1; `0x2bd653170` = `min_s(w8,4)`;
  `0x2bd6531dc` = constant 1 (branch); `0x2bd653418` = 1
  (`[2236]==1` branch). The `0x2bd653094` site stores a
  csel of `x28`-derived values where `x28` is the
  `session+1704` pointer on the traced fallthrough path
  (compiler merge artifact); live encodes bound the final
  `[1984]<=7` on the direct path regardless (§65), so no
  reachable large-`c` source exists through Validate either.
- **[INFERENCE]** With §§60–65, every writer of the `54b4` /
  SPS-init index `c` (`[1984]` via Manage/Validate/setters) is
  enumerated and bounded <=7 (live-verified across profiles).
  Skip-path indexed writes remain in-bounds. Closed.

### 66.3 Integrity report for this append

- **Sources checked:** per-site decodes quoted above
  (`work/plugin2701_full.asm` Validate range), §65 live sweep,
  §§40–65.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. Device left clean. Release/tag state, bundle ID,
  v0.2.2 assets, signing material, and `login.txt` remain untouched.

## 67. ISP metadata + frame-option parsers: no target-field stores — 2026-12-20

### 67.1 Scope

Append-only audit of `AVE_ISP_CheckMetadata` (`0x2bd64f184`),
`AVE_ISP_CopyCFMetadata` (`0x2bd659c88`), and per-frame option
handling on the encode path, for computed stores into
kernel-bound session fields (`+7104`/`[1984]`/`[3576]`).
**[REPOSITORY]** = plugin decodes. No live test run for this
section. No controlled KRW/KASLR/SPTM/jailbreak.

### 67.2 Findings

- **[REPOSITORY]** `AVE_ISP_CheckMetadata`: copies the pixel
  buffer's attachment dictionary (`AVE_ISP_CopyCFMetadata`:
  `CVBufferCopyAttachment`-family stub + `CFDictionaryGetValue`
  + retain/release), checks one key's presence, returns 0 /
  `-1008`. **No stores to session fields at all** (caller stores
  result-derived 1/2 to a FrameInfo-local slot `[2460]`).
- **[REPOSITORY]** Per-frame VT options (e.g. `POCLsb` %lld,
  force-keyframe, quality) are parsed into the stack FrameInfo
  struct and copied to kernel at fixed sizes (364/424B, §42.3);
  POC/delta values are clamped in slice RPS calc
  (`[-128,127]`, §42.3) and emitted via capacity-checked writer.
  No computed stores to `session+7104`, `[1984]`, or `[3576]`
  exist in frame-option handlers (global store-offset scan,
  §§59–60/66, covers these functions).
- **[INFERENCE]** Attachment/frame-option parsers are closed as
  writers to the target fields: at most they influence bounded
  FrameInfo scalars consumed by already-audited slice paths.

### 67.3 Integrity report for this append

- **Sources checked:** `AVE_ISP_CheckMetadata` /
  `AVE_ISP_CopyCFMetadata` decodes (`0x2bd64f184`, `0x2bd659c88`),
  frame-option string inventory (`POCLsb` etc.), store-offset
  scans of §§59–66, §§40–66.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. Device left clean. Release/tag state, bundle ID,
  v0.2.2 assets, signing material, and `login.txt` remain untouched.

## 73. AVC VUI writer loop-free; AVC DPB ramp unavailable live — 2026-12-20

### 73.1 Scope

Append-only. **[REPOSITORY]** = `AVC_SPS::Write_vui_parameters`
(`0xfffffff00857e618`) decode. **[DEVICE]** = AVC live attempts
(`H264_Main_4_0`, DPBRequirements N=17/N=1313). No controlled
KRW/KASLR/SPTM/jailbreak.

### 73.2 Findings

- **[REPOSITORY]** AVC VUI writer (483 insns to next symbol):
  **no backward branches** — flag checks (`cmp #0`) and scalar
  ue/se writes only; no HRD loop, no count-bounded iteration.
  Combined with §52 (scaling loop fixed 8/12, profile/chroma
  gates) and §47 (no PSGen fill loops for encType=1), AVC SPS
  generation has no ramp-reachable loop bound.
- **[DEVICE]** Live AVC ramp attempts: `H264_Main_4_0` accepted;
  `NumberOfTemporalLayers` rejected `-12900` (no such AVC
  property in this session type); `DPBRequirements` set fails
  `-17691` at both N=17 and (via Allocate=false variant) N=17 —
  the AVC DPB setter rejects our dict form outright, before any
  encode. No AVC encode callback was produced in these attempts;
  sessions cleaned up, `vt.list (none)`, device responsive.
- **[INFERENCE]** AVC path is closed both statically (gated,
  loop-free writers; no fill loops) and dynamically (ramp vector
  unavailable via VT DPBRequirements). No AVC-derived kernel
  write/read primitive.

### 73.3 Integrity report for this append

- **Sources checked:** `/tmp/opencode/avc_vui2.asm` fresh decode,
  AVC live attempt logs (quoted `-12900`/`-17691` outcomes),
  §§47/52 AVC audits, §§40–72.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. Device left clean. Release/tag state, bundle ID,
  v0.2.2 assets, signing material, and `login.txt` remain untouched.

## 71. CopyData/SetFwBuf consumer audit: min-bounded, no mismatch sink — 2026-12-20

### 71.1 Scope

Append-only audit of FW-command/DART descriptor consumption after
surface creation. **[REPOSITORY]** = decodes of
`AVE_Surface::CopyData` (`0xfffffff0086c89ec`) and
`AVE_CHM_SetFwBuf` segment (`0xfffffff0085b8c80..8d40`).
No live probe was run for this section (no candidate sink was
found to probe; the §64 live IOSurface creation probe covers the
creation side). No controlled KRW/KASLR/SPTM/jailbreak.

### 71.2 Findings

- **[REPOSITORY]** `AVE_Surface::CopyData(src, dst, plane, buf)`:
  total length = signed min of three values —
  `min(srcSize=[src+256], dstSize=[dst+256])` then
  `min(requested, that)` (`0x86c8b8c..ba8` csel chains; negative
  totals skip the loop and return 0). Transfer is chunked
  through a bounce buffer sized by the caller's buf struct
  (`[buf+8]`, default 1024-byte allocation at `0x86c8b70`):
  per-chunk read/write counts are returned by the surface
  vtable calls and the loop subtracts actuals
  (`subs w27,w0; b.gt`) — a short/zero read aborts with `-1000`.
  Sizes `[surf+256]` come from kernel IOSurface objects
  (creation-validated, §§55/63/64), never from plugin fields.
  **No length/allocation mismatch sink.**
- **[REPOSITORY]** `AVE_CHM_SetFwBuf`: descriptor entries are
  written at 16-byte stride (`+19304/+19320/+19336/+19352`…
  counters at `+9880/+9884` incremented per entry) with the
  per-dimension loop hard-capped at 17 (`cmp x23,#16; b.eq`
  exit at `0x85b8cc8`), matching `CheckExternalInSurfaces`'
  17-cap (§52.2). FW cmd buffer is a fixed CHM struct; entry
  fields derive from kernel SurfaceSet objects. Bounded.
- **[INFERENCE]** FW-command/DART descriptor consumption after
  creation contains no deterministic terminating kernel copy
  with wrapped-size destination and true-length source: every
  length is either min-bounded (CopyData), creation-validated
  (IOSurface parse), or hard-capped (17-entry loops). The
  CalcBufSize 32-bit wrap (§63) is neutralized at creation.

### 71.3 Integrity report for this append

- **Sources checked:** `/tmp/opencode/copydata.asm` (fresh
  `work/dis.py` decode of `0x86c89ec..8e00`), SetFwBuf segment
  (`0x85b8c80..8d40`), §§52/55/63/64, §§40–70.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. Device left clean. Release/tag state, bundle ID,
  v0.2.2 assets, signing material, and `login.txt` remain untouched.

## 70. Bucket-fill groom with syslog: uniform wedge, no neighbor corruption — 2026-12-20

### 70.1 Scope

Append-only. **[DEVICE]** = groom70 sequence (va + v1..v6 +
va2) with continuous syslog (filtered HeartBeat excerpt committed
as `work/live_test_20261220/groom70_syslog.filtered.log`; full
capture retained locally only). No controlled
KRW/KASLR/SPTM/jailbreak.

### 70.2 Results

- **[DEVICE]** Victims v1–v6 (clients 2090–2140) allocated after
  va (2080, freed); va2 (2150) allocated from the freed slot and
  spun at first encode (120.4s, `-17691`). HeartBeats during spin:
  all victims `(1|1)` complete, attacker `(0|0)` pending —
  victims functionally intact throughout the write window.
- **[DEVICE]** Victim retests submitted ~16:17:10 all move to
  `(2|1)` and **none processes** for 2+ minutes (through va2
  invalidate at ~16:18:5x and past capture end 16:19:15), while
  `complete` times out `-17691` per victim and sessions are
  timeout-invalidated (retest-after-invalidate fast `-12912`).
  Fresh session `gc` afterwards encodes normally (280B).
- **[INFERENCE]** Behavior is **uniform across adjacency
  distance** (v1 nearest the reused slot through v6 farthest):
  no victim shows altered bytes, crashes, or differential
  recovery. This is single-workqueue head-of-line poisoning
  (§69), not deterministic neighboring-object corruption. Spin
  writes either land in chunk slack/free space or in
  not-re-Generated matrix fields that are unobservable via VT
  encodes. No chosen kernel-memory value change was
  demonstrated; no panic occurred.

### 70.3 Integrity report for this append

- **Sources checked:** groom70 control logs (callbacks,
  `-17691`/`-12912` outcomes), HeartBeat timeline quoted above
  (`groom70_syslog.filtered.log`), §§40–69.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. Device left clean (`vt.list (none)`). Release/tag
  state, bundle ID, v0.2.2 assets, signing material, and
  `login.txt` remain untouched.

## 69. Syslog-captured groom: workqueue poisoning, not neighbor corruption — 2026-12-20

### 69.1 Scope

Append-only. **[DEVICE]** = groomS sequence with continuous
syslog capture (filtered excerpt committed as
`work/live_test_20261220/groom_spin_syslog.filtered.log`;
full 91MB capture retained locally only). No controlled
KRW/KASLR/SPTM/jailbreak.

### 69.2 Timeline (kernel HeartBeats + client IDs)

- **[DEVICE]** `ga`=client 2040 (closed 16:07:50), `gv`=2050,
  `ga3`=2060. During ga3 spin (16:08:00–16:09:55) HeartBeats
  show `2050(1|1) 2060(0|0)` every 5s: victim idle-complete,
  attacker pending in Start/Generate. At 16:10:00 victim retest
  frame submits (`2050(2|1)`) and **never processes** —
  `(2|1)` persists through ga3 invalidate (16:12:4x) and past
  capture end (16:13:15+), while retest `complete` returns
  `-17691` at ~120s and the victim session then fast-fails
  `-12912`. Fresh session `gc` afterwards encodes normally.
- **[INFERENCE]** Mechanism is single-workqueue head-of-line
  poisoning: the spinning Generate holds `AVE_Drv::Process`
  serialization; victim frames queue behind it and time out.
  No evidence of neighbor-object corruption: victim's pre-spin
  frame completed normally, no altered bytes/crash, fresh
  sessions unaffected after teardown. (Neighbor VPSobj matrix
  corruption would in any case be unobservable — Generate runs
  only at Start and the ctor re-zeroes the matrix on reuse.)
  Deterministic neighbor corruption via spin writes: **not
  demonstrated and not observable by construction**.

### 69.3 Integrity report for this append

- **Sources checked:** groomS1–S6 control logs (timings,
  callbacks, `-17691`/`-12912` outcomes), filtered syslog
  timeline quoted above, §§40–68.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. Device left clean. Release/tag state, bundle ID,
  v0.2.2 assets, signing material, and `login.txt` remain untouched.

## 68. LeftAndRightViewIDs setter: bounded; writer enumeration complete — 2026-12-20

### 68.1 Scope

Append-only last-setter audit. **[REPOSITORY]** =
`AVE_Prop_HEVC_SetMVHEVCLeftAndRightViewIDs` (`0x2bd70896c`)
decode. No controlled KRW/KASLR/SPTM/jailbreak.

### 68.2 Findings

- **[REPOSITORY]** Count gate `==2` exactly (`cmp w24,#2;
  b.ne` error at `0x2bd7089d8`); loop i=0,1 stores element
  SInt32 to dword array `[x26+4i]` (aux-area base, cf. §60
  MVSeq setter bases) and low byte to byte array `[x27+i]`.
  No store reaches `session+7104`, `[1984]`, or `[3576]`;
  values bounded by count==2 geometry regardless of element
  content.
- **[INFERENCE]** With §§59–67, the writer enumeration for
  `VPS+3960` is complete at every granularity (direct,
  computed-base, setter-wide, Manage/Validate sources, kernel
  loops): attainable values are ramp (>255), loop-1/MV/aux/
  merged (<=16), and defaults (0/1). No writer sets 64..255,
  and no deterministic terminating kernel write primitive was
  found in any audited consumer. Remaining kernel effects are
  the §40.5 spin (timeout-suspended), FW wedges (§§42/53), and
  the videocodecd userspace overflow (§§43–44) — none is a
  controlled kernel read/write, and direct-IO bypass requires
  the Apple-restricted `aocp-client` entitlement (§57).

### 68.3 Integrity report for this append

- **Sources checked:** `0x2bd70896c` segment decode,
  §§59–67 enumerations, §§40–67.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. Device left clean. Release/tag state, bundle ID,
  v0.2.2 assets, signing material, and `login.txt` remain untouched.

## 64. Live IOSurface under-allocation probe: creation validation holds — 2026-12-20

### 64.1 Scope

Append-only live verification of §63's static conclusion.
**[DEVICE]** = `ioscreate` lab command probes (new harness command,
rebuilt/reinstalled v0.3.3); **[REPOSITORY]** = §55 parse audit.
No controlled KRW/KASLR/SPTM/jailbreak.

### 64.2 Results

- **[DEVICE]** `ioscreate 64 64 16384` (BGRA, BytesPerElement=4):
  created (id `0xcd`, bytesPerRow 256, allocSize 16384),
  `CVPixelBufferCreateWithIOSurface` status 0.
- **[DEVICE]** `ioscreate 4096 4096 4096` (AllocSize 4096 <<
  computed 67,108,864): **NULL** — rejected.
- **[DEVICE]** `ioscreate 268435456 64 4096` (huge width):
  **NULL** — rejected.
- **[DEVICE]** `ioscreate 4096 4096 67108864` (exact): created
  (allocSize 67108864, bytesPerRow 16384), pixel buffer wrap OK.
- **[INFERENCE]** IOSurface creation enforces exact checked size
  computation (§55) on device: no undersized-AllocSize surface
  with large logical dims is obtainable via IOSurfaceCreate, so
  no crafted descriptor reaches AVE DART mapping. AVE DPB surfaces
  are kernel-created with CalcBufSize-derived sizes (§63) and fail
  creation cleanly under wrap. Closed with live evidence.

### 64.3 Integrity report for this append

- **Sources checked:** `ioscreate` live probe log (quoted above),
  `exploit/0x1break/main.m` (`ioscreate` command), §§55/63.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. Device left clean. Release/tag state, bundle ID,
  v0.2.2 assets, signing material, and `login.txt` remain untouched.

## 62. Loop-1 zero-fill grooming experiment: chunk-bounded, no neighbor reach — 2026-12-20

### 62.1 Scope

Append-only. **[DEVICE]** = groomseq A–D live sequence;
**[REPOSITORY]** = client allocation geometry (§58).
No controlled KRW/KASLR/SPTM/jailbreak.

### 62.2 Results

- **[DEVICE]** `ga`+`gv` small-encoded (113B callbacks), `ga`
  freed. `ga2` (MainStill, Usage=1, RCMode=20, DPB=2, NTL=17000,
  `w24=0`): first encode returns instantly, callback `-17691`
  (PTL gate on `VPS+8=16999`), no panic. `gv` re-encode
  afterwards: normal (21B second-frame callback, clean complete).
- **[DEVICE]** `ga4` (same config, NTL=20000; loop-1 zero-fill end
  at `client+18040+4*19999 = client+98036`, i.e. ~14KB past the
  83,912-byte request): first encode likewise instant `-17691`,
  no panic, device pingable. `gv` re-encode afterwards: normal
  (21B, clean). All sessions then invalidated/released cleanly;
  `vt.list (none)`.
- **[INFERENCE]** Loop-1 writes past the client request end land
  in the allocation's own zone-chunk slack (6-page chunk =
  98,304 bytes; fault boundary at NTL=20067 matches the known
  mapped-boundary fault, §38). No neighboring chunk is reached
  before the fault boundary, and the freed-slot reuse hypothesis
  (ga2/ga4 reusing ga's chunk immediately before gv's) produced
  no observable corruption of `gv` at either NTL=17000 or 20000.
  Deterministic terminating heap writes via loop-1 are therefore
  confined to the attacker's own chunk slack with value
  `w24∈[0,16]` — no neighbor-object primitive.

### 62.3 Integrity report for this append

- **Sources checked:** groomseq A–D control logs (callbacks,
  `-17691` outcomes, clean releases quoted), §58 geometry,
  §§40–61.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. Device left clean. Release/tag state, bundle ID,
  v0.2.2 assets, signing material, and `login.txt` remain untouched.

## 78. Chunk-2 consumers beyond [3576] exist, but zero-overflow cannot reach chunk-2 past a pre-chunk gate — 2026-12-20

### 78.1 Scope

Append-only follow-up to §77 (which scanned only
`#3404/#3576/#5832`). **[REPOSITORY]** = full immediate scan of
`3160..6967` in `work/ave2_text_exec_2701_fixed.asm` (181 distinct
offsets; most bases are CHM/Cmd/FrameInfo/RPS/VPS objects, not
client) + segment decodes. **[DEVICE]** = count=1 UserRPS
zero/ones overflow bracket probes (64x64 HEVC_Main_5_1 shape of
§44, `rps:` set first, other setters after). No controlled
KRW/KASLR/SPTM/jailbreak.

### 78.2 Static map: other client-base chunk-2 consumers

- **[REPOSITORY]** Client-base (x19=client) functional consumers
  beyond `[3576]` (TuneParam): `[3172]` in `AVE_Client_Config`
  (`0x85dfb5c`, encType `[624]` in {1,2}) feeds
  `AVE_Perf_DecideInputQueueNum` and is packed into the FW cmd
  (`bfi/orr` at `0x85dfb7c..98`); `[3568]`/`[3572]` (encType==2
  only) and `[5688]` (`cmp #1; b.lt`) are boolean gates in
  `AVE_Work_Enc_CalcRefNum` that `csel`-zero the ref-num
  candidate (`0x8709698..9704`); `[4160]`/`[4164]` in
  `AVE_Client_Config`; `[3200]`/`[3204]`/`[3800]`/`[4180]`/
  `[5708]` in `AVE_Client_DecidePFThroughputMode`. All are
  small-integer config/flag consumers — none is a loop bound
  or pointer in the audited segments.
- **[REPOSITORY]** `[3552]` hits are **not** client fields:
  stores/loads are on the `HEVC_RPS` `this` object
  (`HEVC_RPS::Init 0x8736a4c`, `calc_rps 0x8738d04`) and
  `AVE_Prop_Cfg_HEVC_Print` logging. `[5660]`/`[6036]`
  (`AVE_Client_CheckCommonInfo`, base x21) are not proven
  client-based (x21 is the UserKernel_Data-derived pointer in
  that function family); not counted as chunk-2 consumers.
- **[INFERENCE]** A surviving chunk-2 field other than `[3576]`
  does exist statically (chiefly `[3172]`, `[3568]`, `[5688]`),
  but all are bounded config flags whose corruption changes
  queue/ref-num *decisions*, not a terminating write.

### 78.3 Live bracket: Prepare gate sits before chunk-2

- **[DEVICE]** Baseline `chunk2_base78` (no RPS): callbacks
  `status=0 sb=1 bytes=113/21`, clean. `rps-first` order control
  `neg=200 val=0`: identical success (113/21, status 0) — order
  is not the failure cause.
- **[DEVICE]** Zero-fill extent failures (all clean
  `status=-12912 sb=0`, no panic/timeout, `vt.list (none)`):
  `neg=12000` (end `session+73900`) **passes** (113B callback);
  `neg=12150` (end `session+74200`) fails; `neg=12246` (end
  exactly `session+74392`, chunk-2 source start) fails;
  `neg=12460` (into chunk-2, covering `[3576]`) fails. The
  Prepare/Validate gate field(s) zeroing breaks lie in
  `session+73900..74200` (DW-cfg head `session+73728+172..472`),
  **before** the chunk-2 copy source.
- **[DEVICE]** Uniform `val=1 neg=12460` fails earlier still:
  the following `DPBRequirements` setter itself returns
  `-12912` (script aborted at the setter; session cleaned up).
  No uniform-pattern (all-0 or all-1) count=1 overflow reaches
  chunk-2 with a surviving encode.
- **[INFERENCE]** Reaching chunk-2 requires a surgical pattern
  (correct values at the `73900..74200` gate halfwords, target
  value at the chunk-2 field) — the current uniform `rps:`
  builder cannot express it, and the gate defaults are not
  known from any getter. Even if crafted, the reachable
  non-`[3576]` consumers are bounded flags (§78.2), so this
  avenue yields no deterministic terminating kernel write.
  Recorded closed for uniform patterns; surgical-pattern
  extension is not pursued without a payoff consumer.

### 78.4 Integrity report for this append

- **Sources checked:** kernel immediate scan `3160..6967`
  (181 offsets, bases classified by function), CalcRefNum
  (`0x8709660..`) and Client_Config (`0x85dfb40..`) segment
  decodes, live logs `work/live_test_20261220/chunk2_*.txt/.log`
  (base78, probe78z/79z/80ord/81m/82m/83m/84v1; quoted
  `status=0/-12912` outcomes), §§42–44/77.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. Device left clean (`vt.list (none)`, ping OK).
  Release/tag state, bundle ID, v0.2.2 assets, signing material,
  and `login.txt` remain untouched.

## 79. Surgical UserRPS pattern: gate value not 0/1 at tested positions; avenue closed — 2026-12-20

### 79.1 Scope

Append-only follow-up to §78.3. **[REPOSITORY]** = harness
`rps:` builder extended with surgical `patch=` support
(ranges `S~E~V`, singles `IDX=V` over negative-array halfword
indices; `exploit/0x1break/main.m`), rebuilt/re-signed offline
(v0.3.3, same bundle/version reporting) and installed.
**[DEVICE]** = extent bisection + surgical probes targeting
chunk-2 `[3172]` (`session+74404`, idx 12252) with value 7.
No controlled KRW/KASLR/SPTM/jailbreak. No kernel-memory
change was demonstrated.

### 79.2 Extent bisection (zero-fill, val=0)

- **[DEVICE]** Passing extents: `neg=12000` (end
  `session+73900`), `neg=12018` (end 73936), `neg=12022`
  (end 73944) — all `status=0 sb=1 bytes=113/21`.
  Failing extents: `neg=12027` (end 73954) and above —
  clean `status=-12912 sb=0`. The Prepare gate halfword(s)
  whose zeroing breaks validation lie in
  `session+73944..73954` (idx 12022..12026; DW-cfg
  `session+73728+216..226`). No DW_Retrieve store at
  `+216..+226` exists in the Retrieve region (computed
  bases); field identity unresolved.

### 79.3 Surgical patch attempts (all neg=12260, [3172]=7)

- **[DEVICE]** `patch=12022~12150~1` (wide gate=1): following
  `DPBRequirements` setter itself fails `-12912` (script
  aborted at setter; session cleaned up).
- **[DEVICE]** `patch=12018~12037~1`: same DPB-setter
  `-12912` failure.
- **[DEVICE]** `patch=12022=1` (single): setters pass,
  encode fails clean `-12912 sb=0`.
- **[DEVICE]** `patch=12022~12027~1` (narrow gate=1):
  setters pass, encode fails clean `-12912` (long
  invalidate lag ~88s, then clean busy=0).
- **[DEVICE]** `patch=12024=1` and `patch=12026=1`
  (singles, after app relaunch recovery): both fail clean
  `-12912 sb=0` at encode.
- **[DEVICE]** Side effect: after some failed patch
  sessions the next `vt.create` wedged >300s (videocodecd
  workqueue poisoning, cf. §§69–70); recovered by lab-app
  relaunch (`--skip-install` deploy), baseline create then
  verified ok. No panic at any point; final state
  `vt.list (none)`, busy=0, ping OK.

### 79.4 Assessment

- **[INFERENCE]** The gate field(s) at `session+73944..73954`
  accept neither 0 (encode `-12912`) nor 1 in any tested
  placement (singles at idx 12022/12024/12026, narrow or
  wide ranges) — the correct value is some other
  default/range value, not discoverable from any getter.
  Brute-forcing it would at best reach `[3172]` — a bounded
  input-queue config flag (§78.2) with no terminating
  kernel write. The surgical UserRPS avenue is therefore
  **closed**: uniform patterns gated before chunk-2 (§78),
  surgical patterns gated at `73944..73954` with unknown
  required values and no payoff consumer beyond it.

### 79.5 Integrity report for this append

- **Sources checked:** `exploit/0x1break/main.m` (`rps:`
  builder patch support), live logs
  `work/live_test_20261220/chunk2_patch*.txt/.log`,
  `chunk2_bis12022.log`, `chunk2_recover78.*` (quoted
  `-12912`/`status=0` outcomes and wedge/relaunch recovery),
  DW_Retrieve region store scan (+208..+232: none), §§77–78.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. No chosen kernel-memory value change was
  demonstrated. Device left clean (`vt.list (none)`, busy=0).
  Release/tag state, bundle ID, v0.2.2 assets, signing material
  (new `work/0x1Break-patch-signed.ipa`, `work/sign_patch79/`
  remain gitignored/untracked), and `login.txt` remain untouched.

## 80. Outside VT/AVE: AGX GPU user client opens (type 1); selectors 0-7 reject — 2026-12-20

### 80.1 Scope

Append-only first probe outside the exhausted VT/AppleAVE2
surface. **[DEVICE]** = service enumeration + `io.open` sweep +
AGX selector probes from the lab app. **[REPOSITORY]** =
`AGXDeviceUserClient` vtable decode (chained-pointer decode via
`tools/ktviews.py:chained_ptr`, base `0xfffffff007004000`).
No controlled KRW/KASLR/SPTM/jailbreak; no kernel-memory
change demonstrated.

### 80.2 Service sweep from this app

- **[DEVICE]** Enumeration (`services <filter>`): AGX family
  present (`AGXAcceleratorG16P`, firmware mappers); ANE family
  present (`ane`, `dart-ane`, `mapper-ane`, `H11ANE`); SEP
  family present (`AppleSEPManager`, `dart-sep`, endpoints);
  `GPU`/`IOGPU`/`IOMobileFramebuffer`/`IOAccelerator` name
  filters empty.
- **[DEVICE]** `io.open` results: `AGXAcceleratorG16P`
  type 1 **opens successfully** (`uc` handle issued); types
  0/2048/2049 -> `0xe00002c7`. `AppleH16IO` type 0 ->
  `0xe00002c7`. `AppleSEPManager` type 0 -> `0xe00002c2`.
  `ane`/`dart-ane`/`mapper-ave` by name -> not found (name
  matching). Unlike AppleAVE2 direct IO (entitlement-blocked,
  §57), the AGX device user client is reachable from this
  sandboxed app at type 1 — the same connection type the
  graphics stack itself uses.

### 80.3 AGX selector probes and static dispatch

- **[DEVICE]** Selectors 0-7 with empty scalar/struct args on
  the open AGX handle: **all** return `kr=0xe00002c2`,
  scalarOut zeroed, no panic/timeout, handle closed cleanly.
  Uniform rejection — either the dispatch index range does
  not cover 0-7 for this client, or every handler requires
  inputs not supplied. No selector produced data.
- **[REPOSITORY]** `AGXDeviceUserClient` vtable
  (`0xfffffff007dbc220`, 220 entries decoded): AGX-specific
  overrides cluster at indices 168-218 (code
  `0x834d4a0..0x834f300` region, mostly stripped of names in
  the symbol DB — only ctor/vtable/gMetaClass exported). One
  candidate dispatch at `0x834d4a0` gates an index `<=2`
  with a 3-entry u32 table and returns
  `0xe02c01bc`-class errors out of range, but its class
  identity (device client vs debug-buffer client) is not
  yet confirmed. Full `externalMethod` /
  `getTargetAndMethodForIndex` mapping is unresolved.

### 80.4 Assessment

- **[INFERENCE]** The AGX GPU user client is a real newly
  reachable kernel surface from this app, but with no known
  27.0.1 bug hypothesis and an unmapped selector space it
  yields no primitive yet. Empty-arg probes 0-7 are fully
  rejected. Pursuing it requires (a) complete method-table
  recovery for `AGXDeviceUserClient`/`IOGPUUserClient`, and
  (b) a specific validation flaw in a handler taking
  lengths/descriptors — neither established here. Recorded
  as the first outside-surface lead; not a KRW result.

### 80.5 Integrity report for this append

- **Sources checked:** live logs
  `work/live_test_20261220/svc_open_sweep1.log`,
  `svc_agx_probe1.txt/.log` (quoted `0xe00002c7`/`0xe00002c2`
  outcomes and type-1 open success), vtable decode output
  (indices 168-218 AGX overrides), `0x834d4a0` segment
  decode, §§40-79 exhaustion record.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. No chosen kernel-memory change demonstrated.
  Device left clean (handles closed, `vt.list` empty, ping OK).
  Release/tag state, bundle ID, v0.2.2 assets, signing material,
  and `login.txt` remain untouched.

## 81. AGX dispatch solved: scalar-capacity was the BadArgument; handlers invoke; CVE-2025-24257 fix verified locally — 2026-12-20

### 81.1 Scope

Append-only deep-dive on the AGX/IOGPU user client opened in
§80. **[REPOSITORY]** = kernelcache decodes (method tables,
handlers, vtable diffs) + XNU `IOUserClient.h` struct layouts.
**[DEVICE]** = live selector invocations from the lab app.
**[EXTERNAL]** = A5omics/agx-research (macOS 26.3 audit),
saaramar restricted-userclient notes, Apple advisories/NVD,
DFSEC CVE-2025-24257 writeup, SKVLENT iOS27 PoCs — all
unverified until matched locally. Harness gained `io.acall`
(async) and an exact scalar-output-capacity option on
`io.call` (`-` outbuf placeholder + cap arg). No controlled
KRW/KASLR/SPTM/jailbreak; no chosen kernel-memory change
demonstrated. First successful AGX handler invocations are
recorded honestly below.

### 81.2 Method table recovered (FACT, local decode)

- **[REPOSITORY]** `IOGPUDeviceUserClient::getTargetAndMethodForIndex`
  (`0xfffffff009d393f4`): selector `<=55`, 24-byte
  `IOExternalMethodDispatch` entries, two tables selected by
  `[this+259]&1` (`0x103`): full `sDeviceMethods`
  (`0xfffffff00816ff10`) vs restricted stub table
  (`0xfffffff008170450`, entries 27+ -> `0x9d38738` returning
  `0xe00002e2`). AGX wrapper (vtable idx168, `0x834f0f8`):
  selector 263 swaps in a private dispatch, else tail-calls
  the above. Architecture contrast: AVE/IOSurfaceRoot clients
  override legacy `externalMethod` directly (idx186) and
  never pass this gate; AGX does.
- **[REPOSITORY]** Full table (B) handlers include:
  0/1 info getters, 2 (536-byte info), 6 `s_new_command_queue`,
  8 `s_new_resource` (variable sizes), 25
  `s_submit_command_buffers`, 36 `s_create_resource_iosurface`
  (3 scalars + struct), 38/39 resource backing replace,
  42 `s_create_io_command_queue`, 45 `s_submit_io_commands`,
  49 `s_perform_io`, 52/53 group add/remove resources.

### 81.3 Root cause of uniform BadArgument (FACT)

- **[REPOSITORY + DEVICE]** Two independent gates, both
  returning `0xe00002c2`:
  1. Sync: base `IOUserClient::externalMethod` exact-count
     checks (XNU source semantics). AGX sel0-5 require
     `scalarOutputCount == 0`, but the harness passed its
     capacity (16) in `scalarOutputCount` -> BadArgument
     before any handler ran. AVE/IOSurfaceRoot selectors use
     variable-size checks (`0xffffffff`), hiding the bug.
  2. Async (<=55): `getTargetAndMethodForIndex` rejects
     `[args+16] != 0`; `IOExternalMethodArguments+16` is
     `asyncReference` (XNU header layout: version, selector,
     asyncWakePort, asyncReference, ...). Async submission
     presets it -> BadArgument by design; these legacy-table
     methods are sync-only through this dispatch.
- **[DEVICE]** With exact capacity 0: sel0 (64B), sel2
  (536B), sel3 (8B) all return `kr=0x0` with structured data.
  sel16 (8B), sel17 (4B) also `kr=0`. Sel21 `kr=0` proves the
  type-1 client uses the **full** table (restricted stub
  would return `0xe00002e2`); `[this+259]` bit0 is the
  `com.apple.private.gpu-restricted` entitlement cache —
  lacking it yields the full table (inverted polarity,
  saaramar **[EXTERNAL]**, confirmed locally by the stub
  discriminator). Sel27 returns handler-internal
  `0xe00002c2` for scalar 0 (validation, not dispatch).
- **[DEVICE]** Type `0x100005` (Metal's, per A5omics
  **[EXTERNAL]**) open from this app: `0xe00002c7`
  (NotPrivileged). Type 1 is the app-reachable type.
- **[DEVICE]** `io.acall` sel263: submit accepted (`kr=0`,
  bypasses both gates via `b.hi`), handler (`0x834f12c`,
  one-time init w/ device lock+flag) never completes within
  60s over two attempts. `io.acall` completion parsing
  (`res@+96`) is inherited from the AVE wake format and is
  unverified for AGX notifications — untested because no
  AGX async completion has been observed. Hypothesis:
  handler expects `asyncReference[0..2]` registration data
  (wake port + refs) we did not supply in valid form.

### 81.4 Documented flaws checked against this build

- **[EXTERNAL -> REPOSITORY verified]** CVE-2025-24257
  (IOGPUFamily `newResourceGroup` capacity<64 underflow ->
  OOB read/write; fixed iOS 18.4, Wang Yu / DFSEC writeup):
  local `IOGPUResource::newResourceGroup`
  (`0xfffffff009d436d0`) begins `cmp w2,#63; b.hi` ->
  log-and-return-NULL, then power-of-two check. **Fix
  present in 27.0.1; avenue closed.** (s_new_resource
  resType=3 reaches this function, so the guard covers the
  documented PoC shape.)
- **[EXTERNAL]** CVE-2024-44197 (IOGPUFamily, fixed macOS
  15.1/14.7.1/13.7.1, Oct 2024): real per Apple/NVD; no iOS
  listing found; predates this build by ~2 years.
- **[EXTERNAL]** A5omics macOS 26.3 AGX audit (M2/M3/M4):
  full selector map, chain replicator, conclusion "no
  exploitable bugs found; kernel side tight" — including
  trap-0 fast path, slow-path `count*cb_size` overflow
  checks (`umulh` + exact-size + `cb_size == queue.limit`),
  PAC-authenticated `group_add_resources` first qword.
  Their selector numbering differs slightly from this
  build's (max 0x3b there vs 55+263 here); treat as guide,
  not ground truth.
- **[EXTERNAL]** SKVLENT iOS 27.0.1 PoCs independently
  confirm CVE-2026-112705 is panic-only (matches §§38/62).

### 81.5 Assessment and open questions

- **[INFERENCE]** AGX at type 1 is now a *callable* surface
  (info getters proven live), with the full dispatch table.
  No validation flaw has been found in it on this build:
  the one documented OOB (CVE-2025-24257) is patched
  locally, and the independent macOS audit found the
  submission/resource paths tightly checked. Remaining
  unprobed areas: trap dispatch (`getTargetAndTrapForIndex`,
  harness has no trap command), `s_create_resource_iosurface`
  (sel36) struct validation, `s_new_resource` variable-size
  handling beyond the patched group path, and sel263's
  async registration contract. None is a demonstrated
  kernel-memory change; pursuing them needs a new-flaw
  hypothesis, not more reachability probes.
- **Unanswered:** exact `IOExternalMethodArguments` field
  semantics beyond +16/+88 (structureOutput confirmed at
  +88 in sel0 handler); sel263 handler's expected reference
  triple; whether trap-0 validation differs from the
  method path on this build.

### 81.6 Integrity report for this append

- **Sources checked:** local method-table dumps (both
  tables, 56 entries),(sel0 handler, `newResourceGroup`
  prologue, stub `0x9d38738`, vtable diffs idx168/186 for
  AGX/AVE/IOSurfaceRoot), live logs
  `svc_agx_cap0.log`/`svc_agx_table.log`/`svc_agx_acall1.log`/
  `svc_agx_acall263.log` (quoted `kr=0x0` successes and
  `0xe00002c2` failures), XNU `IOUserClient.h` (structure
  layouts, 2022 dispatch semantics), A5omics selector-map +
  README, saaramar restricted notes, Apple/NVD CVE-2024-44197
  and CVE-2025-24257 records, DFSEC writeup, SKVLENT README,
  §§40-80.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. AGX info-getter success is reachability +
  handler invocation only; no chosen kernel-memory change
  demonstrated. Device left clean (handles closed, ping OK).
  Release/tag state, bundle ID, v0.2.2 assets, signing material,
  and `login.txt` remain untouched.

## 82. Trap dispatch not identifiable in stripped symbols; external-repo cross-checks negative — 2026-12-20

### 82.1 Scope

Append-only. **[REPOSITORY]** = trap-symbol/vtable analysis of
the 27.0.1 kernelcache + §81 follow-ups. **[EXTERNAL]** =
ramonburf/Tims-Cooked, AzozzALFiras/iOS-Research (user-supplied
repo list), ADevWithAnIdea/agx-re — claims below are theirs,
contradictions noted, nothing upgraded. No controlled
KRW/KASLR/SPTM/jailbreak; no kernel-memory change.

### 82.2 Trap recovery attempt (negative)

- **[REPOSITORY]** No `Trap` symbols for IOGPU/AGX exist in the
  27.0.1 symbol DB (class methods stripped; only ctor/vtable
  survive). Inherited IOGPUDevice vtable overrides at idx86
  (`0x9d360cc`: global-call + `[this+248]` store — start/init
  shaped) and idx87 (`0x9d392b8`: `[this+256]` bit0-gated
  wrapper chain, returns immediately when clear) do not
  present as a selector-indexed trap table (no index compare,
  no entry-size multiply). Trap dispatch
  (`getTargetAndTrapForIndex`-family) therefore remains
  unmapped from symbols alone; A5omics' macOS trap probing
  **[EXTERNAL]** found shape-only validation on trap 0.
  Harness has no trap command; adding one without a mapped
  table/range is blind probing, not pursued this round.

### 82.3 External cross-checks (all unverified locally)

- **[EXTERNAL]** Tims-Cooked (iOS 27.0.1 jailbreak research,
  explicit "does not contain one"): their AGX (G18P) user
  client measured openable from a sandboxed app, but
  index-accepting commands sit behind an exclusive-owner
  check + private entitlement, and the 27.0.1->27.2 diff in
  that extension touches none of those paths (consistent
  with §81's owner/entitlement gating picture at type 1).
  CVE-2026-112507 resolved by them to the HID descriptor
  accessor OOB (index==count), device-attach scoped, no
  app ingress. Their overall verdict: no kernel R/W
  established on target devices.
- **[EXTERNAL]** AzozzALFiras/iOS-Research claims sandbox
  escape (CVE-2026-112706), KASLR (GPU_KPTR/F1OOB), and
  kernel read (CVE-2026-112477 IOSurface UAF + vm_remap),
  with kwrite as sole blocker. **Contradicted** by SKVLENT
  (112706 = cross-container read via mediaplaybackd, no
  R/W; 112705 panic-only) and not corroborated by
  Tims-Cooked's exact-build reviews. Treated as unverified
  claims; none reproduced or relied upon here.
- **[EXTERNAL]** ADevWithAnIdea/agx-re: clean-room G16/G17
  userspace RE (LLVM/Mesa-oriented); no security findings
  surfaced in its README/docs index. AsahiLinux/xnu/ipsw/
  Ghidra/angr/llvm/m1n1 from the same list are tooling or
  ABI-oracle sources already represented locally
  (`tools/kern.py`, `work/dis.py`, XNU headers via §81).

### 82.4 Assessment

- **[INFERENCE]** Every independently documented AGX/IOGPU
  flaw reachable from this app class is either patched on
  27.0.1 (CVE-2025-24257, verified §81.4) or gated
  (owner/entitlement for index commands; PAC-authenticated
  group-add per A5omics). The callable type-1 surface
  (§81) currently offers info getters and resource/command
  creation behind tight shape validation. A kernel-memory
  change via AGX would require a new, locally-verifiable
  validation flaw — candidates left are sel36
  (`s_create_resource_iosurface`) struct handling and
  sel8 variable-size `s_new_resource` beyond the patched
  group path, both needing handler-level decodes before
  any live fuzzing is justified.

### 82.5 Integrity report for this append

- **Sources checked:** trap-symbol census (0 hits), idx86/87
  segment decodes, vtable diffs §81, Tims-Cooked README
  (AGXG18P + CVE-2026-112507 + status sections),
  AzozzALFiras README (claim table + contradictions vs
  SKVLENT §81), ADevWithAnIdea README, §§80-81.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. No external claim adopted. Device left clean
  (AGX handles closed in §81 probes; ping OK). Release/tag
  state, bundle ID, v0.2.2 assets, signing material, and
  `login.txt` remain untouched.

## 83. Sel36/sel8 handler decodes: validation present, no live probe warranted — 2026-12-20

### 83.1 Scope

Append-only. **[REPOSITORY]** = decodes of
`s_create_resource_iosurface` wrapper (`0xfffffff009d376e4`) +
`IOGPUDevice::create_resource_iosurface` (`0xfffffff009d56804`)
and `s_new_resource` wrapper (`0xfffffff009d36c6c`) +
userclient pass-through (`0xfffffff009d39524`) +
`IOGPUDevice::new_resource` prologue (`0xfffffff009d55b10`,
0xcf4 bytes to next symbol). **No live probe was run**: the
precondition (a concrete length/descriptor flaw) was not met.
No controlled KRW/KASLR/SPTM/jailbreak.

### 83.2 Correction to §81 table labels

- **[REPOSITORY]** `IOExternalMethodDispatch` field order is
  `{function, checkScalarInputCount, checkStructureInputSize,
  checkScalarOutputCount, checkStructureOutputSize}` (XNU
  header). §81.2's dump labeled fields 3/4 as
  out/structIn; correctly: raw `(scalarIn, structIn,
  scalarOut, structOut)`. Zero-field entries (sel0-5 getters)
  are unaffected; sel36 is `(3,0,1,0)` = 3 scalar inputs,
  0 struct in, 1 scalar out, 0 struct out (matches its
  handler writing one qword to `[args+72]` scalarOutput).

### 83.3 Sel36: create_resource_iosurface — validated

- **[REPOSITORY]** Wrapper reads scalars from
  `args+32` (scalarInput): s0=`[+0]` (u32 object ID),
  s1=`[+8]`, s2=`[+16]` (u64 each), calls
  `IOGPUDevice::create_resource_iosurface(dev, s0, s1, s2, &outId)`;
  on success writes outId to scalarOutput. No struct input
  is parsed.
- **[REPOSITORY]** Device side: looks up object by s0 ID
  (null -> error), requires type tag `([obj+16] & 0x7f) == 0`,
  fetches backing memory via `[obj+40]` + `wire()`, then
  checks: carry-free `s1+s2`, `(s1|s2)>>32 == 0` (both fit
  u32), and `s1+s2 <= wired_length` (length from memory
  vtable+176 call). Offset/size are suballocations inside
  an existing validated backing object — no descriptor
  length derives from unchecked fields. **No flaw.**

### 83.4 Sel8: new_resource — validated at entry

- **[REPOSITORY]** Wrapper: if `structureInputDescriptor`
  (`args+64`) present, length comes from the descriptor
  (kernel IOMemoryDescriptor, map+length calls); else from
  `args+56` (structureInputSize) with ptr `args+48`. Gate:
  length `>= 88` (`cmp x3,#88`) and structOutput non-null,
  else BadArgument. Pass-through to
  `IOGPUDevice::new_resource` (`0xfffffff009d55b10`).
- **[REPOSITORY]** Device entry (prologue audited): repeats
  `len >= 88`; reads args fields (`+56` capacity, `+60`,
  `+72` size, `+21` byte, `+80`); size field compared
  against a computed bound with `mul` + `umulh`
  overflow check (`cmp` at `0x9d55c34`); resource-type
  dispatch compares against 1/63/64/128/130. The
  resType=3 group path reaches `newResourceGroup`, whose
  capacity>=64 guard was verified in §81.4. Full 0xcf4-byte
  body + callees not exhausted here, but every
  length/size computation in the entry region is checked.
  **No concrete flaw identified.**

### 83.5 Assessment

- **[INFERENCE]** Neither handler presents the
  length/descriptor mismatch precondition for a live probe:
  sel36 never parses a struct and bounds its offset/size
  against a wired allocation; sel8's lengths come from a
  kernel descriptor or a size-checked struct with
  overflow-checked internal computations. Consistent with
  A5omics' independent "kernel side tight" result
  **[EXTERNAL]**. AGX type-1 surface is now dispositioned:
  dispatch solved (§81), documented flaws patched/gated
  (§§81-82), remaining creation handlers validated at
  entry (§83). No kernel-memory change demonstrated; no
  further AGX live probing justified without a new
  flaw hypothesis from deeper device-side callees.

### 83.6 Integrity report for this append

- **Sources checked:** sel36 wrapper + device function
  decodes (key checks quoted), sel8 wrapper +
  pass-through + device prologue decodes, XNU dispatch
  struct layout, §§80-82.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. No live device write was performed for this
  section (conditional probe not triggered). Device left
  clean. Release/tag state, bundle ID, v0.2.2 assets,
  signing material, and `login.txt` remain untouched.

## 84. new_resource deeper callee audit: dispatch+entry validated, no flaw — 2026-12-20

### 84.1 Scope

Append-only. **[REPOSITORY]** = full-body decode of
`IOGPUDevice::new_resource` (`0xfffffff009d55b10`, 0xcf4 B,
829 insns) + entry-region decodes of three callees:
`newResourceWithClientBuffer` (`0xfffffff009d41ec4`, 0x380 B),
`newResourceWithClientAddressRanges`
(`0xfffffff009d431c0`, 0x510 B), `newResourceWithIOSurface`
(`0xfffffff009d42e44`, 0x37c B). **No live probe was run**
(conditional precondition not met). No controlled
KRW/KASLR/SPTM/jailbreak.

### 84.2 Findings

- **[REPOSITORY]** `new_resource` body beyond the §83
  prologue contains exactly one multiply pair (the
  already-audited `mul`/`umulh` at `0x9d55c04/1c`) and one
  `udiv`; the rest is a resource-type dispatch
  (compares against 1/3/63/64/128/130, `+4` byte-swapped
  field `ror #8 <10` gate) to seven callees:
  `newResourceGroup` (patched guard, §81.4),
  `newVirtualResource`, `newResourceWithIOSurface`,
  `newResourceWithParentResourceID`,
  `newResourceWithClientBuffer`, `newResourceWithOptions`,
  `newResourceWithClientAddressRanges`. Repeated
  `cmp #130` type re-checks at `0x9d560d0/0x9d564a4`.
- **[REPOSITORY]** Callee entry regions: ClientBuffer
  compares its size arguments against buffer lengths
  (`cmp x21,w0,sxtw` / `cmp x21,x22`); ClientAddressRanges
  checks count fields against descriptor length
  (`cmp x20,#0; ccmp x26,#0; ccmp x26,x8` chain at
  `0x9d43234..240`, length from `[x3+24]`); IOSurface
  callee re-checks type fields (`cmp #130/#64`). No
  unchecked multiply, allocation size, or descriptor
  length was found in any audited entry region.
- **[INFERENCE]** The sel8 creation tree is validated at
  wrapper (§83), device entry (§83), type dispatch, and
  callee entries (this section). Combined with A5omics'
  independent subset probing **[EXTERNAL]** (252/354
  field mutations accepted on macOS, none leaking into
  downstream behavior), no concrete flaw candidate
  remains at entry level. Full bodies of the seven
  callees (0x37c-0x9ac B each) were not exhaustively
  audited — recorded as the limitation; a flaw there
  would need deeper per-callee work beyond this round's
  bounded scope, and trap dispatch remains unmapped (§82).

### 84.3 Integrity report for this append

- **Sources checked:** full `new_resource` decode
  (`/tmp/opencode/gpu_newres_full.asm` counts: 1 mul-pair,
  1 udiv, 15 compares), callee prologue decodes, §81.4 fix
  verification, §§80-83.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. No live device write was performed for this
  section (conditional probe not triggered). Device left
  clean. Release/tag state, bundle ID, v0.2.2 assets,
  signing material, and `login.txt` remain untouched.

## 85. All seven newResourceWith* callee bodies audited: no unchecked arithmetic — 2026-12-20

### 85.1 Scope

Append-only completion of §84's stated limitation.
**[REPOSITORY]** = full-body decodes of all seven
`IOGPUDevice::new_resource` callees in the 27.0.1
kernelcache, script-scanned for multiplies/divides,
compares, and backward-branch loops. **No live probe was
run** (conditional precondition not met). No controlled
KRW/KASLR/SPTM/jailbreak.

### 85.2 Findings

- **[REPOSITORY]** Full-body arithmetic census:
  `newVirtualResource` (619 insns, 0x9ac B): 0 mul/div,
  0 loops, 11 compares (type tags 130/64/3 + null/16).
  `newResourceWithClientBuffer` (224 insns): 0 mul, 0 loops.
  `newResourceWithClientAddressRanges` (324 insns): 0 mul,
  0 loops. `newResourceWithIOSurface` (223 insns): 0 mul,
  0 loops. `newResourceWithParentResourceID` (305 insns):
  0 mul/div, 0 loops. `newResourceWithOptions`
  (330 insns): 0 mul/div, 0 loops. `newResourceGroup`
  entry guard verified §81.4.
- **[REPOSITORY]** The only multiply in the entire sel8
  creation tree remains the device-entry pair
  (`mul`+`umulh` overflow-checked, §83.4). Every callee
  delegates sizing to descriptor/wire lengths or fixed
  allocations via SysMemory helpers; no allocation size,
  copy length, or loop bound is computed from
  plugin-controlled struct fields anywhere in the tree.
- **[INFERENCE]** The AGX sel8 surface is now dispositioned
  end-to-end (wrapper -> device dispatch -> all seven
  callees): no concrete unchecked length/descriptor flaw
  exists in the audited code, matching A5omics'
  independent subset-probing result **[EXTERNAL]**. Trap
  dispatch remains unmapped from symbols (§82) but was
  externally probed shape-only by A5omics; recovering it
  locally would require vtable-slot identification beyond
  stripped symbols, with no flaw hypothesis to test.
  A kernel-memory change via AGX type-1 is therefore not
  pursued further without new evidence.

### 85.3 Integrity report for this append

- **Sources checked:** full-body decodes
  (`gpu_virt_full.asm`, `gpu_cb_full.asm`,
  `gpu_ranges_full.asm`, `gpu_iosr_full.asm`,
  `gpu_parent_full.asm`, `gpu_options_full.asm` in /tmp;
  census counts quoted), `new_resource` full decode §84,
  §§80-84.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. No live device write was performed for this
  section (conditional probe not triggered). Device left
  clean. Release/tag state, bundle ID, v0.2.2 assets,
  signing material, and `login.txt` remain untouched.

## 86. SysMemory helper layer + trap-slot candidates exhausted — 2026-12-20

### 86.1 Scope

Append-only. **[REPOSITORY]** = decodes of the
`0xfffffff009d73xxx` helper thunks, `IOGPUSysMemory::wire`
(`0xfffffff009d706a4`, 0x610 B full body), and vtable-slot
candidates idx86/87/172 from the AGX/IOGPUDevice-vs-base
diff (§81). **No live probe was run** (conditional
precondition not met). No controlled KRW/KASLR/SPTM/
jailbreak.

### 86.2 Findings

- **[REPOSITORY]** The `0x9d73xxx` addresses dominating
  callee call graphs are PLT-style thunks
  (`adrp x17; ldr x16,[x17]; braa x16,x17`) to GOT-resolved
  IOKit base functions (log, alloc, wire helpers) — not
  inline logic. Real `IOGPUSysMemory::wire` full body
  (388 insns): **0 multiplies/divides, 0 loops**; its
  length value derives from the stored
  descriptor-derived field `[this+56]` and descriptor
  object `[this+144]`, set at SysMemory creation from a
  kernel IOMemoryDescriptor — never from client struct
  fields at call time. This closes the delegated sizing
  layer under §§83-85: sel36's `s1+s2 <= wired_length`
  bound and sel8's descriptor lengths both trace to
  kernel-owned descriptors.
- **[REPOSITORY]** Trap-dispatch slot hunt from the base
  vtable diff: idx86 base = `IOService::start` (dev
  override is start-family, §82); idx87 dev override is
  the `[this+256]` bit0-gated wrapper (§82); idx172
  (`0x9d3937c`, inherited by AGX) takes no index argument
  (calls `[dev+288]` vtable+160 if present, then own
  vtable+752 with `w1=0`, returns 0) — a no-arg lifecycle
  virtual, not trap dispatch. No `Trap` symbols exist in
  the DB, and remaining override slots (14/169/173/182/
  185-198) were already dispositioned in §§81-84 as
  method/start/lifecycle functions. Trap dispatch
  remains unmapped; with A5omics' external shape-only
  trap-0 result **[EXTERNAL]** and no local flaw
  hypothesis, no trap harness/probe is justified.

### 86.3 Assessment

- **[INFERENCE]** The AGX type-1 surface is now audited
  end-to-end at every layer reachable from this app:
  open/dispatch (§§80-81), info+creation handlers
  (§§81-85), delegated SysMemory sizing (this section),
  documented flaws (§§81-82), external corroboration
  (§82). No unchecked length/descriptor computation and
  no trap flaw candidate exists in the evidence. Blocked
  on evidence for AGX; further work here would repeat
  closed audits.

### 86.4 Integrity report for this append

- **Sources checked:** thunk decodes (`0x9d73bb0/73eb0`),
  `wire` full-body census (0 mul, 0 loops), idx86/87/172
  decodes + base-vtable identities, §§80-85.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. No live device write was performed for this
  section (conditional probe not triggered). Device left
  clean. Release/tag state, bundle ID, v0.2.2 assets,
  signing material, and `login.txt` remain untouched.

## 87. SysMemory creation sizing: descriptor-derived + device cap; trap counting inconclusive — 2026-12-20

### 87.1 Scope

Append-only. **[REPOSITORY]** = decodes of
`IOGPUSysMemory::withMemoryDescriptor` (`0xfffffff009d70130`)
and `withClientBuffer` (`0xfffffff009d6f678`), idx188/189
AGX overrides (`0xfffffff00834da48`/`0x834da8c`), and XNU
`IOUserClient.h` virtual-order counting against the §81
vtable anchors. **No live probe was run** (conditional
precondition not met). No controlled
KRW/KASLR/SPTM/jailbreak.

### 87.2 Findings

- **[REPOSITORY]** Creation-time length (`[this+56]`) in
  `withMemoryDescriptor`: descriptor length obtained via
  wrapped call on the kernel `IOMemoryDescriptor`, checked
  `cmp len, devMax; b.ls` where devMax is computed from
  device fields `[dev+272]*[dev+740]` via
  reciprocal-multiply division (`mul`>>2, `umulh` by magic
  `0x2906c25bf...`-pattern constant, mask) — the standard
  compiler division-by-constant idiom over device-fixed
  inputs, overflow-safe. Over-cap descriptors are rejected
  (null return). On success: descriptor stored
  `[this+144]`, length stored `[this+56]`.
  `withClientBuffer` applies the identical cap check to
  its size argument (`cmp x4,cap; b.hi` reject) before
  creating a descriptor. Lengths are therefore
  kernel/descriptor-derived and device-capped at every
  creation path audited (makeUntracked family in §86
  delegates to these same constructors).
- **[REPOSITORY]** Trap-slot counting: XNU header order
  puts IOUserClient's own virtuals as externalMethod,
  registerNotificationPort, init x2, initWithTask x2,
  free, clientClose, clientDied, getService,
  registerNotificationPort#2, getNotificationSemaphore,
  connectClient, clientMemoryForType, exportObjectToClient,
  getExternalMethodForIndex, getExternalAsyncMethodForIndex,
  getTargetAndMethodForIndex, getAsyncTargetAndMethodForIndex,
  getExternalTrapForIndex, getTargetAndTrapForIndex.
  Anchored at idx168=externalMethod (§81), naive counting
  predicts trap getters at idx188/189 — but the AGX bodies
  there do not match (idx189 copies a fixed 152-byte blob
  from `[this+248]+1064` to the caller struct and returns
  0; idx188 is a `[this+304]` flag-gated init). Overloads,
  reserved-unused slots (16 in IOUserClient), and
  IOService-section size uncertainty make the count
  unreliable; trap slots remain unidentified. No flaw
  hypothesis attaches to either body as decoded.

### 87.3 Assessment

- **[INFERENCE]** The delegated SysMemory layer is now
  audited from creation (this section) through wiring
  (§86) to consumption (§§83-85): lengths are
  descriptor-owned and device-capped everywhere. Trap
  dispatch remains the single unmapped AGX path, with
  counting exhausted inconclusively and external probing
  (A5omics) showing shape-only validation. No concrete
  unchecked length exists in the evidence to justify a
  live probe. AGX avenue closed pending new evidence.

### 87.4 Integrity report for this append

- **Sources checked:** `withMemoryDescriptor` +
  `withClientBuffer` decodes (cap checks + `[this+56]`
  stores quoted), idx188/189 body decodes, XNU
  `IOUserClient.h` (virtual order + `IOExternalMethodArguments`
  layout), §§80-86.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. No live device write was performed for this
  section (conditional probe not triggered). Device left
  clean. Release/tag state, bundle ID, v0.2.2 assets,
  signing material, and `login.txt` remain untouched.

## 88. Remaining SysMemory creations capped; AGX trap sweep mapped live; worse_query noted — 2026-12-20

### 88.1 Scope

Append-only. **[REPOSITORY]** = decodes of
`withClientRanges` (`0xfffffff009d6fab4`) and `withOptions`
(`0xfffffff009d6fcbc`). **[DEVICE]** = trap sweep
(`io.trap` harness command added, `IOConnectTrap4`,
indices 0-15, zero args, type-1 client). **[EXTERNAL]** =
forcequitOS/worse_query (user-supplied). No controlled
KRW/KASLR/SPTM/jailbreak; no kernel-memory change.

### 88.2 SysMemory creations completed

- **[REPOSITORY]** `withClientRanges`: descriptor from
  `memoryDescriptorWithClientRanges`, length via
  `getLength` (vtable+176), device-cap check identical to
  §87 (reciprocal divide over `[dev+272]*[dev+740]`),
  over-cap rejected with log; length stored `[this+56]`.
  Ranges count/lengths live inside the kernel descriptor
  built from the client ranges copy — bounded by that
  descriptor's own length checks in its constructor path.
- **[REPOSITORY]** `withOptions`: size arg `x5` checked
  `cmp x5, devCap; b.hi` reject (same reciprocal-divide
  cap), then clamped `min(size, 0xC0000000)` for the
  stored descriptor field `[this+144]`; auxiliary
  allocation sized by a reciprocal division of the
  *capped* size (`(size-1)` umulh>>28 & ~7), so no
  user-controlled overflow reaches the allocator.
  Length stored `[this+56]` = capped size. **No unchecked
  count/length in either path.**

### 88.3 Trap sweep (live, zero args)

- **[DEVICE]** `IOConnectTrap4` on the type-1 AGX client,
  arguments all zero: traps **4, 5, 6, 13 return `kr=0x0`**
  (handlers dispatch and accept zero args); traps
  0,1,2,3,7,9,10,11,12 return `0xe00002c2` (BadArgument —
  shape/handle validation, incl. trap0 fast-path submission
  rejecting empty queue/buffer args as A5omics described
  **[EXTERNAL]**); trap8 returns `0xe00002c1` (distinct
  unsupported-class code); traps 14,15 return
  `0xe00002f0` (distinct, likely out-of-range/stub).
  No panic/timeout; handle closed cleanly. This maps the
  trap surface's existence/shape behavior but identifies
  no unchecked length: accepted traps (4/5/6/13) took
  zero args successfully, i.e. their zero-arg behavior is
  by-design no-op/query, and rejected traps validate
  before touching memory. Trap handler bodies remain
  stripped/unmapped (§§82/87); fuzzing trap args without
  a mapped handler contract is not justified.

### 88.4 worse_query (external, not adopted)

- **[EXTERNAL]** forcequitOS/worse_query: sandbox-escape
  PoC (file-container access via App Group setup) claimed
  for iOS 26.0-26.7.2/27.2, successor to bad_query; authors
  state explicitly it is not jailbreak-relevant. Our
  device is 27.0.1; the claim is unverified here and, even
  if valid, grants file access — not IOKit entitlements
  (`aocp-client`, `gpu-restricted`) or kernel memory. No
  code from it was run or relied upon. Recorded as a
  possible sandbox-context lead only if a future path
  needs container access; it does not unblock kernel R/W.

### 88.5 Assessment

- **[INFERENCE]** With §88, every AGX creation path
  (SysMemory with* family), the full method table, and
  the trap surface's zero-arg behavior are dispositioned:
  validation/caps everywhere, documented flaw patched,
  traps shape-checked. No concrete unchecked
  length/descriptor computation exists in the evidence
  to justify further live probing on AGX.

### 88.6 Integrity report for this append

- **Sources checked:** `withClientRanges`/`withOptions`
  decodes (cap+clamp quoted), live log
  `work/live_test_20261220/svc_agx_trap.txt/.log` (quoted
  per-trap kr codes), `main.m` `io.trap` addition,
  worse_query README (scope limits quoted), §§80-87.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. Trap `kr=0x0` results are dispatch acceptance
  on zero args only; no kernel-memory change demonstrated.
  Device left clean (handles closed, ping OK). Release/tag
  state, bundle ID, v0.2.2 assets, signing material, and
  `login.txt` remain untouched.

## 89. AGX trap table recovered + contracts decoded; worse_query mechanism assessed — 2026-12-20

### 89.1 Scope

Append-only. **[REPOSITORY]** = trap-table dump (data after
the restricted method table) + handler decodes (trap0
`0xfffffff009d38748`, trap4 `0xfffffff009d388d4`, trap5
`0xfffffff009d38990`, trap13 `0xfffffff009d38f18`).
**[DEVICE]** = shape-valid trap probes (trap4/5 count=1).
**[EXTERNAL]** = forcequitOS/worse_query source
(`worse_query.m`, `pathleak.m`) read directly. No
controlled KRW/KASLR/SPTM/jailbreak; no kernel-memory
change demonstrated.

### 89.2 Trap table and contracts (FACT)

- **[REPOSITORY]** Trap dispatch tables sit immediately
  after the restricted method table
  (`0xfffffff008170998`, 24-byte entries): first table =
  full handlers (0x9d38748 submit, 0x9d3885c/868/874 stubs,
  then `t_group_add_resources` 0x9d388d4,
  `t_group_update_resources` 0x9d38a50,
  `t_signal_shared_event`, `t_wait_shared_event`,
  `t_signal_mtl_event`, `t_wait_mtl_event` ...), second
  copy at `0x8170ae8` = restricted variants (0x9d38fc0
  stub x3 etc.) — mirroring method tables A/B. Type-1
  client uses the first (full) table, consistent with
  §88 live results.
- **[REPOSITORY]** Trap0 (submit fast path): args
  (x1=object/queue id, x2=size, x3=user ptr, x4=out);
  requires x3!=0 and size in the ~48..64 range
  (`sub/cmn` range idiom at `0x9d38788`), copies size
  bytes to a 64-byte kernel stack buffer, looks up the
  object by id (null -> error), forwards. Trap4
  (group_add u32): count=x2 capped `<=256`
  (`cmp #256`), count==0 returns success immediately
  (explains §88 zero-arg `kr=0`), count==1 uses x3 as the
  single u32 element, count>=2 copies `count*4` bytes
  from user ptr x3 to a 1040-byte stack buffer
  (256*4+8 fits exactly), then device fn. Trap5 identical
  with u64 elements (2064-byte stack, `count*8`).
  Trap13 (wait event): x1==0 takes the alternate
  `checkBackgroundAppRoleAllowed` path (explains §88
  zero-arg success).
- **[DEVICE]** Shape-valid probes (handle open, no
  panic/timeout): trap4 count=1 with a3=0 and a3=1 ->
  `0xe00002c2`; trap4 count=1 a1=1 -> `0xe00002c2`;
  trap5 count=1 zeros -> `0xe00002c2`; trap4 count=2
  NULL ptr -> error (log line truncated at `kr=0xe`).
  Device-side group/object validation rejects fabricated
  ids before any group mutation. No kernel-memory change.

### 89.3 worse_query mechanism (assessed, not adopted)

- **[EXTERNAL]** Source read directly: `worse_query()`
  creates a container query (class 7 appGroup, part 3 =
  Library/Caches) with a symlink planted at the app-group
  Caches path pointing at an arbitrary target, obtains a
  sandbox extension token from containermanagerd via
  `container_copy_sandbox_token`, and consumes it in its
  own process (`sandbox_extension_consume`) — extending
  **its own** sandbox file access. `pathleak()` brute-
  forces inodes via `fsgetpath` under a prefix.
- **[INFERENCE]** This changes file-access rights of the
  consuming process only. IOKit entitlement gates
  (`aocp-client` for AVE direct IO, GPU client typing)
  check task entitlements issued by AMFI at exec time —
  a consumed sandbox extension does not add entitlements
  and yields no entitled process context. It therefore
  does not unblock direct IO or kernel R/W, and requires
  an App Group container our signed profile need not
  have. Not pursued; no code run.

### 89.4 Assessment

- **[INFERENCE]** AGX trap surface is now dispositioned:
  table located, contracts decoded (count-capped stack
  copies, size-ranged submit, id lookups), live
  shape-valid probes cleanly rejected at device
  validation. Combined with §§80-88 (methods, creation
  tree, SysMemory layer) and the worse_query verdict
  above, no avenue from this app reaches a chosen
  kernel-memory change. Blocked on evidence; further
  AGX work would repeat closed audits.

### 89.5 Integrity report for this append

- **Sources checked:** trap-table dump (0x8170998 region,
  entry->handler mapping quoted), trap0/4/5/13 handler
  decodes, live log `svc_agx_trap2.txt/.log` (quoted
  `0xe00002c2` outcomes), worse_query `worse_query.m` +
  `pathleak.m` full source, §§80-88.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. No external code run. Device left clean
  (handles closed, ping OK). Release/tag state, bundle ID,
  v0.2.2 assets, signing material, and `login.txt` remain untouched.

## 90. group_add_resources_trap + memoryDescriptorWithClientRanges validated — 2026-12-20

### 90.1 Scope

Append-only. **[REPOSITORY]** = decodes of
`IOGPUDevice::group_add_resources_trap` (`0xfffffff009d56e40`,
0x2a8 B) and `IOGPUSysMemory::memoryDescriptorWithClientRanges`
(`0xfffffff009d6f7f0`, 0x2c4 B). **No live probe was run**
(conditional precondition not met). No controlled
KRW/KASLR/SPTM/jailbreak.

### 90.2 Findings

- **[REPOSITORY]** `group_add_resources_trap(dev, groupId,
  elems, count)`: count re-checked `cmp x3,#257; b.hs`
  reject (<=256, matching trap4 handler cap §89); group
  object looked up by ID, null rejected, type byte
  `[obj+16] == 3` required; per-element loop performs the
  same ID lookup + type check for every element before
  use; auxiliary allocation `count*8` (shift only) gated
  by `cmp x21,#0x80000; b.hi` reject. No multiplies, no
  unchecked indexing: element array is the trap handler's
  kernel-stack copy (§89), count is double-capped.
- **[REPOSITORY]** `memoryDescriptorWithClientRanges`:
  0 multiplies; per-range loop (`0x6f868..0x6f940`)
  compares running offset+size against the limit
  (`add x10,x9,x8; cmp x10,x23; b.lo` continue) and index
  against the copied range count (`cmp x26,[sp,#8]`)
  before descriptor construction. Range fields are
  bounds-checked per iteration; no count*size arithmetic
  from client fields exists in the body.

### 90.3 Assessment

- **[INFERENCE]** Both functions validate element/count
  contracts at every layer (trap handler cap -> device
  recheck -> per-element lookup/type -> allocation cap;
  per-range offset bounds). No unchecked path was found,
  so the conditional live trap4-with-buffer probe was
  not triggered: with count<=256 enforced in both
  handler and device fn and the buffer being a bounded
  kernel-stack copy, there is no length to desynchronize.
  AGX trap/group surface dispositioned; no kernel-memory
  change demonstrated.

### 90.4 Integrity report for this append

- **Sources checked:** `group_add_resources_trap` decode
  (count/type/cap checks quoted),
  `memoryDescriptorWithClientRanges` decode (per-range
  bounds loop quoted), §§81-89.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. No live device write was performed for this
  section (conditional probe not triggered). Device left
  clean. Release/tag state, bundle ID, v0.2.2 assets,
  signing material, and `login.txt` remain untouched.

## 91. ANE load-balancer client: dispatchable, DeviceOpen invocable, state-gated beyond — 2026-12-20

### 91.1 Scope

Append-only first probe of a genuinely new surface outside
VT/AVE and AGX type-1 (§80 enumeration follow-up).
**[DEVICE]** = io.open sweep + selector probes on
`H1xANELoadBalancer`. **[REPOSITORY]** = vtable diff +
dispatch decode (`H11ANEInUserClient::externalMethod`
`0xfffffff008bb7514`), 16-entry 2022 table dump at
`0xfffffff007f00c08`, handler prologues (DeviceOpen
`0x8bb860c`, GetStatus `0x8bb8ec0`, device `open`
`0x8bb073c`, `getStatus` `0x8bb2c44`). No controlled
KRW/KASLR/SPTM/jailbreak; no kernel-memory change.

### 91.2 Reachability and dispatch (FACT)

- **[DEVICE]** `H11ANEIn` all types -> `0xe00002c7`;
  `ANEClientHints` type0 -> `0xe00002c7`;
  `H1xANELoadBalancer` **type 1 opens** (`uc` issued).
- **[REPOSITORY]** Client vtable (`H1xANELoadBalancerClient`
  `0xfffffff007effeb8`) vs base: idx168 inherits the
  `IOUserClient2022::externalMethod` panic stub; real
  dispatch is idx186 `H11ANEInUserClient::externalMethod`
  (opaque args), gated by mode byte `[this+216] == 2`
  (else `0xe00002e2`), then `dispatchExternalMethod` with
  a 16-entry 2022 table (40-byte entries), target
  `[this+408]`, no per-entry entitlements, `allowAsync=0`
  everywhere. Table: 0 DeviceOpen (136/136), 1 DeviceClose,
  2 DoProgramCreate (32 in), 3 PopulateProgramOutput,
  4 ProgramPrepare (56/56), 5 ProgramUnprepare, 6 ProgramDestroy,
  7 GetStatus (128 out), 8 GetProgramOutput, 9 DoProgramCreateInstance,
  10 ProgramChainingPrepare (16 in/24 out), 11-15 null stubs.

### 91.3 Live invocation results (FACT)

- **[DEVICE]** Sel7 GetStatus (128B out, scalar cap 0):
  `0xe00002c2` both before and after DeviceOpen.
  Sel0 DeviceOpen (136B zero struct in/out, cap 0):
  **`kr=0x0`**, output zeroed 136B. Sel1 DeviceClose:
  `kr=0x0`. Sel2 ProgramCreate (32B zeros) and sel6
  ProgramDestroy (16B zeros) after open: `0xe00002c2`.
  No panic/timeout; handles closed cleanly.
- **[REPOSITORY]** DeviceOpen handler copies the 136-byte
  input struct to the output buffer and tail-calls
  `ANEClientDevice::open(info)` (checks struct sizes
  `>=136` both ways). GetStatus wrapper tail-calls
  `ANEClientDevice::getStatus(structOut)`. Both device
  methods are logging-wrapped state machines; the
  zero-struct open succeeds without binding a program/
  surface, and dependent selectors reject (BadArgument)
  in that state. Full ANE program protocol (compiled
  program bytecode, surfaces, chaining) was not
  replicated — that is the remaining work any ANE
  primitive would require, with no flaw hypothesis
  identified in the audited entry paths.

### 91.4 Assessment

- **[INFERENCE]** ANE load-balancer is a third reachable
  kernel surface from this app (after AVE entitlement-
  blocked direct IO and AGX type-1), with dispatch fully
  mapped and two handlers invocable. Downstream selectors
  are state-gated behind valid program creation; no
  unchecked length/descriptor computation was identified
  in the entry paths audited. No kernel-memory change
  demonstrated. ANE dispositioned to its state gate
  pending a concrete flaw hypothesis in the device-side
  program/surface machinery (not audited here).

### 91.5 Integrity report for this append

- **Sources checked:** live logs `ane_open_sweep.log`,
  `ane_probe1.txt/.log`, `ane_probe2.txt/.log` (quoted
  `kr=0x0`/`0xe00002c2` outcomes), vtable diff (idx168/
  172/173/174/178/186 overrides), 2022 table dump
  (16 entries), externalMethod + DeviceOpen/GetStatus
  prologue decodes, §§80-90.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. ANE DeviceOpen success is handler invocation
  only; no chosen kernel-memory change demonstrated.
  Device left clean (handles closed, ping OK). Release/tag
  state, bundle ID, v0.2.2 assets, signing material, and
  `login.txt` remain untouched.

## 92. hotd0g sandbox escape verified live on 27.0.1 (file access only); ANE open state decoded — 2026-12-20

### 92.1 Scope

Append-only. **[DEVICE]** = hotd0g PoC shim (GPL-3.0,
lostfnm) integrated into the lab harness
(`exploit/0x1break/Hotd0gShim.{h,m}` verbatim + `hd.*` lab
commands, FileProvider linked) and exercised against
`siriactionsd` (`com.apple.siri.VoiceShortcuts.xpc`).
**[REPOSITORY]** = `ANEClientDevice::open` decode
(`0xfffffff008bb073c`, 0x414 B). **[EXTERNAL]** = hotd0g
README/PoC claims. worse_query assessed §89, not run.
No controlled KRW/KASLR/SPTM/jailbreak. Sandbox escape
below is file-access only — no kernel-memory change, no
entitlements gained, no kernel R/W claimed.

### 92.2 Live results (verified on device)

- **[DEVICE]** `hd.connect`: frameworks dlopen ok, real
  `VCVoiceShortcutManagerXPCInterface` protocol used,
  control `getVoiceShortcuts` replied (count=0).
  siriactionsd XPC is reachable from this app.
- **[DEVICE]** `hd.grant` with a genuine bookmark for
  `/private/var/mobile/Library/Preferences`: daemon
  returns wrapper=nil, `NSPOSIXErrorDomain 1` (EPERM) —
  real-bookmark path denied for outside-sandbox paths.
- **[DEVICE]** `hd.fidgrant` (LocalStorage `fid=<inode>`)
  on Preferences dir and on `.GlobalPreferences.plist`
  (inode 3186835): both `stage=refused`, EPERM, no token.
  (Shim's internal fsgetpath inode sweep in the same run
  resolved 78,470 paths; its carrier grant to
  `/private/var/mobile/Library/Mobile Documents` returned
  a read token (216 B, consume -> handle 1) with status
  changing readable/listable 0->1, 26 entries — new iCloud
  container access, in-process.)
- **[DEVICE]** `hd.photosgrant` on
  `/private/var/mobile/Containers/Data/Application`:
  **ok=1, newOpenAccess=1** — forged FPID
  (`com.apple.mobileslideshow.PhotosFileProvider` +
  `../../../../Data/Application` traversal item, carrier
  HMAC blob reused) resolved by siriactionsd, scope token
  consumed in-process; before-open EPERM -> after-open ok.
  This is a demonstrated cross-container sandbox escape
  (read/write-class access to other apps' container tree
  root) on iOS 27.0.1 from this signed app.
- **[DEVICE]** Caveats: `hd.read` of `.GlobalPreferences.plist`
  returned data (`ok=1`, bplist) but that file may be
  ordinarily readable — not counted as granted access.
  `hd.list` on Mobile Documents returned ok=0/errno=2 in
  a later script despite status-listable=1 in test3 —
  shim APIs disagree; only the grant/consume receipts
  above are claimed.

### 92.3 ANE open-state decode (companion finding)

- **[REPOSITORY]** `ANEClientDevice::open(info)`:
  writes device-derived fields back into info (+112 from
  `[dev+32]+16]+148`, +120 byte), queries program info
  via `(devObj, info+84)`, early-returns success when
  device state `[dev+60]==2`, else copies `info+8` (16B)
  to `[dev+200]` and calls
  `ANE_AddClientForProgram(core=[dev+32], info, task=[dev+48])`;
  null result falls back to an internal helper filling
  `[dev+216]/[dev+232]` then rechecks state. Zero-info
  open (§91) therefore binds no program — matching the
  downstream BadArgument rejections. Field-valid open
  requires a legitimate ANEDeviceInfo (program resource
  at +84 etc.), not replicated here.

### 92.4 Assessment

- **[INFERENCE]** hotd0g gives a real, reproducible
  sandbox escape on this device/build (Photos traversal
  route verified; LocalStorage fid route refused for
  Library paths tested). It yields file read/write under
  mobile-owned container trees in our own process. It
  does **not** yield kernel R/W, entitlements, or an
  entitled process context (§89 analysis applies equally
  to daemon-minted extensions consumed locally). Kernel
  objective remains blocked; the escape is a new capability
  recorded for completeness and possible future chaining
  (e.g., daemon-writable mobile paths), with no chain
  demonstrated.

### 92.5 Integrity report for this append

- **Sources checked:** hotd0g README + PoC shim source
  (integrated verbatim, GPL notice retained), live logs
  `hotd0g_test1..5.txt/.log` (quoted ok/newOpenAccess/
  EPERM outcomes), ANE open decode, §§89-91.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. Sandbox escape demonstrated is file-access
  only; no kernel-memory change. Device left clean
  (handles closed, ping OK; consumed extensions are
  in-process only). Release/tag state, bundle ID,
  v0.2.2 assets, signing material, and `login.txt` remain untouched.

## 93. ANE field-valid open probe: URL pointer dereferenced, cache-miss clean — 2026-12-20

### 93.1 Scope

Append-only. **[REPOSITORY]** = `ANE_AddClientForProgram`
decode (`0xfffffff008b175fc`). **[DEVICE]** = harness
`ane.urlopen` (valid in-process C-string pointer stored
at ANEDeviceInfo+0; sequence DeviceOpen -> GetStatus ->
ProgramCreate per call). No controlled
KRW/KASLR/SPTM/jailbreak; no kernel-memory change.

### 93.2 Findings

- **[REPOSITORY]** `ANE_AddClientForProgram(core, info, task)`:
  reads `info+0` as a `const char*` URL/id string
  (`cbz` -> error exit), passes it to
  `getProgramResourceFromCacheUrlId(cache, urlId, ...)`
  (`0x8b133b4` wrapper -> cache lookup + shared_ptr
  program resource). Count/element validation upstream
  (§92.3) plus this cache lookup gate the opened state
  (`[dev+60]==2`).
- **[DEVICE]** Contrast (each on a fresh type-1 client):
  NULL info+0 (zero struct, §91): DeviceOpen `kr=0x0`
  via fallback, downstream selectors BadArgument.
  Valid user pointer (strings `"x"` and
  `"/System/Library/PrivateFrameworks/ANEDriver.framework"`,
  kept alive in-process): DeviceOpen `kr=0xe00002f0`
  (distinct lookup-miss error, no panic/timeout),
  GetStatus/ProgramCreate still `0xe00002c2`. The kernel
  safely copies in the user string (no fault) and rejects
  on cache miss. Reaching opened state requires a real
  entry in the ANE program cache (e.g. a CoreML-compiled
  program URL id) — not producible by fabricated strings.

### 93.3 Assessment

- **[INFERENCE]** ANE contract fully mapped to the cache
  gate: field-valid open needs a cached compiled program,
  which our unsigned app does not populate without a
  CoreML compilation pipeline (out of bounded scope, and
  no unchecked length was identified in the lookup path:
  the string is copied in and hashed/compared by the
  cache, sizes are the fixed 136-byte struct checks).
  No kernel-memory change demonstrated; ANE dispositioned
  to the program-cache gate.

### 93.4 Integrity report for this append

- **Sources checked:** `ANE_AddClientForProgram` +
  `getProgramResourceFromCacheUrlId` wrapper decodes,
  live log `ane_urlopen1.txt/.log` (quoted
  `0xe00002f0`/`0xe00002c2` outcomes vs §91 NULL contrast),
  `main.m` `ane.urlopen` addition, §§91-92.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. No chosen kernel-memory change demonstrated.
  Device left clean (handles closed, ping OK). Release/tag
  state, bundle ID, v0.2.2 assets, signing material, and
  `login.txt` remain untouched.

## 94. ANE program-cache key is pointer-valued; hotd0g cross-container listing verified — 2026-12-20

### 94.1 Scope

Append-only. **[REPOSITORY]** = `getProgramResourceFromCacheUrlId`
inner decode (`0xfffffff008b13484`). **[DEVICE]** = hotd0g
`hd.list` after Photos grant (test6, same process sequence
as §92 test4). No controlled KRW/KASLR/SPTM/jailbreak;
no kernel-memory change.

### 94.2 Findings

- **[REPOSITORY]** Cache lookup walks a linked list at
  `[cache+1912]`; per node it locks the sub-list at
  `[entry+24]+424` and compares node field `[node+192]`
  against the caller-supplied urlId **by 64-bit value**
  (`cmp x8,x25; b.eq` found, at `0x8b1355c`; flag-arg path
  first compares `[cacheEntry+7968]`). Despite the `PKc`
  mangled signature, the key acts as an opaque
  pointer-sized token, not a strcmp'd string: a fabricated
  userspace string pointer (§93) cannot match a node
  unless its stored token equals that exact value (e.g.
  the pointer of an interned/registered URL string from
  the process that populated the cache). Populating a
  matching entry requires a genuinely compiled ANE
  program registered under that token (CoreML pipeline),
  out of bounded scope; no unchecked copy/length exists
  in the lookup (string copy-in bounded by the caller's
  136-byte struct checks, §93).
- **[DEVICE]** After `hd.photosgrant` on
  `/private/var/mobile/Containers/Data/Application`
  (ok=1, §92), `hd.list` on the same path returns
  `complete=1, ok=1` with entries enumerating other apps'
  container UUID directories (283 path occurrences in the
  log) — cross-container read access in-process confirmed
  beyond the open-test. Still file access only: no
  entitlement, daemon execution, or kernel-memory effect
  demonstrated; write influence on daemon-loaded paths
  was not tested (shim exposes no write primitive and
  the grant scope is the Containers tree).

### 94.3 Assessment

- **[INFERENCE]** Both named next-step options are now
  dispositioned: ANE cache gate is a pointer-token match
  requiring a legitimately compiled program (not
  fabricable strings), and hotd0g influence tops out at
  cross-container file listing/reading in our own process
  with the surfaces tested. No chosen kernel-memory
  change; kernel objective remains blocked on evidence.

### 94.4 Integrity report for this append

- **Sources checked:** cache-lookup decode (list walk +
  value-compare quoted), live log `hotd0g_test6.txt/.log`
  (quoted list complete/ok), §§91-93.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. No chosen kernel-memory change demonstrated.
  Device left clean (handles closed, ping OK). Release/tag
  state, bundle ID, v0.2.2 assets, signing material, and
  `login.txt` remain untouched.

## 95. hotd0g cross-container WRITE verified; daemon-influence + CoreML-cache routes assessed — 2026-12-20

### 95.1 Scope

Append-only. **[DEVICE]** = `hd.write` lab command (plain
fopen after grant consumption) test7 sequence with
pre-grant control. **[REPOSITORY]** = §94 cache-token
analysis applied to CoreML route. No controlled
KRW/KASLR/SPTM/jailbreak; no kernel-memory change.

### 95.2 Write verification (FACT)

- **[DEVICE]** Fresh process, target
  `.../Containers/Data/Application/0C5382EC-.../Library/Caches/hdmarker95.txt`:
  pre-grant `hd.write` -> `ok=0, errno=1` (EPERM, so the
  container is not ours); after `hd.photosgrant` on
  `Containers/Data/Application`: `hd.write` -> `ok=1,
  written=8`; `hd.read` returns exactly `MARKER95`
  (`4d41524b45523935`). Cross-container **write+read**
  access in-process is proven (before/after: EPERM ->
  persisted marker bytes), still file-access only.

### 95.3 Daemon-loaded path influence (assessed, not pursued)

- **[INFERENCE]** Files a daemon parses from the granted
  scope (other apps'/extensions' containers under
  `Data/Application`, `Data/PluginKitPlugin`) belong to
  sandboxed mobile-user processes; influencing them
  stays at mobile-user privilege with their own sandbox
  profiles intact (code-signing still gates dylib/plugin
  loading). siriactionsd's own parsed state (Shortcuts
  WFDatabase) lives under `/private/var/mobile/Library`,
  outside the Photos grant scope, and the LocalStorage
  fid route to Library was refused live (§92.2). Writing
  junk into a daemon container would be corruption/DoS
  of that feature, not a privilege transition evidenced
  here; no such write was performed beyond the inert
  Caches marker above.

### 95.4 CoreML ANE-cache route (assessed, not pursued)

- **[INFERENCE]** §94's pointer-value token compare means
  a cache hit requires the exact token the registering
  process used. In-process CoreML compilation could in
  principle register an entry, but the token would be
  CoreML's internal string buffer pointer — not a value
  our harness controls or can observe — and constructing
  a valid compiled ANE program (MIL/protobuf) from this
  ObjC-only harness without a CoreML compiler toolchain
  is out of bounded scope. No unchecked path was
  identified in the lookup itself (§94).

### 95.5 Integrity report for this append

- **Sources checked:** live log `hotd0g_test7.txt/.log`
  (quoted EPERM->ok=1/written=8/read-back), `main.m`
  `hd.write` addition, §§89-94.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. No chosen kernel-memory change demonstrated.
  Marker file is inert text in a Caches directory; device
  left clean (ping OK). Release/tag state, bundle ID,
  v0.2.2 assets, signing material, and `login.txt` remain untouched.

## 96. Bonjour reconnection and read-only app state — 2026-12-26

### 96.1 Scope

**[DEVICE]** Read-only control-server `status` and `info` requests after the
saved device address stopped responding. No AVE, IOSurface race, or other lab
command was run. No kernel-memory operation was attempted.

### 96.2 Connection result

- **[DEVICE]** `192.168.1.37:23230` timed out; the host's ARP entry for that
  address was incomplete and TCP reported no route to host.
- **[DEVICE]** Bonjour service `_0x1break._tcp` resolved as `iPhone.local`.
  The control server is reachable at `192.168.1.25:23230` (Bonjour also
  advertised a link-local address).
- **[DEVICE]** `info` reports app version `0.3.3`, port `23230`, and the active
  addresses above. `status` reports `busy=0 running=-`.
- **[REPOSITORY / DEVICE]** `tools/0x1break-ctl.py` now uses native macOS
  `dns-sd` discovery when `avahi-browse` is unavailable. A no-`--host` status
  request succeeded against this live app and returned the idle state above.
- **[REPOSITORY]** Four focused tests pass: silent-service timeout and process
  cleanup, DNS-SD launch failure handling, the `avahi-browse` result parser,
  and rejection of an oversized uploaded script line before `SCRIPT CLEAR`.
  Actual Linux Bonjour discovery was not available on this macOS host; only the
  Linux parser path was exercised here.
- **[REPOSITORY]** The control-client audit found that `cmd_script` sent
  `SCRIPT CLEAR` before checking each line's 900-byte limit. It now validates
  the complete script before making any remote mutation. The server still
  exposes its unauthenticated lab control port on all interfaces as documented
  in README; no server authentication change was made in this pass.
- **[REPOSITORY]** Static review also found that the app's control listener
  binds `0.0.0.0`, was unauthenticated, started one detached thread for every
  accepted connection, silently discarded input after the 1023-byte receive
  buffer filled, and used a 600-second receive timeout.
- **[REPOSITORY]** Source hardening now caps active clients at 8, applies
  30-second send/receive timeouts, and rejects overlong lines by closing the
  connection. The line reader is covered by a standalone C socketpair test
  compiled with `clang -Wall -Wextra -Werror`. These app-source changes have
  not been built or tested on the phone because Theos is unavailable on this
  host.
- **[REPOSITORY]** `Info.plist` now declares v0.3.4/build 10 for the pending
  source update. The connected app remains v0.3.3. The server still has no
  authentication and binds all interfaces; the installed app must stay on a
  trusted lab LAN.

### 96.3 Integrity report

- **Sources checked:** read-only app `info`/`status` responses, Bonjour
  resolution, local `Info.plist`, four control-client tests, the C line-reader
  test, control-server script handling/listener source, and the saved §48
  device address.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or jailbreak.
  Connection recovery only; no lab run or kernel-memory change.

## 97. Hackintosh v0.3.4 build, plumesign login 503s, and v0.3.3 device receipts — 2026-12-26

### 97.1 Scope

**[REPOSITORY]** = host build/toolchain work on the Hackintosh
(`MacBookPro16,1`, x86_64, macOS 26.7.5, CLT only — no Xcode/Theos/no sudo).
**[DEVICE]** = control-server runs against the installed v0.3.3 app at
`192.168.1.25:23230` (user authorized all on-device runs, including
destructive ones). **No controlled KRW, KASLR leak, SPTM bypass, or jailbreak
is claimed.**

### 97.2 v0.3.4 build completed on this host

- **[REPOSITORY]** Theos cloned to `~/theos` (recursive, depth 1);
  `iPhoneOS16.5.sdk` placed in `~/theos/sdks/` (the 15.6 SDK ships no IOKit
  headers). Reconstructed the owner-policy-gitignored local Makefile
  (`exploit/0x1break/Makefile`, untracked): `iphone:clang:16.5:15.0`, files
  `main.m`+`Hotd0gShim.m`, frameworks UIKit/Foundation/CoreFoundation/IOKit/
  IOSurface/VideoToolbox/CoreMedia/CoreVideo/FileProvider, `-fobjc-arc` with
  `-Wno-error=unused-but-set-variable -Wno-error=unused-variable
  -Wno-error=arc-performSelector-leaks`.
- **[REPOSITORY]** Two SDK-compat fixes in `exploit/0x1break/main.m` (tracked):
  (a) after the IOKit import, `#define kIOMasterPortDefault kIOMainPortDefault`
  (16.5 SDK marks the former unavailable on iOS; synonym is available);
  (b) `IOConnectTrap4` is exported in the 16.5 tbd only for macOS targets, so
  it is now resolved at runtime via `dlsym(RTLD_DEFAULT, "IOConnectTrap4")`
  through a static wrapper (returns `0xe00002c2` if unresolved). Both symbols
  exist on-device (trap sweep §88). Adhoc signing uses `ldid`
  (ProcursusTeam v2.1.5-procursus8 `ldid_macosx_x86_64` in `~/bin`).
- **[REPOSITORY]** Build succeeded: `.theos/obj/debug/0x1Break.app`, universal
  arm64+arm64e executable (783K), `Info.plist` v0.3.4/build 10. Packaged
  `build/0x1Break-0.3.4.ipa`: 301K (debug, unstripped), SHA-256
  `f70f2c23c22458f4da8c47a4531ba6998a208b442ace0a87de7e579b023adb22`.
  Host tests re-verified: 4 python unittest cases pass; C line-reader test
  compiles/passes with `clang -Wall -Wextra -Werror`.

### 97.3 Signing/login state (temp account)

- **[DEVICE]** No signing material existed on this host (no keychain
  identities, no profiles, no sideloader state). The owner supplied a temp
  Apple ID (`login.txt`, gitignored, mode 600).
- **[REPOSITORY]** Fast path taken: `plumesign-macos-universal` (Impactor
  v2.7.3, downloaded to gitignored `work/tools/impactor/`; `account login`,
  `sign --apple-id`, `device --install` subcommands verified via `--help`).
  Splice CLI publishes only an arm64 macOS binary (cannot run on this Intel
  host); a source-build fallback (LDC 1.41.0 + dub + libimobiledevice/
  libplist user-space builds under `work/tools/prefix`) was started but is
  not the primary path.
- **[DEVICE]** `account login` (4 attempts): remote anisette provisioning
  succeeds (`mac-ani.jkcoxson.com`, GrandSlam MidService provisioning OK),
  then `POST https://gsa.apple.com/grandslam/GsService2` returns
  **HTTP 503** every time — same Apple-side class as §37. No account stored.
  **[INFERENCE]** Most likely the new temp account is not yet trusted by
  GrandSlam (needs an interactive icloud.com/developer.apple.com sign-in and
  completion of any verification prompts first); a background retry loop
  (`work/tools/plume-login-loop.sh`, attempts every 120s, logging to
  `work/tools/plume-login.log` with credentials redacted) was left running
  so login completes autonomously once the account is verified. If login
  reaches a 2FA prompt, stdin EOF fails that attempt and the loop retries.
- **[DEVICE]** Installed v0.3.3 profile expiry per §37 was
  `2026-12-26T19:29:03Z`; reinstall of v0.3.4 is therefore time-sensitive
  once login succeeds. v0.3.4 is **built but not yet signed/installed**.

### 97.4 Device receipts on installed v0.3.3 (this session)

- **[DEVICE]** `run sanity`: pass — `IOServiceOpen kr=0x0`, selector17 async
  `0x0`, selector18 `0xe00002c2`, `IOSurfaceCreate` OK (log offset 571).
- **[DEVICE]** `run live`: pass — `live result: 1 marked wake(s), expect 1`,
  selector18 unlink `0x0` (log offset 1654).
- **[DEVICE]** `run v33 32`: **no-hit** (consistent with §§25–27 history):
  32/32 done, 73,065 calls, `prime=1 aftSetOk=1 stuck=0`, diag #31
  unavailable, walker `tagged=0` (log offset 17209). Device idle afterwards
  (`busy=0 running=-`).

### 97.5 Integrity report

- **Sources checked:** build logs, `plumesign --help` outputs, login loop
  log, control-server sanity/live/v33 receipts quoted above, git status
  (only pre-existing modifications plus the two noted `main.m` compat fixes;
  Makefile/IPA/tools remain gitignored).
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or jailbreak.
  v0.3.4 hardening source now compiles on macOS (previously unbuilt); the
  temp-account login is blocked on Apple-side 503 pending account
  verification, with an autonomous retry loop running.

## 98. v33-512 kernel panic receipt (IOSurfaceRootUserClient lock op on zeroed +0xd8), probe sweep, CVE-2026-86950 note — 2026-12-26

### 98.1 Scope

**[DEVICE]** = control-server runs on installed v0.3.3 (user-authorized,
including somewhat-destructive tests; deliberate panic triggers avoided per
user instruction after this section's accidental receipt) + panic report
pulled via `pymobiledevice3` (uv-managed venv in gitignored `work/tools/`,
native macOS usbmuxd, device `00008130-00181469263A001C`).
**[REPOSITORY]** = kernelcache decodes (`tools/kern.py` + capstone).
**[EXTERNAL]** = CVE-2026-86950 public writeups. No controlled KRW claimed.

### 98.2 The panic (FACT, decoded)

- **[DEVICE]** `run v33 512` (started ~01:42 local) produced kernel panic
  `panic-full-2026-12-26-014336.0002.ips` (pulled to gitignored
  `work/device_crash_20261226/`). This was the connection-refused observed
  mid-run; the phone rebooted and the app relaunched with a fresh log. It
  was **not** a deliberate trigger. Earlier/later `v33 32` and `v33 128`
  batches completed no-hit with no panic.
- **[DEVICE]** Panic: `Kernel data abort`, `far=0x8`, `x0=0x0`,
  `x19=0xffffffe996b01060`; KernelCache slide `0x2cd30000`.
  Static: pc `0xfffffff00a7e5ff4` = `lck_mtx_destroy+0xfc` (symbol range
  covering internal lck routines), lr `0xfffffff00a02f260` =
  `IOSurfaceRootUserClient::add_client_buffer+0x290` region.
- **[REPOSITORY]** Faulting instruction at pc: `casa x8, x9, [x10]` with
  `x10 = x0+8`, `x0 = 0` — a compare-and-swap on address `0x8` inside the
  lck_mtx unlock/destroy-family routine. Caller helper at
  `0xfffffff00a02f21c` (inside `add_client_buffer`, saved to
  `work/iosurface_addclient_2701.asm`): `ldr x0,[x0,#0xd8]; bl thunk`
  (+0x240 GOT slot -> `0xfffffff00a7e5fe0`, the faulting routine),
  then `getSurfaceClient`, then a second lck call on `[x22,#0xd8]`
  (GOT +0x250 -> `0xfffffff00a7e6b18`), and on `getSurfaceClient != 0`
  a call via GOT +0x358 -> `IOUserClient::_sendAsyncResult64+0x25c`
  (the Arc2 walker notification sender, §49.2).
- **[INFERENCE]** During v33 spray/bind/teardown churn, a user client's
  qword at `+0xd8` (the lock-pointer field, one of the Arc2-flagged
  offsets) was `0` when `add_client_buffer`'s helper ran its lck
  operation — consistent with the freed/reclaimed-owner lifecycle the
  race targets. This is the first IOSurfaceRootUserClient panic receipt
  from v33 orchestration. **Not yet a primitive:** `casa` semantics would
  be a conditional write of the per-CPU value (`[tpidr_el1+0x4e8]`) to
  `[ptr+8]` gated on `[ptr+8]==0` *if* `+0xd8` held a controlled pointer;
  no controlled value at `+0xd8` has been demonstrated, and deliberate
  re-panicking is deferred per user instruction. Next static steps:
  decode the full helper + `add_client_buffer` callers (which selector,
  when `+0xd8` is set/cleared), and the two lck thunks' exact identities.

### 98.3 Type-0 probe sweep (20 services, script `probe_sweep.txt`)

- **[DEVICE]** Opens at type 0 (`open_kr=0x0`, closed cleanly):
  `IOSurfaceRoot`, `IOMobileFramebuffer`, `AppleJPEGDriver`,
  `AppleM2ScalerCSCDriver` (matches §29 kexproof surface map).
  Rejections: `0xe00002c7` (NotPrivileged) for `AGXAcceleratorG16P`,
  `H1xANELoadBalancer`, `H11ANEIn`, `ANEClientHints`, `AppleSEPARTService`,
  `AppleSEPXARTService`, `AppleH16IO`, `IODTNVRAM`, `IOResources`;
  `0xe00002e2` for `AppleS8000AESAccelerator`; `0xe00002c2` for
  `com_apple_driver_FairPlayIOKit`, `AppleDiskImagesController`,
  `AppleSEPManager`, `ASIOKit`, `AppleT8110DART`. `IOAccelerator` not found
  by name. No new type-0 surface beyond §80/§29.

### 98.4 MCTF/LRME live probe (negative)

- **[DEVICE]** Script `mctf_probe.txt` (keys `MCTFEdgeCount` etc. guessed
  from setter names): `vt.set vt0 MCTFEdgeCount 2` aborted the script
  (VT error → `LAB_ARG_FAIL`); session cleaned up. The guessed strings are
  not registered VT property keys under those names; exact keys must be
  taken from the VideoToolbox binary strings before retrying. Static
  setter bounds remain as §36.6 (bit31 rejected).

### 98.5 CVE-2026-86950 (external, user-flagged video)

- **[EXTERNAL]** "iOS 26 Hacked by a Font?!": CoreGraphics anti-aliased
  glyph rasterizer integer overflow → OOB write via malicious TrueType
  composite glyphs in PDFs (Calif "Great Glyph Grift"); patched in iOS
  26.7.1/18.7.11. **[INFERENCE]** iOS 27.0.1 (later branch) almost
  certainly contains the fix; no local verification done yet (needs
  dyld-cache CoreGraphics diff or a render harness command — neither
  available without the v0.3.4 install). Recorded as unverified lead only;
  VT harness cannot render fonts/PDFs.

### 98.6 Integrity report

- **Sources checked:** panic report header/registers, symbol JSON lookups,
  capstone decodes (`add_client_buffer` helper + thunks + fault insn),
  `probe_sweep.txt`/`mctf_probe.txt` receipts, git status.
- **Not upgraded:** no controlled KRW, KASLR leak, SPTM bypass, or
  jailbreak. The §98.2 panic is a crash receipt from race churn (null
  lock-pointer deref), not a controlled write. Temp-account GrandSlam
  login still 503 at last loop attempt; v0.3.4 remains uninstalled.

## 99. Second identical v33 panic; race batches halted; CVE-2026-86950 correction — 2026-12-26

### 99.1 Second panic at the identical site

- **[DEVICE]** A second panic `panic-full-2026-12-26-015341.0002.ips`
  (pulled to gitignored `work/device_crash_20261226/`) occurred during the
  overnight `v33 128` batch sequence (batch 2 of 3; batches 1 and 3
  completed no-hit). Signature matches §98.2 exactly at static offsets:
  pc `...5ff4` in the lck routine, lr `...f260` in the
  `add_client_buffer` helper, `x0=0`, `x10=0x8`, `x22` = heap UC pointer.
  Two independent slides, same instruction — the `+0xd8` lock-pointer
  deref is reproducible under v33 churn at roughly 1 panic per
  few-hundred attempts in this session (512-batch: 1; 128-batches: 1 in
  batch 2, none in batches 1/3/earlier 32s).
- **[DEVICE]** Per explicit user instruction after this receipt, **all
  v33/race batches are halted** (panic risk too high for unattended
  overnight runs; the phone was relaunched by the user). Arc2 continues
  static-only until a safer harness/discriminator exists.

### 99.2 CVE-2026-86950 status correction (supersedes §98.5 inference)

- **[EXTERNAL]** User report: Apple lists iOS 27.0.1 as having no
  published CVE entries, and reports describe CVE-2026-86950's exploited
  CoreGraphics issue as affecting versions *before* iOS 27 (fix documented
  for 26.7.1/18.7.11). Whether the 27.0.1 source tree silently contains
  the bounds-check fix is **unverified** either way; §98.5's "almost
  certainly patched" inference is downgraded to open. Resolution requires
  a 27.0.1 dyld-cache CoreGraphics rasterizer diff against a fixed build
  or a live render trigger (needs a font/PDF lab command — blocked on
  v0.3.4 install).

### 99.3 Integrity report

- **Sources checked:** second panic header/registers (suffix-identical
  pc/lr, slide-independent), batch outputs, user CVE report.
- **Not upgraded:** still no controlled KRW/KASLR/SPTM/jailbreak. The
  reproducible panic is a null lock-pointer CAS fault, not a controlled
  write; GrandSlam login still 503 (loop at 10-min backoff); v0.3.4
  uninstalled. No further race batches will be run unattended.

### 99.4 Static lifecycle map for `+0xd8/+0x108/+0x110/+0x118` (post-panic)

- **[REPOSITORY]** Symbol-scoped scan of all 41 `IOSurfaceRootUserClient`
  methods (90 references saved to gitignored
  `work/iosurface_uc_refs.txt`): `UC::init` stores the lock pointer at
  `+0xd8` (`0xfffffff00a02a024`) and zeroes `+0xd8` on its failure path
  (`0xa02a3a4`); `IOSurfaceRoot::client_stopped` zeroes the
  `+0x108/+0x110/+0x118` lock-word group (multiple sites) and `+0x118`;
  `create_surface` and the `add_client_buffer` helper load `[UC+0xd8]`
  for their lck operations. **[INFERENCE]** The panic is the dying-UC
  race in a second selector: `add_client_buffer` dispatched on a UC
  whose teardown already zeroed `+0xd8`. A controlled-write variant
  would require `+0xd8` to hold an attacker-chosen pointer at that
  moment (reclaim with a crafted qword at `+0xd8`); the observed value
  was `0`. Static-only follow-ups (no device risk): decode `init`'s
  `+0xd8` allocation, `client_stopped` ordering vs `remove_by_owner`,
  and the `add_client_buffer` selector's dispatch gating.

## 100. UC::init `+0xd8` lifecycle decoded; CVE-2026-86950 recreation started — 2026-12-26

### 100.1 UC::init lock-pointer lifecycle

- **[REPOSITORY]** `IOSurfaceRootUserClient::init` (saved to
  `work/iosurface_uc_init_2701.asm`): lock A allocated via thunk
  `0xfffffff00a0390ec`, stored `[UC+0xd8]` at `0xa02a024`, null-checked
  (alloc failure -> cleanup `0xa02a108`); lock B via thunk `0xa03919c`
  stored `[UC+0xe0]`, similarly checked. Cleanup/failure path
  (`0xa02a398`): if `[UC+0xd8]` nonzero, call free thunk `0xa0390fc`,
  then store zero to `+0xd8`; same pattern for `+0xe0` (`0xa0391ac`).
  Thunk GOT targets land in coarse symbol ranges (internal lck
  alloc/free routines); exact names unresolved and not needed here.
- **[REPOSITORY]** Contrast with the panic helper (`0xa02f21c`): it loads
  `[UC+0xd8]` and calls the lck routine **without** a null check, while
  init's own cleanup null-checks before freeing. **[INFERENCE]** The
  reachable window is dispatch of `add_client_buffer` on a UC that is
  mid-init (before the `+0xd8` store) or post-failure-zeroing — i.e.
  the object is reachable before init completes. A controlled-pointer
  variant requires reclaiming the UC slot with a chosen qword at
  `+0xd8` at exactly that window; not demonstrated.

### 100.2 CVE-2026-86950 Calif PoC recreated locally

- **[EXTERNAL]** Calif writeup + PoC cloned (sparse, gitignored
  `work/cve-2026-86950/`): `gen_font.py`/`gen_pdf.py`/`render.c`
  (ImageIO thumbnail path). Bug mechanics per Calif: `aa_double_to_fixed`
  overflow differential (`FCVTZS` saturate in `aa_moveto` vs vector
  `FCVTZS`+`XTN` truncate in `aa_lineto`) wraps the `aa_add_edges`
  bounding-box delta, undersizing the `aa_cache_render` coverage buffer
  (`width>1015` → heap `malloc(4*(w+16))`, else `alloca`) → OOB write.
  Primitive (Calif): controlled-offset 16-bit increment on adjacent
  16-bit pair, attacker-chosen allocation size/stack-vs-heap.
- **[DEVICE]** Local recreation on this Hackintosh (macOS 26.7.5):
  harness built with clang (ImageIO/CoreGraphics/CoreFoundation);
  prebuilt Calif `trigger.pdf` **survives** (patched build, exit 0);
  regenerated trigger (`fonttools` 4.69.1 in the uv venv) also survives.
  Negative control confirmed; harness itself is correct.
- **[REPOSITORY]** 27.0.1 status still open: no published CVE entries for
  27.0.1 (§99.2); framework stub files carry no binary (DSC-resident).
  Full 24A446 IPSW download started in background
  (`work/cve-2026-86950/`, curl -C -) to extract the DSC and check
  CoreGraphics `aa_*` sites for the 26.7.1 clamp pattern
  (`isnan` + clamp to `±1073737729.0` / `0x3FFFF001`). Ranged DSC
  extraction via `ipsw extract --remote --files --ranged` matched only
  framework stub files, not the cache itself.
- **[INFERENCE]** If 27.0.1 retains the vulnerable conversion, device
  recreation still needs a font/PDF render command in the lab app
  (v0.3.4 harness addition — source it now, deploy blocked on login);
  the VT harness cannot render glyphs.

### 100.3 Integrity report

- **Sources checked:** Calif writeup/PoC tree, local harness runs
  (prebuilt + regenerated triggers), `UC::init` decode + thunk GOT
  resolution, ipsw-diffs tree listing (no 27.0.1 CoreGraphics diff file;
  26.7→26.7.1 pair present).
- **Not upgraded:** no controlled KRW/KASLR/SPTM/jailbreak. The
  `+0xd8` panic remains a null-deref receipt; CVE-2026-86950 applicability
  to 27.0.1 is undetermined pending the DSC check. GrandSlam login still
  503 at the 02:11 loop attempt; v0.3.4 uninstalled; race batches remain
  halted per user instruction.

## 101. Terminus (ANE HWX parser K/W) — iPhone16,2 target + 0x1Break bouncing-logo IPA

### 101.1 Source and target profile

- **[EXTERNAL]** Public repo `Revealer-team/Terminus` (cloned gitignored
  `work/terminus/`, `work/terminus16/`): ANE HWX parser plane-ID OOB bug
  (iOS 27.0–27.2.1, fixed 27.3) giving mapped kernel R/W via
  `host_statistics64` cache redirect, plus LZFSE freed-stack KASLR resolver
  and a SpringBoard RemoteCall overlay demo. Only exact device/build
  profiles are accepted; iPhone16,2 was not in upstream main.
- **[EXTERNAL]** Fork `H4CNPE/Terminus` branch `iphone16-2-24a446`
  (PR #15) adds an `iphone16,2-24A446` profile: addresses match our
  `inputs/27.0.1_24A446.kernelcache.decoded` (sha256 `71d3232a…`),
  H18 carrier geometry with A17 `hwxCPUSubtype=7`, `zero_h18` template,
  and an iPhone16,2 Duo RemoteCall table. PR body reports physical-device
  KRW proof, RemoteCall `getpid=37`, and overlay PASS.
- **[INFERENCE]** Not independently verified by us on-device; profile
  relies on the PR author's runtime validation.

### 101.2 0x1Break IPA build

- **[REPOSITORY]** `work/terminus16` (fork commit `8e35f63`) built by
  GitHub Actions `xcode-27` (local host has no Xcode, only CLT + old Theos
  SDKs): Demo target → `0x1Break` display name, one button, button starts
  KASLR + KRW + SpringBoard overlay. Replaced `revealer_squircle.png` with
  200×200 RGBA rounded-tile render of `assets/0x1break-logo.png` (loaded at
  2× → 100 pt) and app icon with 1024×1024 logo. Overlay animation:
  `position.x` 50→380 over 4.0 s, `position.y` 50→882 over 10.1 s
  (430×932 pt screen), linear autoreverse → bounce off all four edges.
  Bundled exact kernelcache `resources/kernelcache.iphone16,2-24A446`
  (sha256 `71d3232a…`) so KASLR needs no network download.
- **[REPOSITORY]** Public build repo `Szymon120000/0x1break-terminus-ipa`
  (branch `iphone16-2-24a446`); Actions run `51943326437` succeeded in 46 s;
  release `v0.1-iphone16.2` hosts asset. Local artifact:
  `build/0x1Break-Terminus-unsigned.ipa` (23 MB compressed, 70 MB
  kernelcache inside; sha256 `7f9ed0b48e1d36ce8fb1ddd7e5e8a9c0cd5232a78f461f7169cb59c5cff12487`).
  Unsigned; user will sideload/sign it themselves.
- **[DEVICE]** Not installed or run by us. User instruction: they will
  sideload themselves; no cable/signing action from this host.

### 101.3 Integrity report

- **Checked:** static audits (`tests/audit_static.py`,
  `demo/tests/audit_static.py`) PASS; built IPA contents (arm64e binary,
  `CFBundleDisplayName=0x1Break`, bundle id `com.forcequit.demo`, minimum
  iOS 27.0, bundled kernelcache sha256 matches profile, 200×200 RGBA
  overlay PNG, unsigned).
- **Not claimed:** on-device KRW/overlay success is the PR author's
  reported result, not reproduced here; no device test performed.

## 102. 0x1Break IPA diagnostics, OTA log retrieval, and exact-kernelcache SpringBoard lookup fix

### 102.1 1.0.1–1.0.3 history

- **[DEVICE]** 1.0.0 (`v0.1-iphone16.2`, run `51943326437`) log pulled
  via usbmux showed: KASLR slide `0x41788000`, KRW ready
  (`capabilities=0xbff`), self PID 345 resolved via the PID hash, then
  `process SpringBoard was absent from allproc`. Only the self PID hash
  worked; the `allproc` walk failed.
- **[REPOSITORY]** 1.0.1 (`bf2308f`, `v0.1.1-iphone16.2`, sha256
  `7ce0bbdc774bbb498ebf42335fddf68211c5d1d814a9b75fb7bb0a9139835ba7`)
  added a `sysctl(KERN_PROC_ALL)` name lookup before the PID-hash path.
  User reported it still failed after finding SpringBoard.
- **[REPOSITORY]** 1.0.2 (`587cd58`) added `DemoLastFailureText()` and
  on-screen display of the last failure line. 1.0.3 (`f54b30b`) added
  `DemoUploadLogOTA()`: on failure/progress lines the app POSTs the tail
  of `Documents/Demo.log` to private ntfy topic
  `0x1break-log-8c4f2a91d7e35b6f`. CI moved to `runs-on: macos-26` with
  `IPHONEOS_DEPLOYMENT_TARGET=26.0` (`0c8766b`), README documented the
  demo/OTA path (`03093e7`), and a warning callout plus docs-only
  `paths-ignore` were added (`5db40af`). 1.0.3 IPA sha256
  `73b64fb327a4bd6e60a95c5d70515e18904049adae0a9a3a8a9d57a017ba3975`.

### 102.2 OTA log actually received from the device

- **[DEVICE]** Polling `https://ntfy.sh/0x1break-log-8c4f2a91d7e35b6f/json?poll=1&since=all`
  at 12:44Z returned 7 long messages posted 12:30:00–12:30:07Z, plus the
  12:14Z manual test and endpoint test messages. Logs saved under
  `work/terminus_gc/logs/ota2/`. Latest 3799-byte tail:
  - `KASLR CACHE HIT slide=0x0000000031134000 base=0xfffffff038140000`
  - `KASLR PASS ... exact_store=ready fixed_copyout_relay=ready`
  - `KRW_API INIT ready ... capabilities=0xbff elapsed_ms=105`
  - `KRW_API bulk_session_begin PASS elapsed_ms=4978`
  - `RC DUO PROC-FIND pid_hash_hit wanted=892 proc=0xffffffe0aea295a0
    link=0xffffffe0aea29640 chain=0` — self PID 892 (Demo app) resolved
    through the PID hash table with `shift=55 mask=0x1ff`
  - `RC DUO FAIL error=process SpringBoard was absent from allproc` /
    `Duo RemoteCall failed: process SpringBoard was absent from allproc`
- **[INFERENCE]** Because the only `pid_hash_hit` was for `wanted=892`
  (self) and the fallback `allproc` error followed immediately, the
  sandboxed `sysctl(KERN_PROC_ALL)` path found no SpringBoard entry and
  the fallback walked the wrong `allproc` head (`0xfffffff00b31da48`,
  which reads zero in the exact kernelcache). The 1.0.3 OTA uploader
  works, though it fired once per milestone line (7 duplicate tails).

### 102.3 Exact 24A446 kernelcache disassembly

- **[REPOSITORY]** `inputs/27.0.1_24A446.kernelcache.decoded` sha256
  `71d3232aff357cf0e26d7252230cbcbc366b1f48d902de3d7fa5c13feea6f243`,
  byte-identical to bundled `resources/kernelcache.iphone16,2-24A446`.
- **[REPOSITORY]** `proc_iterate` at `0xfffffff00acea1d8`:
  - `0xfffffff00acea2d0`: `adrp x8, #0xfffffff00b364000`;
    `0xfffffff00acea2d4`: `ldr x25, [x8, #0x580]` → **allproc =
    `0xfffffff00b364580`**
  - `0xfffffff00acea30c`: `ldr x25, [x25]` → `p_list.le_next` at
    `proc+0x0`; loop skips `proc+0xe08 == 1` and tests `proc+0x454 & 0x20`
  - `p_pid` at `proc+0x60` (confirmed earlier against `pid_for_task_trap`).
- **[EXTERNAL]** XNU `bsd/sys/proc_internal.h`: `command_t p_comm`
  (`MAXCOMLEN+1` = 17 bytes) immediately precedes `proc_name_t p_name`
  (33 bytes). **[REPOSITORY]** In 24A446 code, stackshot/name handling
  reads `proc+0x56d` with length `0x20` (e.g.
  `kdp_stackshot_record_task+0x1b3c`) and falls back to `proc+0x55c`
  (`proc_dirtycontrol+0x1f8c`). Therefore **`p_comm = proc+0x55c`** and
  **`p_name = proc+0x56d`**. The profile's `proc_name = 0x56d` was
  reading the path-like `p_name`, which would also break every 17-byte
  `strcmp(name, "SpringBoard")` validation. Both values corrected in
  `offsets_24a94425.h` and `device_profiles/iphone16,2-24a446.json`;
  profile `remotecall.status`/`validation` downgraded to unverified
  because the inherited `getpid=37/overlay=PASS` claims were not
  reproduced in this fork.

### 102.4 1.0.4 changes (commit `896193a`)

- **[REPOSITORY]** `RCResolveProcByName`: keeps `sysctl(KERN_PROC_ALL)`
  only as an optional fast path with error/count logging, then walks
  `o->allproc + slide` (`0xfffffff00b364580`), reading `p_pid` at
  `+0x60`, `p_comm` at `+0x55c`, `p_name` at `+0x56d` for diagnostics;
  logs `allproc_head`, first 8 processes, any `Spring`-prefixed process,
  the match, list end, and any read/next failure.
- **[REPOSITORY]** `DemoUploadLogOTA`: `ntfy.sh` primary with
  `ntfy.adminforge.de` fallback, background serialization, 4 retries
  with backoff, upload status `NSLog`, coalescing via `gDemoOTAPending`,
  triggered on failures and on RemoteCall milestones (KRW ready, KASLR,
  `RC DUO BEGIN/TASKS/THREADS/HANDLER/CALL overlay=`).
- **[REPOSITORY]** Version bumped to `1.0.4` build `5`; README and
  profile updated; static audits `demo/tests/audit_static.py` and
  `tests/audit_static.py` both PASS.
- **[REPOSITORY]** Pushed to `ox1` branch `iphone16-2-24a446`; GitHub
  Actions run `51949026747` queued on `macos-26`.

### 102.5 Integrity report

- **Checked:** exact kernelcache (sha256 match, `proc_iterate` disassembly
  re-run), ntfy topic poll (saved `ota2/` messages), XNU struct field order
  via `proc_internal.h`, profile/offset edits, static audits PASS.
- **Not claimed:** no on-device run of 1.0.4 yet; RemoteCall overlay is not
  verified; the phone remains unreachable from this host except via its OTA
  uploads; macOS runner queue time is outside our control.

## 103. Repository consolidation — Terminus IPA moved into `Szymon120000/0x1Break`

### 103.1 Motivation and layout

- **[REPOSITORY]** User request: move the `0x1break-terminus-ipa` build
  and releases into the older `Szymon120000/0x1Break` repository because
  existing links everywhere point to the old repository. The old repository
  already hosted the 0x1Break IOSurfaceRoot/AppleAVE2 research app and its
  `all.md`/README/STATUS documentation.
- **[REPOSITORY]** Imported the fork tree at commit `896193a` (1.0.4,
  version `1.0.4` build `5`) into `terminus-ipa/` on `main` (103 files,
  ~73 MB including the exact 70 MB kernelcache; kernelcache sha256
  `71d3232aff357cf0e26d7252230cbcbc366b1f48d902de3d7fa5c13feea6f243`).
  Root workflow `.github/workflows/build-unsigned-ipa.yml` adapted to
  `working-directory: terminus-ipa/demo`, kernelcache path
  `terminus-ipa/resources/...`, and `paths` filters (builds on
  `terminus-ipa/**` except docs/license/gitignore and on workflow edits).
- **[REPOSITORY]** Old-repo commit `fbe0d50` on `main`:
  - updated the top warning callout to distinguish the non-working
    IOSurfaceRoot/AppleAVE2 research app from the experimental Terminus IPA
    (kernel KASLR + K/RW working on device; RemoteCall overlay experimental);
  - added a "Terminus unsigned IPA — moved back into this repository"
    section at the top of `README.md` with Releases/CI/source links and the
    archive note for the old `0x1break-terminus-ipa` repo;
  - corrected the research-app README/STATUS blanket "no Releases/IPAs"
    statements to scope them to the research app;
  - synced `all.md` from local (old repo copy was a strict prefix through
    §95, 0 deleted lines) and added §102.
- **[REPOSITORY]** Push issue: git 2.50.1 over HTTPS got HTTP 401 on the
  `git-receive-pack` POST (info/refs authenticated, POST sent without
  `Authorization`). Worked around with explicit
  `http.extraHeader="Authorization: Basic <x-access-token:gh-token>"`
  only for the push commands (token not stored in repo config). Deleted
  temporary branch `ipa-move` after pushing `main`.
- **[REPOSITORY]** `Szymon120000/0x1break-terminus-ipa` got a top-of-README
  redirect note (commit `a82c97a`, docs-only) and was archived
  (`isArchived=true`); old release assets remain downloadable. Its queued
  Actions run `51949026747` was cancelled.

### 103.2 1.0.4 build and releases on `Szymon120000/0x1Break`

- **[REPOSITORY]** Actions run `51950427535` (push of `fbe0d50`, `main`,
  `macos-26`) succeeded 12:52:44–12:53:37Z. Artifact
  `0x1Break-Terminus-unsigned-ipa` downloaded and verified:
  - local: `/Users/nottelling/0x1Break/build/0x1Break-Terminus-unsigned-1.0.4.ipa`
    (and `build/oldrepo/1.0.4/0x1Break-Terminus-unsigned.ipa`)
  - sha256 `3e10c6f5b10045988f5c79c0f3b867ac2e590da0b27f343116009bb85a880946`
    (~23 MB)
  - `Info.plist`: `CFBundleDisplayName=0x1Break`,
    `CFBundleIdentifier=com.forcequit.demo`,
    `CFBundleShortVersionString=1.0.4`, `CFBundleVersion=5`,
    `MinimumOSVersion=26.0`; binary `Mach-O 64-bit executable arm64e`;
    bundled kernelcache sha256 matches `71d3232a...`.
- **[REPOSITORY]** Published release `v0.1.3-iphone16.2` (Latest) in
  `Szymon120000/0x1Break` with asset
  `0x1Break-Terminus-unsigned-1.0.4.ipa`:
  https://github.com/Szymon120000/0x1Break/releases/tag/v0.1.3-iphone16.2
- **[REPOSITORY]** Migrated the three earlier releases into the old repo
  with identical asset names and sha256s, tags pointing at `fbe0d50`:
  `v0.1-iphone16.2` (1.0.0, `7f9ed0b4...`), `v0.1.1-iphone16.2` (1.0.1,
  `7ce0bbdc...`), `v0.1.2-iphone16.2` (1.0.3, `73b64fb3...`). Release notes
  mark migration and SHA-256; `v0.1.3-iphone16.2` set as Latest.

### 103.3 Integrity report

- **Checked:** old repo `main` remote SHA `fbe0d50`; workflow run success;
  downloaded IPA sha256, Info.plist fields, arm64e slice and embedded
  kernelcache hash; release list on old repo shows 4 releases with 1.0.4
  Latest; archived flag on `0x1break-terminus-ipa` true; README/STATUS
  wording scoped; all.md synced.
- **Not claimed:** 1.0.4 has not run on the device yet (OTA ntfy topic
  unchanged since the 1.0.3 12:30Z upload batch); RemoteCall overlay is
  still unverified; migrating the tags rebinds them to the import commit
  rather than the original fork commits, which remain in the archived repo.

## 104. 1.0.4 end-to-end success on iPhone 15 Pro Max — SpringBoard found, RemoteCall overlay PASS

- **[DEVICE]** On 2026-12-26 the user sideloaded **1.0.4**
  (`v0.1.3-iphone16.2`, sha256 `3e10c6f5...`) and ran it on the iPhone 15
  Pro Max (`iPhone16,2`, iOS 27.0.1 `24A446`). The app's OTA uploader sent
  new logs to the ntfy topic at 13:00:50Z, 13:00:51Z, 13:01:05Z (two
  messages), and 13:03:26Z (coalesced, no longer one upload per line).
  Latest message id `BQStT480T9pr`, 3899 bytes; saved at
  `work/terminus_gc/logs/ota2/run_success_latest.txt`.
- **[DEVICE]** SpringBoard lookup with the corrected offsets:
  - `RC DUO PROC-FIND sysctl_proc_all unavailable rc=-1 errno=1 len=0`
    (EPERM — confirms the sandbox blocks `KERN_PROC_ALL`)
  - `RC DUO PROC-FIND allproc_head addr=0xfffffff03c498580 raw=0xffffffe0ae72b1e0 proc=0xffffffe0ae72b1e0`
    (slide `0x31134000` + static `0xfffffff00b364580`)
  - index 0–7 names: `biomesyncd`, `Demo`, `AudioConverterSe`,
    `ThumbnailsBlastD`, `Notification`, `NotificationServ`,
    `UASharedPasteboa`, `CGPDFService`
  - `allproc index=524 proc=0xffffffe0b1e023c0 pid=37 comm=SpringBoard name=SpringBoard`
  - `allproc_hit index=524 proc=0xffffffe0b1e023c0 pid=37 comm=SpringBoard`
  - `RC DUO TASKS selfProc=0xffffffe0ae72cf00 targetProc=0xffffffe0b1e023c0
    selfTask=0xffffffe0ae72d668 targetTask=0xffffffe0b1e02b28`
  - `RC DUO THREADS targetThread=0xffffffdfcc5e12a0
    targetTro=0xffffffddfffc4020 ... targetCtid=233011`
  - `RC DUO TARGET pid=37 ... ctid=0x38e33 list=head-oldest`,
    `DUMMY candidate=1/1`, `PAC ... self_slide=0x04fac000
    target_slide=0x04fac000`, `STATE_MODE no_ptrauth=1`,
    `SNAPSHOT ... ast=0x0000000007000000`,
    `INJECT fields_ready=1 info=0x17 code=0x200001000000f503`.
- **[DEVICE]** RemoteCall proceeded through the queued exception-handled
  replies: `objc:setDuration:`, `repeat-duration-y`, `objc:setRepeatDuration:`,
  `objc:setAutoreverses:`, `objc:setTimingFunction:`,
  `objc:stringWithUTF8String:`, `objc:addAnimation:forKey:` (twice), and
  `objc:setHidden:`. Final line:
  `RC DUO CALL overlay=PASS window=0x00000079a451fc00 image_view=0x00000079a9a41400 restore=outer-run-loop`.
- **[DEVICE]** User confirmed the progress steps ("remotecalling 1/3 2/3
  3/3") and the bouncing 0x1Break overlay appeared on screen ("holy fuck it
  workedddd"). This closes the end-to-end chain: KASLR → KRW/bulk worker →
  exact `allproc` + `p_comm` SpringBoard resolution → RemoteCall → overlay.
- **[REPOSITORY]** Updated `README.md`, `terminus-ipa/readme.md` and
  `terminus-ipa/device_profiles/iphone16,2-24a446.json` to record the
  verified 1.0.4 device validation (replacing "RemoteCall unverified"
  wording). No new IPA build is required for these docs/profile edits.

### 104.1 Integrity report

- **Checked:** full 13:03:26Z OTA message from ntfy (`BQStT480T9pr`, 3899
  bytes), exact log lines for `allproc_head`, `allproc_hit`, TASKS, THREADS,
  TARGET, INJECT and final `RC DUO CALL overlay=PASS`; user confirmation of
  visible bouncing logo; docs/profile consistency.
- **Not claimed:** 1.0.4 was built and verified on one device/run; no claim
  of long-term stability, repeated-run reliability, or jailbreak. The phone
  remains unreachable except via OTA uploads.

## 105. Optional SpringBoard effects, gravity scan failures, and 1.0.8 reboot gate

### 105.1 UI and effect behavior

- **[REPOSITORY]** 1.0.5 (build 6) added two independently selectable
  SpringBoard effects to the 0x1Break Demo:
  - **DVD logo overlay** defaults on. The RemoteCall adds a small 0x1Break
    image view to a SpringBoard window and applies a 20-second, linear,
    autoreversing position animation so it bounces around the screen.
  - **Home Screen gravity** defaults off. While Demo is open, CoreMotion
    samples the device gravity vector at 30 Hz and passes its x/y components
    to the RemoteCall. SpringBoard `SBIconView` layers receive additive
    translation animations whose direction follows the last sampled vector.
    Each axis uses an 11-point fall-and-bounce curve and repeats for a long
    duration. These are layer animations on existing SpringBoard icon views,
    not persistent changes to the Home Screen icon layout or saved icon
    positions. Motion sampling stops when Demo disappears; changing the
    gravity toggle off and running again removes the keyed animations.
  - The UI persists the selected toggles with `AppStorage`. It records whether
    gravity was applied so that a later run can request its removal.
- **[REPOSITORY]** These effects use the exact-build Duo RemoteCall path;
  supported-device checks are based on both `hw.machine` and
  `kern.osversion`, not the marketed device name or iOS major version. The
  app currently maps `iPhone16,2/24A446`, `iPhone19,2/24A446`,
  `iPhone19,4/24A94425`, and `iPad12,1`/`iPad12,2` on `24A446` to gravity
  capable RemoteCall targets. `iPhone12,8/24B156` has the legacy overlay path
  but is not gravity-capable in the Demo. Other targets fail closed.
- **[REPOSITORY]** There are no in-app respring or reboot buttons. No
  validated, safe privileged implementation was available; a hardware
  reboot is required when a run's cleanup says so.

### 105.2 Gravity scan regression and diagnosis

- **[DEVICE]** On 1.0.6 (build 7), the user's iPhone 15 Pro Max
  (`iPhone16,2`, iOS 27.0.1 `24A446`) resprung during gravity traversal and
  left the app at RemoteCall stage 1/3. The supplied log reached SpringBoard
  window collection (`GRAVITY windows=19`) and then stopped during a remote
  `isKindOfClass:` call while scanning icon views. It did not log
  `GRAVITY result=APPLIED`.
- **[REPOSITORY]** 1.0.7 (build 8) added SpringBoard run-loop check-ins during
  window collection and bounded view traversal. The later user-supplied
  `Demo (2).log` shows the check-ins succeeding in two gravity attempts and
  the RemoteCall returning rather than stalling at the earlier scan point.
  Both attempts nevertheless ended with the generic `Duo RemoteCall action
  failed`.
- **[DEVICE]** The 1.0.7 log shows `subviews` returning a nil object for a
  view. The old traversal treated that successful nil return as an error
  without setting a specific `NSError`, producing the generic failure. Both
  cleanup records also said
  `target_handler_retained=1 reason=threads-ro-rotated reboot_required=1`.
  The old build allowed another run in the same boot despite that cleanup
  state.

### 105.3 1.0.8 (build 9) changes

- **[REPOSITORY]** Commit `dab39c2` bumps Demo to version `1.0.8`, build `9`.
  In `RCDuoRunIconGravity`, a successful `subviews` call returning nil is
  treated as an empty child list (a leaf view); a failed RemoteCall still
  fails the scan.
- **[REPOSITORY]** Duo cleanup logging that contains
  `reboot_required=1` now sets an in-process guard and writes the current boot
  identity to `Documents/duo_remote_call_reboot_required`. Before calling
  `krw_init`, later X1/Duo attempts check that marker and fail with reboot
  guidance if it belongs to the current boot. On a later boot, the stale
  marker is removed and the run can proceed. Marker-write errors are logged;
  this guard is distinct from the existing legacy bulk-session marker.
- **[REPOSITORY]** Run-loop check-ins, bounded window/scene fallback, and the
  independent overlay/gravity toggles are retained. No gravity algorithm,
  SpringBoard layout, or target profile was added by 1.0.8.
- **[REPOSITORY]** The static audit `terminus-ipa/demo/tests/audit_static.py`
  and `git diff --check` passed before commit. Local Xcode is unavailable;
  iOS compile/package verification is performed by GitHub Actions.

### 105.4 Overlay-only device result and cleanup requirement

- **[DEVICE]** The user-supplied `Demo (3).log` is an overlay-only run on
  `iPhone16,2/24A446` (iOS 27.0.1); no gravity option was selected. It logs
  `RC DUO OVERLAY animation=dvd-logo bounds=430x932 points=13 period=20.0s`,
  `overlay=PASS`, and
  `RC DUO PASS function=dvd-logo pid=37`. The user independently confirmed
  that the DVD overlay worked.
- **[DEVICE]** This successful overlay run still ends with
  `target_handler_retained=1 reason=threads-ro-rotated reboot_required=1`.
  Success does not clear the reboot requirement: do not start another Duo
  RemoteCall (including gravity) until the device has rebooted. The log does
  not include the app version; it was supplied while the 1.0.8 Actions build
  was still running, so it is not evidence that 1.0.8's same-boot guard was
  exercised.
- **[DEVICE]** After installing 1.0.8 and fully rebooting, the user ran
  gravity-only and reported another SpringBoard respring at app stage 1/3.
  The supplied `Demo (4).log` first records a failed SpringBoard lookup, then
  a retry which finds SpringBoard at `allproc` index 198 and begins gravity
  scanning 18 windows. It records 44 successful `gravity-scan-run-loop`
  check-ins. Nil `subviews` results are now skipped and scanning continues,
  so the 1.0.8 leaf-view fix is exercised but is not sufficient to complete
  the scan.
- **[DEVICE]** The log ends immediately after the state reply for a later
  `objc:isKindOfClass:` call. It has no corresponding `RC DUO CALL` return
  trap, `GRAVITY result=APPLIED`, or cleanup record. This localizes the
  remaining failure to a remote view-classification call that did not return;
  it does not prove why that particular call stopped. The log therefore does
  not establish whether 1.0.8 persisted its same-boot reboot marker.
- **[NOT VERIFIED]** Gravity has still not completed successfully on device.
  The overlay-only success does not establish that gravity works.

### 105.5 Build and release record

- **[REPOSITORY]** Version/build and push history on
  `feature/1.0.5-home-screen-gravity`:
  - 1.0.5/build 6: commit `d73dd96`.
  - 1.0.6/build 7: commit `8e52799`; Actions run `52011043959` succeeded.
  - 1.0.7/build 8: commits `4c94dd7`, `bb81b62`; Actions run
    `52016888743` succeeded. The verified IPA was placed in Downloads as
    `0x1Break-Terminus-unsigned-1.0.7.ipa` (SHA-256
    `7413c839b817497b5294f303d006d40421b3b529f97b4b2a08b0c77c21b09d67`).
  - 1.0.8/build 9: commit `dab39c2`; Actions run `52018579924` completed
    successfully, including build, unsigned IPA packaging, and artifact
    upload. The downloaded IPA is
    `/Users/nottelling/Downloads/0x1Break-Terminus-unsigned-1.0.8.ipa`,
    SHA-256
    `fb793f4701dbfd057e08d4694c8caa42c48fba526961044bd98ce1525dbac13a`.
    Its `Info.plist` reports bundle id `com.forcequit.demo`, version
    `1.0.8`, build `9`, and minimum OS `26.0`. It is unsigned and must be
    signed/sideloaded by the tester.
  - 1.0.9/build 10: commit `a5b6934`; Actions run `52021621540` succeeded.
    The verified unsigned IPA is
    `/Users/nottelling/Downloads/0x1Break-Terminus-unsigned-1.0.9.ipa`,
    SHA-256
    `94bb1a0b3c618ab86e95d72359893c8e81b2332b12be86a572b3b9d70393ec13`.
    Its `Info.plist` reports bundle id `com.forcequit.demo`, version
    `1.0.9`, build `10`, and minimum OS `26.0`.
  - 1.0.10/build 11: commit `d26cec8`; Actions run `52025105327` succeeded.
    The verified unsigned IPA is
    `/Users/nottelling/Downloads/0x1Break-Terminus-unsigned-1.0.10.ipa`,
    SHA-256
    `5907d63d91270d291128b9c10b8e1d2996924d4b86c055855d1f98da295fbdc0`.
    Its `Info.plist` reports bundle id `com.forcequit.demo`, version
    `1.0.10`, build `11`, and minimum OS `26.0`.
- **[LIMITATION]** Standard iPhone 16 (`iPhone17,3`) on `24B119` and other
  iPhone 16/iOS 27.2 combinations are not in the Demo target table. No
  support is claimed for those combinations. Terminus compatibility must be
  derived and validated for each exact machine/build pair.

## 106. 1.0.8 gravity respring reproduction and bounded scan calls

### 106.1 1.0.8 failure evidence

- **[DEVICE]** `Demo (4).log` targets `iphone16,2-24A446`. Its first Duo
  attempt reports SpringBoard absent from `allproc`; the retry resolves PID
  37 and proceeds through the RemoteCall setup. The final scan reaches
  repeated, successful one-second run-loop yields, followed by a
  `objc:isKindOfClass:` state reply with no return-sentinel record before the
  log ends.
- **[INFERENCE]** The last observed fault is not the earlier nil-`subviews`
  branch. A plausible risk is that raw view pointers queued before a run-loop
  yield can become stale while SpringBoard mutates its hierarchy, but the log
  does not prove that is the cause. The prior implementation also waited
  indefinitely for each remote-call return exception, which can leave Demo
  stuck at 1/3 if SpringBoard restarts instead of returning.

### 106.2 1.0.9 (build 10) changes and verification

- **[REPOSITORY]** Gravity traversal now retains each queued window/view in a
  SpringBoard-owned mutable array until a successful scan/apply or
  remove completes. This keeps the objects alive across run-loop yields.
  Each classification attempt logs its visit index, depth, and view pointer
  to help locate any remaining fault.
- **[REPOSITORY]** Remote-call return waits, including the initial SpringBoard
  `getpid` call, now have a 15-second timeout. A missing return should become
  an explicit failure rather than an indefinite wait at 1/3. This does not
  itself prevent a SpringBoard respring.
- **[REPOSITORY]** The nil-subview handling and the 1.0.8 same-boot reboot
  guard are retained. A full device reboot is still required before another
  test after a run that may have left the exception handler installed.
- **[BUILD]** GitHub Actions run `52021621540` completed the unsigned iOS
  build and package steps successfully. The downloaded IPA metadata and
  SHA-256 are recorded in §105.5.
- **[DEVICE]** `Demo (5).log` is the 1.0.9 gravity-only retest. It reaches 22
  windows and scans 28 nodes. It completes 14 scan yields, 5 window-list
  yields, and the initial gravity-start yield before a remote
  `NSMutableArray addObject:` call stops returning.
  The new 15-second bound reports the timeout rather than waiting forever;
  there is no `GRAVITY result=APPLIED` record.
- **[DEVICE]** Cleanup reports
  `target_handler_retained=1 ... reboot_required=1` and `guard_restored=1`.
  Reboot the device before another Duo RemoteCall. This log does not establish
  that the SpringBoard view pointers themselves were stale; the 1.0.9
  per-view-retention approach did not make gravity succeed.
- **[NOT VERIFIED]** Gravity has still not been verified on device.

### 106.3 1.0.10 snapshot-retention change

- **[REPOSITORY]** Replace per-child view retention with retained copies of
  the window and subview arrays. Their snapshots keep queued child views alive
  across run-loop yields while avoiding a remote mutable-array insertion for
  every child view. Preallocate the keeper array to the traversal bound to
  avoid repeated capacity growth.
- **[REPOSITORY]** Preserve per-node diagnostics, bounded RemoteCall waits,
  traversal limits, and the same-boot reboot guard. This is a diagnostic
  iteration based on the 1.0.9 timeout; it does not establish that gravity
  succeeds or that the new snapshot calls cannot stall.
- **[BUILD]** The static audit passed. GitHub Actions run `52025105327`
  completed the unsigned iOS build, IPA packaging, and artifact upload. The
  verified IPA metadata and SHA-256 are recorded in §105.5.
- **[NOT VERIFIED]** Build success did not establish that gravity works; the
  1.0.10 device retest is recorded below.

### 106.4 1.0.10 device retest

- **[DEVICE]** `Demo (6).log` targets `iphone16,2-24A446`. It finds 19
  application windows and visits 23 view nodes. At node 23, the subview array
  reports 75 children; snapshot creation and retention succeed, as do 23
  `objectAtIndex:` reads. The next `objectAtIndex:` call does not return within
  15 seconds.
- **[DEVICE]** The run has 1 gravity-start yield, 4 window-list yields, and 11
  scan yields. No `GRAVITY result=APPLIED` record appears. Cleanup reports
  `target_handler_retained=1 ... reboot_required=1` and `guard_restored=1`;
  fully reboot before any further Duo RemoteCall.
- **[INFERENCE]** The stalled selector changed from `addObject:` in 1.0.9 to
  `objectAtIndex:` after 1.0.10 successfully created and retained the array
  snapshots. This does not identify `objectAtIndex:` itself as the cause; it
  indicates that the remote traversal/return path remains unreliable. Gravity
  is still not verified on device.

## 107. Removing SpringBoard effects and SPTM implementation boundary

- **[DEVICE]** The 1.0.10 test ends with
  `objc:objectAtIndex: exception wait timed out after 15000 ms`. It produced
  no `GRAVITY result=APPLIED`; cleanup requires a full reboot before another
  Duo RemoteCall.
- **[REPOSITORY]** The 1.0.11 Demo is reduced to KASLR recovery and
  Terminus kernel read/write initialization. It no longer enters SpringBoard
  or installs an overlay. Gravity, CoreMotion sampling, DVD-logo animation,
  RemoteCall sources, and related UI/configuration are removed from the app.
  Earlier experiment records in this file remain historical.
- **[BUILD]** Commit `77e78a633ec189e5ab982ba0929f508f9f46e769` passed the
  static audit and GitHub Actions run `52028291509`, including unsigned build,
  IPA packaging, and artifact upload. The IPA is version `1.0.11`, build `12`,
  named `0x1Break-Terminus-unsigned-1.0.11.ipa`, and was copied to Downloads.
  SHA-256: `bebfde6ff5332ae0c989219556ff41cd8ce496c23f43395b71389a62eb99860b`.
- **[BLOCKER]** A live SPTM bypass cannot be implemented from the current
  theoretical model alone. Required runtime FILL values and a validated
  trigger are missing; the 0x1Break SPTM adapter callbacks still return
  `SPTM_NOT_IMPLEMENTED`. The app will not claim or simulate a live bypass.
- **[NOT VERIFIED]** SPTM device execution is not verified. Build success
  does not establish that KRW initialization or any device operation succeeds.

## 108. SPTM review and direct LAN log pull

### 108.1 SPTM implementation review

- **[REVIEW]** A read-only security review of `sptm/` and
  `exploit/0x1break/main.m` found no validated live SPTM bypass. The device
  adapter KRW/`kcall` callbacks return `SPTM_NOT_IMPLEMENTED`; the main
  exploit contains no SPTM adapter or live FILL integration.
- **[BLOCKER]** Preconditions remain unvalidated: exact T8110 DART profile,
  runtime SPTM slide and state/map addresses, target and peer sharing one map
  entry, global and per-state gates, lifecycle and lock bytes, entry-counter
  headroom, and a concurrent trigger on distinct CPUs. Host tests use
  synthetic memory and fake triggers; they do not establish hardware CAS,
  memory-ordering behavior, a live counter anomaly, or a protection effect.
- **[NEXT STEP]** Only perform read-only primitive/address validation on an
  isolated authorized test device. Record the required runtime values and
  shared-entry conditions without triggering state transitions. Do not add
  writes or claim a bypass until those observations and an independently
  validated trigger exist.
- **[SECURITY NOTE]** `STATUS.md` documents an unauthenticated control listener
  for trusted-lab-LAN use only. Do not expose it to untrusted networks.

### 108.2 On-demand log pull

- **[REPOSITORY]** Replace the automatic upload to public ntfy endpoints with
  a direct TCP listener on port 8765. It starts only while the app is
  foregrounded and stops when the app backgrounds or closes. iOS Local
  Network permission is required.
- **[REPOSITORY]** The app displays a random per-launch token. A client sends
  `PULL <token>` followed by a newline; only that command returns
  `Documents/Demo.log`. The response starts with `OK <byte-count>` followed
  by the log bytes. No HTTP or external logging service is used.
- **[SECURITY NOTE]** This raw TCP connection is unencrypted, and the token
  travels in cleartext. Use only on a trusted private LAN; rotate the token
  by restarting the app. The listener does not execute commands or accept
  arbitrary paths.
- **[DEVICE]** The supplied device IP is `192.168.1.37`. Device-side
  connectivity and log retrieval remain unverified until build 1.0.12 is
  installed, the Local Network prompt is accepted, and the app is running.

## 109. SPTM discovery layer and 1.0.14 remote command channel

- **[REPOSITORY]** New backend-neutral discovery layer in
  `sptm/device/src/sptm_discover.c`: given only caller-supplied slide and
  target/peer state VAs (fail-closed `SPTM_FILL_UNSET` with a blocker mask
  and zero reads when absent), it reads and production-binds MAP_PTR, both
  map indexes, both state gates, and the global gate/completion bytes,
  reads the shared entry fields, computes F2 (disjoint entries) itself,
  and runs the existing `sptm_exploit_preflight` snapshot cross-check.
  `sptm_discover_write_test` is the single opt-in writing entry point:
  valid preflight + `active+1 <= max` required, then KRW write of
  `active+1`, readback, restore, verify; best-effort restore on backend
  failure; never `kcall`.  Observations serialize to deterministic JSON.
- **[REPOSITORY]** Host falsifier analyzer `sptm/tools/check_observations.py`
  recomputes F1 (global/state gate bit0 clear, completion == 1) and F2
  (disjoint entries) from raw JSON values and reports remaining C1-C5
  gaps; exit 2 = falsified, 1 = malformed, 0 = incomplete/untested.
- **[REPOSITORY]** Demo 1.0.14 (build 15) extends the port-8765 token
  listener with `STATUS`, `KRW_INIT`, `SPTM_OBSERVE`, and
  `SPTM_WRITE_TEST` commands (`demo_cmd.m` Terminus adapter over
  `krw_kreadbuf`/`krw_kwritebuf`; host driver
  `terminus-ipa/demo/tools/demo_cmd.py`).  PULL/log behavior is unchanged.
- **[VERIFICATION]** Host-side: new discover/write-test harness (fake
  backend, synthetic fixtures only) passes all cases including
  no-headroom and gate-clear no-write paths; existing host model (388)
  and device skeleton (2,781) suites still pass; both static audits pass;
  `demo_cmd.m` and SPTM C files compile clean under `-Wall -Wextra
  -Werror -pedantic` syntax checks; Swift files pass `swiftc -parse`.
  No Xcode/iOS SDK is available locally, so the full Demo build is CI's.
- **[NOT VERIFIED]** 1.0.14 has not been installed on a device. SPTM
  slide/state VAs are still unknowns; observe/write-test cannot run
  until a validated derivation supplies them. No GAPF race trigger,
  counter anomaly on hardware, or protection effect is claimed.
- **[SECURITY NOTE]** The command channel (including an explicit
  counter-write test) rides the same unencrypted, token-authenticated
  TCP listener as log pull; trusted private LAN only, token rotates per
  launch, app must be foregrounded.
