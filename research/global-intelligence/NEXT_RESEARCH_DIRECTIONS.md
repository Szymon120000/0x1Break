> [!WARNING]
> **THIS PROJECT DOES NOT WORK.** There is no working exploit, kernel read/write (KRW), KASLR leak, SPTM bypass, jailbreak, or usable payload in this repository. Everything here is unfinished security research, diagnostic code, and static/live evidence. Crashes and panics are not exploitation. Check `STATUS.md` for details.

# Next Research Directions

**Sweep date:** 2026-12-19. Scope reminder: static analysis/intelligence only; no weaponized chain or privilege-escalation tool is to be built here. Any future **controlled validation** on owned hardware must be deliberate: **preserve iOS 27.0.1** (likely unsigned; do not update/restore to 27.2/27.2.1/27.3), back up first, and avoid blind runs of untrusted IPAs.

## 0. What the existing investigation overlooked (gap list)

1. **Across-device/per-config reachability of AppleAVE2 NTL:** the project only recently learned that A17 Pro (iPhone16,2) and A19 Pro (iPhone18,1) accept different counts (`16463` vs `20066/20067`), while `wiyw`’s VM clamps >7 and `remontsuri` sees layer-ID arrays rejected. The controlling userland path (which encoder/API property, hardware vs software AVE selection, `videocodecd` vs `mediaserverd`) was **not mapped**. Without it, AVE PoCs cannot be compared or reproduced reliably.
2. **Why N=16463 vs N=20067 differ in sink:** our N=16463 panic shows a teardown dereference of `0x1` with far `0x59` (first-slot pointer corruption); N=20067 faults at `client+0x18000` (loop-sink boundary). The loop geometry per count and per accepted range on 27.0.1 was never fully disassembled side-by-side with 27.2.1/`27.2` fixed binaries at the same D84AP build. Existing notes predate the `27.2_24B119_vs_27.2.1_24B156` metadata-only finding.
3. **iOS 27.3 advisory exploitation surface** (released Dec 14, six days before sweep) post-dates almost all investigation: CVE-2026-145426 AVE “write kernel memory” (pwnlambda/Calif), 145396/145402 Secure Exclaves, 113926 PAC, 132409 root UAF, 132508 Logging kread, 132490 AVE, etc. No one in public repos has analyzed 27.3 fix diffs yet (no PoCs indexed).
4. **The 27.2.1 SPTM binary for T8122 was mislabeled `24B119`** in local working notes; the `v2721` SPTM file is actually 27.2.1 `24B156` (`SPTM-820.40.24|2026-10-03`). Anyone comparing “27.2 vs 27.2.1” using folder labels would mis-attribute; our deliverables correct this, but the 27.2 (`24B119`) SPTM T8122 image remains unextracted.
5. **`112477` public narrative is heavily contaminated:** Kimi panic attribution reportedly retracted, flyingsquirrel shows the “dup” PoC is normal re-registration on fixed 27.2, Azozz/AstraSaw device identity is contradictory, AstraSaw log says kread=0. No one has produced a clean single-process stale-node trigger on 27.0.1 (our project tested sequences and found none). The project should not keep treating 112477 as likely KRW without new evidence.
6. **Ping-2o/panicIDK’s AI-generated AVE geometry** (three loop bases `+0x4678/+0x6424/+0x8098`, ±1 slot ladder, 16465 full u64) was not systematically checked against our 27.0.1 D84AP disassembly. It is probably partially hallucinated, but individual offsets could match and are cheap to verify statically.
7. **CVE-2026-112706 (CoreMedia fd leak) and `hotd0g`** offer working/claimed **userspace sandbox escapes** on 27.0.1 that were not integrated into our research assumptions; if they work on iPhone16,2, they expand reachable services/containers and data-access oracle (not kernel).
8. **Per-SoC SPTM patch attribution:** our D84AP 27.0.1→27.2.1 comparison mixes two release steps (27.2 changes + 27.2.1 changes). Getting the T8122 27.2 (`24B119`) SPTM image would separate 27.2’s DART/GAPF fix from 27.2.1’s increment.
9. **No public cross-check of our AVE receipt against a second exact iPhone16,2:** toamcuatien’s direct-target probes are untested; no independent iPhone16,2/27.0.1 AVE log exists publicly besides the 0x1Break harness (Mchina/SKVLENT are A19 Pro).

## 1. Priority 0 — Preserve target & acquire missing static inputs

1. **Device hygiene:** do not upgrade the iPhone16,2 from 27.0.1; avoid DFU/restore; record current signing state as of 2026-12-19 (27.3 released, 27.0.1 likely unsigned). Back up any `all.md`/device logs.
2. **Acquire T8122 27.2 (`24B119`) SPTM** (and ideally 27.3 `24C69` firmware assets/SPTM/TXM/exclavecore) from existing local IPSW caches or public IPSW sources if already saved. Verify SHA/UUID before analysis. Add to `sptm/inputs/d84ap/` with correct labels; re-run generator/verifier only after label fix.
3. **Extract 27.2.1 / 27.3 kernelcache deltas relevant to 27.3 CVEs:** diff 27.2.1 `24B156` → 27.3 `24C69` D84AP kernelcache/kexts for AVEVideoEncoder, AppleAVE2, Secure Exclaves (kernel-side interfaces only; exclave firmware if present), Logging kext, AMFI, TCC, FaceTime-related daemons (if app-side), APFS, ANE. Map each 27.3 CVE credit/impact string to concrete changed functions via strings/xrefs. **Static only**, no triggering.

## 2. Priority 1 — AppleAVE2: turn confirmed kernel crashes into an oracle or eliminate them

Goal: determine whether the NTL OOB write can become a **controlled read, observable write, or value-chosen corruption** (not just DoS/panic). Concretely:

1. **Reconcile acceptance paths (highest information gain):** statically trace the 27.0.1 userland stack (VideoToolbox/`videocodecd`/`mediaserverd`/`AppleAVE2UserClient`) that validates `kVTCompressionPropertyKey_NumberOfTemporalLayers` and any sandbox/MACF gate. Identify why iPhone16,2 accepts 16463+ while wiyw’s VM accepts ≤7; find the exact configurations (H.264/HEVC, hardware encoder selection, `EnableUserDPB`, temporal scalability flags, session setup) that change the kernel-side NTL passed to `AVE_PSGen::Init`. This is critical for cross-checking SKVLENT/Mchina/zkennedy/Ping-2o results.
2. **Loop-sink geometry on D84AP 27.0.1:** disassemble `AppleAVE2` (913.43.1) `AVE_PSGen::Init` and root of `+0x11c08c`/`+0xDA78` relative to our crash PCs; enumerate all fixed-offset loop bases, counts, written values (0/1/9?), stride; build a static table mapping `N`/`default` params → write address, size, value. Verify or falsify Ping-2o’s `+0x4678/+0x6424/+0x8098`/16464–16465 claims and our N=16463/20067 observations.
3. **Neighbor-object control analysis:** identify which AVE/VideoToolbox object types/allocations can legally sit at `client+0x18000` (and other sink offsets) on 27.0.1 given heap sizing/entitlements, and whether a single fixed-small-integer write (1/9) can corrupt a length/count/type field usably or only crash. Determine whether the post-loop teardown dereference (`0x59`/`0x1`) can be made observable without panicking, or whether crash-only.
4. **KASLR/leak candidates in AVE cluster:** using 27.2 advisory entries (112465/112466 OOB reads, others) map 27.2-fixed validation deltas back onto 27.0.1 AppleAVE2; check whether an OOB read path is reachable from an app on 27.0.1 or only privileged clients. Compare SKVLENT’s `object+0x18000` dword write claim with local build (different N acceptance, same loop?).
5. **27.3 AVE delta (CVE-2026-145426 etc.):** after acquiring 27.3 binaries, locate the fix; determine whether it closes the same `AVE_PSGen::Init` NTL path (i.e., was 114705 only partially fixed in 27.2, or is 145426 a distinct parser bug?) and which earlier releases it affects. This may reveal a more exploitable variant than the 27.2 NTL fill.
6. **Only after static validation:** design minimal **non-weaponized** diagnostic checks (read-back/panic-site logging, no arbitrary write/leak payloads) for the owned device, with backup and rollback plan. Prefer host/static reasoning and compare again with `toamcuatien`/kexproofv5 style telemetry before running.

## 3. Priority 1 — iOS 27.3 security-wave analysis (static)

Produce a 27.3-vs-27.2.1 (and 27.2 vs 27.0.1) patch-delta brief for the D84AP target, mapping each 27.3 CVE to:

- **Entry candidates (app → kernel):** AVEVideoEncoder 145426/132490, Kernel 132409 root UAF, 132508 Logging race/kread, 113928 APFS, 113923/132465 ANE, Compression 132470/112411, 132537/145403 UAF, 132463 double free, 132534/132439/132460 races/underflows, CoreMedia 132418/145400/132531, WebKit/other browser CVEs (if any in 27.3 parse), FaceTime 132466/TCC 132413 sandbox-escape entries.
- **Post-KRW enablers:** Secure Exclaves 145396/145402/145421, PAC 113926, IOSurfaceAccelerator 132377/145423, CoreIO USB 132539, HID state leak 113927, SMB 145387/132557.
- **App reachability on A17 Pro:** which user clients/daemons are accessible from a container sandbox on 27.0.1 per kexproofv5 telemetry (types/gates) — flag CVEs whose reachability is implausible (e.g., requires MIE/EMTE or privileged entitlement) rather than assuming all apply.
- **Diff source constraint:** do not confuse 27.3 beta vs release; use `24C69` if available and record hashes. 27.3 fix applies to 27.0.1 only if code path existed and was not changed between 27.0.1 and 27.2.1.

## 4. Priority 2 — SPTM / Exclaves / PAC workstream (static, then host model)

1. **Separate 27.2 vs 27.2.1 T8122 SPTM deltas** once 27.2 `24B119` SPTM is extracted; compare with T8110 (`820.40.23`), T8150 (`820.40.23`), T8160 (`820.40.24`). Determine whether `820.40.24` T8122 (27.2.1) is identical to T8160 27.2 `820.40.24` or differs (size/strings/functions).
2. **Map 27.3 Exclaves/PAC fixes onto T8122 context:** CVE-2026-145396 (integer overflow), 145402 (memory corruption), 145421 (permissions) in Secure Exclaves; CVE-2026-113926 Kernel PAC. Static diff could reveal whether these are generic to SPTM/Exclaves (likely T8122 too) and whether they require KRW first (advisory says yes for 145396/113926). This informs the post-KRW plan, not an entry primitive.
3. **SPTM DART triggering preconditions:** from our static findings, list every guard between an app and the GAPF accounting path (DART client control, SmartIO/DMA, kernel privilege). Assess whether **any** app-reachable DMA/mapping primitive (e.g., AGX/IOGPU, MTE-less A17 Pro GPU mappings, Media) could reach GAPF counter decrement without kernel code exec. If not, document SPTM work as strictly post-KRW and stop spending entry-level effort there.
4. **TBP-1 falsification (host/static only):** resolve remaining FILL fields only via static/device-safe reads or explicitly mark unknowable; do not invent runtime values. Keep fail-closed behavior in `sptm_exploit.c`; do not add direct `kwrite`/`kcall` calls.
5. **Watch for public SPTM/Terminus details:** if Terminus/Slopamine or Calif release source/write-ups, compare their SPTM bypass mechanism against our T8122 analysis and A14+ limitation statement. Specifically test whether Terminus uses a DART/GAPF/IOMMU path we have looked at, or an entirely different bug (e.g., kernel-side page-table race, TXM/Exclaves API, PAC key leak).

## 5. Priority 2 — IOSurface 112477 and F1 wrap (empirical hygiene)

1. **Do not treat 112477 as a KRW path** until someone produces a clean single-process stale-node sequence on 27.0.1 with reclaim + read/write oracle. If revisited, statically enumerate 27.2 patch effects (`owner+0xf1` sticky flag, lock ordering) and design tests that distinguish `kIOReturnStillOpen` re-registration from UAF; rely on our prior negative results and flyingsquirrel/Rust505 rather than Azozz/AstraSaw narratives.
2. **F1 slice-wrap:** statically verify whether the 32-bit wrap condition in IOSurface slice/plane size math exists in T8122 27.0.1 IOSurface kext and whether it can only produce GPU-local OOB (as A15 evidence suggests) or can cross into kernel/DART memory. A `f1probe`-style safe check on target (only testing create acceptance, no OOB) could be planned later, but only after confirming it cannot corrupt kernel state on target; currently treat as GPU-local/unverified.
3. **IOMFB size-0 DoS (flyingsquirrel F-1):** reproduce statically (is the check missing on 27.0.1 too?); value is low (DoS only) but could be an oracle for whether target build shares 27.2 code.

## 6. Priority 3 — Intelligence tracking / community monitoring

1. **Monitor for release of:** Calif/pwnlambda AVE write-up/exploit (delayed; if released, map to 145426 and our AVE sink); Revealer Project Terminus/Momentarius/Slopamine (KRW-only vs full; check A17 Pro support claims, any source/IPA; if it appears, analyze statically before any device use); any `CVE-2026-145426`/`145396`/`113926`/`132409`/`132508` PoCs; 27.3 fix analyses from wiyw/Cinder27/flyingsquirrel/kexproofv5.
2. **Re-run GitHub queries periodically** (`ios 27 jailbreak`, `CVE-2026-145426`, `Terminus Revealer kernel`, `Slopamine`, `A17 Pro iOS 27`, `27.0.1 kernel`, `SPTM T8122`), since the field changes daily (hotd0g published Dec 11, Terminus Dec 14, 27.3 Dec 14, AstraSaw Nov 23, 27.4b1 Dec 15).
3. **Track trackers but verify:** PalanBanana (CVE mapping/counts — discrepancy with our parse), iMaxTomas (stale Nov 22; check for Dec updates on Terminus/Calif), wiyw (diff/retraction notes), Cinder27 (27.3 beta SPTM `820.60.12`), and any new exact-iPhone16,2 reports.
4. **Correct public-record contradictions when citing:** Azozz/AstraSaw device identity mismatch; Kimi retraction; Ping-2o AI-generated status; 27.2 advisory count discrepancy; local SPTM 24B119 label error.

## 7. Suggested ordered task queue (next 30 days, static-first)

| # | Task | Output | Gate |
|---:|---|---|---|
| 1 | Preserve device; snapshot signing/version status; hash local artifacts | status note | no device changes without backup |
| 2 | Acquire T8122 27.2 `24B119` SPTM + 27.3 `24C69` relevant binaries (if lawfully available) | verified inputs | SHA/UUID recorded |
| 3 | 27.2.1→27.3 diff for AVE, Exclaves, PAC, Logging, root-UAF, FaceTime/TCC | CVE→function brief | static only |
| 4 | AppleAVE2 27.0.1 D84AP loop-sink/validation disassembly reconciled with N=16463/20067 and 27.2 fix | geometry map + falsify Ping-2o claims | static only |
| 5 | Static mapping of NTL userland acceptance path and device/VM discrepancy | acceptance-path note | static/telemetry only |
| 6 | Evaluate AVE cluster OOB reads (112465/66) reachability on 27.0.1 | leak candidate list | static only |
| 7 | SPTM 27.2 vs 27.2.1 split + T8122 vs T8160 comparison | updated SPTM matrix | static/host only |
| 8 | Decide whether any app-reachable DMA path touches SPTM GAPF; if not, freeze SPTM as post-KRW | go/no-go note | no unsafe device runs |
| 9 | Track Calif/pwnlambda, Terminus, 27.3 PoCs, 27.4 beta advisories | intel addendum | verify before trusting |
| 10 | If and only if a validated, safe-to-test oracle emerges: design minimal diagnostic probe with read-back logging on owned target | probe plan + rollback | explicit review before execution |

## 8. Stopping / no-go rules

- **No blind execution** of any PoC that writes kernel memory, modifies page tables, or attempts persistence on the physical iPhone16,2.
- **No treating unreleased claims as capability** in progress reports; keep `CONFIRMED` for own receipts and explicit version/static facts only.
- **No flattening device discrepancies** (AVE counts, MIE/EMTE, VM vs device) to make a narrative fit.
- **Preserve `all.md`** history; append corrections rather than editing past entries.
