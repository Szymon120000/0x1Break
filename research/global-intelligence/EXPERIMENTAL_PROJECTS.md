> [!WARNING]
> **THIS PROJECT DOES NOT WORK.** There is no working exploit, kernel read/write (KRW), KASLR leak, SPTM bypass, jailbreak, or usable payload in this repository. Everything here is unfinished security research, diagnostic code, and static/live evidence. Crashes and panics are not exploitation. Check `STATUS.md` for details.

# Experimental, Obscure, Negative-Result and Fork Research Projects

**Sweep date:** 2026-12-19. Static intelligence only. Unless stated, on-device results are **author-reported** and not reproduced by us. All compatibility labels are relative to **iPhone16,2 / D84AP / A17 Pro / iOS 27.0.1**.

## How to read this file

Each entry gives project/vuln, author, URL, dates, affected versions/SoCs, subsystem, demonstrated capability, PoC existence, device evidence, patch state, relevance, confidence, open questions. “Experimental” includes forks, issue-level gadgets, AI-generated campaigns, negative-result audits and tooling that is relevant even though it is not a jailbreak.

## Quick relevance map

| Rank | Project | SoC/build actually studied | Strongest result | Target relevance |
|---|---|---|---|---|
| 1 | `flyingsquirrel0419/ios27-surface-audit` | iPhone 15 Pro (iPhone16,1), **A17 Pro/T8122**, iOS 27.2 | No reachable-surface LPE/leak; one IOMFB DoS; 112477 public PoC debunked on 27.2 | **High as adjacent-SoC negative evidence**, fixed build |
| 2 | `Neural-type/kexproofv5` | iPhone 15 Pro (iPhone16,1), **A17 Pro/T8122**, iOS 27.0.1 | 176 iterations: surface map, no KASLR/read/write; Stage 3 KRW 0% | **High as adjacent-SoC 27.0.1 negative/telemetry evidence** |
| 3 | `toamcuatien/ios27-a17pro-*` | **iPhone16,2 / A17 Pro, iOS 27.0.1** (probe design) | F1 probe, ISRace harness, F1OOB PoC; no result logs posted | **Direct target probes**, untested/unreported |
| 4 | `lixue1228321-cmyk/AstraSaw-iOS27` | Log shows `iPhone17,2`/D94AP (A18 Pro class), iOS 27.0.1 | Sandbox escape (112706) working; KASLR/read dead, write partial; no KRW | **Not exact target**, identity mismatch; useful negative data |
| 5 | `AzozzALFiras/iOS-Research` | README says A18 Pro-class; sub-docs say A17 Pro; unverified | Claims 112477 kread/leaks and SmartIO; no replication | **Not target evidence**, low confidence |
| 6 | `Ping-2o/duper-cves` + `panicIDK` | iPhone17,5 (A18) / iOS 27.0 RC 24A435 in part | AI-generated AVE primitive campaign, lots of claimed receipts | **Other SoC/build; low-medium confidence** |
| 7 | `wiyw/jb-research` | iPhone17,3 VM, iOS 27.0.1 vs 27.2 | Diff tooling, Cinder27 PoC validation, public 112477 panic retraction | **VM/other device**, strong process/negative evidence |
| 8 | `Arch087146/...patch-analysis` | iPhone19,2/T8160, A20 Pro, 27.0.1 vs 27.2 | SPTM/TXM/kernel diff; untrusted MIE-bypass surface claim | **Other SoC**, conceptual SPTM value |
| 9 | `Mac-XK/iOS27-Kernel-Primitives` | iPhone 11+ (A13+), untested | Untested AVE/IOSurface/spec/ANE PoCs | **Untested** |
| 10 | `murk-sus/natsuk1` + `F1OOB-PoC` | iPhone14,7/T8110, A15, 27.2 | IOSurface 32-bit size wrap accepted, GPU-local OOB only | **Wrong SoC**, no KRW |
| 11 | `ramonburf/Tims-Cooked` + `RussPalms` fork | iPhone 13 Pro / 17 Pro, 27.0.1 | Harness, probe suite; fork stale-write claim retracted as fd reuse | **Not target**, no KRW |
| 12 | `reyyanbereka.../sptm-dart-diff`, `IvanIVGrozny/...` | T8110/T8150, not target | SPTM static diffs; no device exploit | **Conceptual SPTM** |
| 13 | `lqvp/cider27_fixed` | iPhone19,7/T8160, A20 Pro | 58-module Cinder27; 112705 DoS, 112507 reachability negative | **Wrong SoC**, research tooling |
| 14 | `SKVLENT/iOS27-Research-Exploits` | iPhone 17 Pro, A19 Pro, 27.0.1 | AVE, CoreGraphics, brotli probes; no KRW | **Wrong SoC**, useful primitive limits |
| 15 | `Kimi-2011/ios27-iosurface-uaf` | iPhone17 Pro Max, A19 Pro, 27.0.1 | 112477 harness; panic attribution later retracted per wiyw | **Wrong SoC**, low confidence |
| 16 | `remontsuri/ios27-surface-audit` | iPhone14, A15, 27.0.1 | Surface audit; selector-17 DoS only; AVE arrays rejected; wants 24A446↔24B156 diff | **Wrong SoC**, useful negative |
| 17 | `jaycetheog081-ux/ios27-sbx-chain` | theoretical 27.0–27.2.1 | Advisory-derived sandbox-escape chain plan; no exploit | **Speculative**, no PoC |
| 18 | `liyansum/KRWProbe` | iPhone14 Pro/T8120, 27.0.1 | Multi-probe harness, no confirmed KRW | **Wrong SoC** |
| 19 | `Rust505/CVE-2026-112477` | iOS 27.0.x | Public 112477 selectors 17/18 sequence; no stale read on iOS 27.0.x | **Negative for 112477 on 27.0.x** |
| 20 | `zkennedy137/ave-ntl-oob` | iPhone16e, A18, 27.0.1 | AVE loop-sink crash and writing past array; no value/read control | **Same bug family, other SoC** |

---

## E-01 — flyingsquirrel0419/ios27-surface-audit

- **Project/vuln:** Full sandbox-reachable IOKit surface audit of iOS 27.2 (24B119) on iPhone 15 Pro (iPhone16,1, A17 Pro/T8122); includes CVE-2026-112477 public PoC debunk and IOMobileFramebuffer local DoS (F-1). `[REPOSITORY]`
- **Author:** flyingsquirrel0419.
- **URL:** https://github.com/flyingsquirrel0419/ios27-surface-audit
- **Dates:** audit window 2026-11-15→22; latest commit 2026-11-22 (`9d6728b`).
- **Affected versions/SoCs:** iPhone 15 Pro `iPhone16,1` A17 Pro/T8122, **iOS 27.2** (24B119); kernelcache 27.2.1 (24B156) comparison; no exact iPhone16,2 run.
- **Subsystem:** IOSurfaceRoot 60 selectors, AGXAccelerator/IOGPU, IOMobileFramebuffer DCP 189 selectors, AppleJPEGDriver, 66 kexts/115 dispatch tables/1,506 handlers.
- **Demonstrated capability:** Negative LPE/leak result for all audited surfaces; all deep paths gated. Finding F-1: sandboxed app can panic kernel via IOMobileFramebuffer selector with output size 0 (`allocate_buffer ... size 0 align 4000 failed` at `MemDescRelay.cpp:202`; defensive panic, local DoS only). It reports the public 112477 sel-17 “dup” PoC is normal re-registration (`0xE00002C9` = `kIOReturnStillOpen`), not UAF, on 27.2; 400 raced registrations showed no UAF. No info leak or LPE. `[REPOSITORY]`
- **PoC existence:** diagnostic app source under `app/`, tools; no exploit payload. F-1 not reported to Apple at publication.
- **Device evidence:** author-run on owned iPhone 15 Pro/A17 Pro/27.2; two panic logs analyzed; not our receipt.
- **Patch state:** 27.2 is fixed for 112477 and many 27.0.1 bugs; F-1 reportedly unpatched in 27.2/27.2.1. 27.2↔27.2.1 diff: both kernelcaches 73,351,168 bytes, 1,920 changed bytes/129 regions, all metadata, zero code changes.
- **Relevance to 0x1Break:** **High-adjacent.** Same SoC family T8122 and A17 Pro protections (PAC/SPTM/TXM on; MIE/EMTE not available), but a different model and a fixed build. Strong evidence that 27.2’s public surface lacks an easy sandbox→kernel bug. Does **not** prove 27.0.1 has no bug (pre-27.2 bugs were fixed in 27.2).
- **Confidence:** audit methodology and negative result **MEDIUM-HIGH** (single author, thorough code/logs); T8122 similarity **HIGH**; 27.0.1 conclusion **LOW** (different build); 27.2↔27.2.1 no-code-change **HIGH** (corroborated by our local diff and wiyw).
- **Open questions:** whether any 27.2-fixed bug is reachable on 27.0.1 A17 Pro (this audit cannot test that); whether the IOMFB size-0 DoS can be turned into anything more than reboot; whether AGX encryption/command-queue findings generalize to 27.0.1.

---

## E-02 — Neural-type/kexproofv5 and kexproofv4

- **Project/vuln:** KexProofV5 (v5.0.176) “clean iOS 27.0.1 surface audit and boundary telemetry rig”; KexProofV4 re-audit rig. `[REPOSITORY]`
- **Author:** ENI / LO (`com.stealth.kexproofv5`).
- **URL:** https://github.com/Neural-type/kexproofv5 ; https://github.com/Neural-type/kexproofv4
- **Dates:** reports 2026-12-06→10; latest commit 2026-12-10 (`33e3751`).
- **Affected versions/SoCs:** **iPhone 15 Pro `iPhone16,1` (A17 Pro/T8122)**, iOS 27.0.1 24A446, xnu-13432.2.10~2/RELEASE_ARM64_T8122; also analyses 27.3 beta diffs.
- **Subsystem:** IOSurfaceRoot, IOMobileFramebuffer, AGX/IOGPU, AppleM2ScalerCSCDriver, AppleAVE2/AVD, H11ANE/H16ANE, XPC services (`revisiond`, containermanagerd, mediaplaybackd, etc.), VM/Mach.
- **Demonstrated capability:** 176 reports of progressive probes, 174 report files; live reachability map from `uid=501`/container sandbox; e.g., IOSurface/M2Scaler/JPEG open, AVE service opens but only through allowed paths, AVE async completion tests; `IOGPU` command queues and submit reachable; `IOMobileFramebuffer` main display/Swap reachable; `revisiond` symlink replacement and XPC interactions. **Explicitly: Stage 0/1 complete, Stage 2 ~50%, Stage 3 KRW 0% (not started), gated on a reproducible corruption/arbitrary-write primitive.** No KASLR/KRW claim. `[REPOSITORY]`
- **PoC existence:** diagnostic app Xcode project/source, reports, unsigned IPAs? repo includes source/Makefile; no weaponized exploit.
- **Device evidence:** author-reported on iPhone 15 Pro/A17 Pro/T8122 27.0.1; not exact iPhone16,2 but same SoC class and build.
- **Patch state:** target 27.0.1; also compares 27.2/27.3 beta diffs; tests for active candidates across versions.
- **Relevance to 0x1Break:** **High-adjacent.** Best public map of sandbox-reachable surfaces on A17 Pro/T8122 27.0.1. Its negative results (no KRW) and techniques (probe hygiene, live logs, syscall snapshots) are directly useful. Some probes (IOMFB, AVE, M2Scaler, IOMedia/IOGPU) can inform our local work, but all findings are author-reported and some are raw telemetry.
- **Confidence:** methodology/negative KRW status **MEDIUM-HIGH**; exact device results not independently reproduced; cross-model transfer to iPhone16,2 **HIGH** structurally (same SoC family/build) but exact behavior may differ by peripherals/display.
- **Open questions:** does iPhone16,2 expose the same open IOKit set? Are any of the reachable IOMFB/IOGPU/Scaler paths corruptible? KexProofV5 has not found any KASLR/read/write as of v5.0.176.

---

## E-03 — toamcuatien/ios27-a17pro probes (direct iPhone16,2 tooling)

- **Project/vuln:** Three direct-target repos: `toamcuatien/ios27-a17pro-israce` (Kimi-2011 IOSurface notify UAF harness + Tims-Cooked P2 stale-node oracle for iPhone16,2), `toamcuatien/ios27-a17pro-f1probe` (tests IOSurface multi-slice 32-bit size-wrap / F1 bug on A17 Pro), `toamcuatien/ios27-a17pro-f1oob-poc` (F1 wrap → GPU cross-object OOB write, documented on iPhone14,7/T8110 27.2). `[REPOSITORY]`
- **Author:** toamcuatien.
- **URL:** https://github.com/toamcuatien/ios27-a17pro-israce ; https://github.com/toamcuatien/ios27-a17pro-f1probe ; https://github.com/toamcuatien/ios27-a17pro-f1oob-poc
- **Dates:** commits 2026-12-17.
- **Affected versions/SoCs:** explicitly iPhone 15 Pro Max `iPhone16,2`/A17 Pro, iOS 27.0.1 24A446 for `israce`/`f1probe`; F1OOB PoC evidence is from iPhone14,7/T8110 (A15) 27.2/24B115, though README says F1 code identical in 27.0.1–27.3.
- **Subsystem:** IOSurfaceRoot selector 17/18 UAF; IOSurfaceSliceCount 32-bit wrap; AGX/IOGPU Metal GPU VA; AVE/multi-slice.
- **Demonstrated capability:** harnesses only; no posted result logs or panics. `f1probe` expects to test whether IOSurfaceCreate accepts a 4 GiB+64 KiB logical size with 64 KiB alloc on A17 Pro; F1OOB README claims cross-object GPU-only write confirmed on A15, not kernel R/W; no result file in repo for A17 Pro. `israce` README reports Kimi’s 4/4 panic on iPhone17 Pro Max but says A17 Pro without MTE may not panic; asks users to send logs. `[REPOSITORY]`
- **PoC existence:** unsigned IPA build scripts and source; test harnesses.
- **Device evidence:** none for iPhone16,2 in repository; no reports/logs.
- **Patch state:** 27.0.1 target; IOSurface F1 wrap reportedly unfixed across 27.2/27.2.1/27.3b per `f1probe` README (author claim, not Apple advisory). F1 bug is not a known CVE in our parsed advisories; treat as unverified.
- **Relevance to 0x1Break:** **High for exact-target experimental work** only if someone runs the probes and reports logs. The ISRace harness adds an independent oracle to our IOSurface work; the F1 probe tests a different IOSurface geometry bug on target. F1OOB is GPU-local, not kernel.
- **Confidence:** repo content **HIGH** (reviewed); any target result **UNKNOWN**; F1 wrap bug existence on target **LOW/MEDIUM** (author static disassembly, not validated).
- **Open questions:** does IOSurfaceCreate accept F1 geometry on iPhone16,2/27.0.1? Does F1 cause GPU-local cross-object write or kernel memory corruption? Does israce produce a stale-node oracle/panic on A17 Pro? We should not run these blind on primary device; analyze first.

---

## E-04 — lixue1228321-cmyk/AstraSaw-iOS27 and iOS-Exploitation (reposted archive; identity mismatch)

- **Project/vuln:** AstraSaw, self-described full chain Stages 0–5 (recon, sandbox escape, KASLR, race, kread/kwrite, post-exploit); targets 112477, 112474, 112706, dark-sword IPC UAF, etc. Wrapper repos `surface-saw` (duplicate README/zip) and `iOS-Exploitation` (iPadOS 27.0.1 logs). `[REPOSITORY]`
- **Author:** GitHub uploader `lixue1228321-cmyk`; original project author/ownership unclear; internal logs show `AstraSaw` target tuned for A17 Pro. No verified original author credit.
- **URL:** https://github.com/lixue1228321-cmyk/AstraSaw-iOS27 ; https://github.com/lixue1228321-cmyk/surface-saw ; https://github.com/lixue1228321-cmyk/iOS-Exploitation
- **Dates:** commands 2026-11-15→21; wrapper commit 2026-11-23; iOS-Exploitation commit 2026-11-27.
- **Affected versions/SoCs:** wrapper says iPhone 15 Pro Max/A17 Pro, but actual `log.log` shows **`hw.machine: iPhone17,2`, `hw.model: D94AP`** (A18 Pro class) on iOS 27.0.1 24A446, and logs `unexpected device: iPhone17,2 / D94AP — chain is tuned for A17 Pro`. `DEAD_PATHS.md` header also says `iPhone17,2 / D94AP / A17 Pro`, which is internally inconsistent. iPadOS 27.0.1 in iOS-Exploitation; device not stated.
- **Subsystem:** IOSurfaceRoot UAF, CoreMedia fd leak, Mach/IPC UAF, GPU, AVE, SPTM, IOMFB, AppleKeyStore fuzzer, etc.
- **Demonstrated capability:** Actual log excerpt: sandbox escape via CVE-2026-112706 works; `trigger=true`, `reclaimed=false`, `kread=0`, `kwrite=0`; `DEAD_PATHS.md` says KASLR **DEAD** (previous boot leaked slide 0xcb7fc000), kREAD **DEAD**, kWRITE **PARTIAL**, IPC UAF **ACTIVE** (confused port but `iin_object` encrypted); “GROOM RECLAIM CONFIRMED — exploit path viable” appears in another log but contradicts summary `kread=0 kwrite=0`; log claimed “tag-matched orphans: 1” without evidence of usable primitive. No jailbreak/root achieved. `[REPOSITORY]`
- **PoC existence:** archive includes `AstraSaw.ipa` and source; **do not run**; we only statically reviewed text/logs.
- **Device evidence:** self-reported logs; actual hardware identity contradicts README; no exact target evidence.
- **Patch state:** 27.0.1; bug fixes in 27.2 (112706, 112477, 112474, etc.) would break chain; no 27.2 runs.
- **Relevance to 0x1Break:** **Low as target evidence**, **medium as a catalogue of dead ends** (very long DEAD_PATHS.md with 85+ tried routes, though some claims are confused/unreliable). It is not a working KRW chain.
- **Confidence:** actual run device/identity mismatch **HIGH**; no demonstrated KRW **HIGH**; internal claims about tag-matched orphans/groom reclaim **LOW** (contradictory, uncorroborated); ownership **LOW**.
- **Open questions:** who authored AstraSaw; whether its “tag-matched orphan” log is real and what it means; does any portion reproduce on true iPhone16,2/27.0.1; is the logged `iPhone17,2` hardware an intentional re-target or an error?

---

## E-05 — AzozzALFiras/iOS-Research

- **Project/vuln:** Large iOS 27.0.1 research tree: SPTM, TXM, Exclaves, GPU, IOKit fuzzing, media parsers, smartio-analysis; claims kread via 112477 + `vm_remap` + `CopyAllValues`, and SmartIO/SilentIO DMA post-KRW. `[REPOSITORY]`
- **Author:** AzozzALFiras.
- **URL:** https://github.com/AzozzALFiras/iOS-Research
- **Dates:** latest commit 2026-12-08 (`476c91a`); kread docs stated 2026-12-04.
- **Affected versions/SoCs:** Root README says primary `iPhone 17,2` (A18 Pro-class per README; subdocuments say iPhone 17,2 / A17 Pro, D94AP). Neither is `iPhone16,2`/D84AP; contradictions unresolved.
- **Subsystem:** SPTM/TXM/Exclaves, IOKit, IOSurface, AVE, media parsers, GPU, SmartIO coprocessor.
- **Demonstrated capability:** claims UAF → kread values at inner+0x098/+0x058, four trigger variants 100%, panic=1, AstraSaw v5.3; SmartIO firmware plain arm64, SPTM bypass tag statistics 0/27232; kwrite blocked by IGMP UAF CVE-65350 (8/8). **All unverified single-author self-reported.** kread 112477 claim is contradicted by flyingsquirrel’s 27.2 debunk and by AstraSaw/Azozz-like logs showing kread=0; `DEAD_PATHS` from AstraSaw also says kread dead. No independent replication found.
- **PoC existence:** repository docs/scripts, no independently verified weaponized kread code found in our review.
- **Device evidence:** single-author; wrong/mixed SoC; no target receipt.
- **Patch state:** 27.0.1 target; 112477 fixed 27.2; SmartIO/SilentIO claims not tied to a published Apple advisory.
- **Relevance to 0x1Break:** **Low as validated evidence**, **medium as a hypothesis catalogue** (especially SPTM/Exclaves/SmartIO topology notes), but dangerous to rely on. Treat all claims as unverified until reproduced on exact target.
- **Confidence:** device identity accuracy **LOW** (contradictions); kread/SmartIO claims **LOW**; repo technical notes existence **HIGH**.
- **Open questions:** exact device for each report; whether kread is an artifact or real; whether SmartIO DMA claim can be tested safely; relation to AstraSaw (text/style overlap, same wrong board claim).

---

## E-06 — Ping-2o/duper-cves and Ping-2o/panicIDK

- **Project/vuln:** `duper-cves`: AI-generated iOS 27.0 RC→27.2 CVE sweep, 82/~161 lines receipted, ~45 proven; claims 112705 8 panics, 27.2 NTL bounds; 112688, 112515, 113910, 112477, wave of UAFs. `panicIDK`: “THE KERNEL-WRITE PRIMITIVE (AppleAVE2 913.43, iOS 27.0 RC 24A435)” with claimed 3-loop write geometry, device receipts, ladder N=16463/16464/16465. `[REPOSITORY]`
- **Author:** Ping-2o (repo itself flags **AI-generated**; “EXPECT SLOP” for related collection). `panicIDK` notice says AI-generated security research.
- **URL:** https://github.com/Ping-2o/duper-cves ; https://github.com/Ping-2o/panicIDK ; https://github.com/Ping-2o/CVE-2026-112611-cg-shading
- **Dates:** `panicIDK` commit 2026-10-27; `duper-cves` latest 2026-12-16; all based on iOS 27.0 RC 24A435 or other devices, not 27.0.1 exact target.
- **Affected versions/SoCs:** README says iOS 27.0 RC 24A435; device not clearly listed in `panicIDK` (possibly iPhone 17 series/A18). `duper-cves` references iPhone17,5 (A18) / iOS 27.0 RC→27.2. Not iPhone16,2/27.0.1.
- **Subsystem:** AppleAVE2, CoreGraphics PDF, CoreMedia, IOHIDFamily, XNU IPC, etc.
- **Demonstrated capability:** many claimed device receipts in logs; `panicIDK` claims AVE 3-loop write, exact ±1-slot write, full/partial u64 forge, and staged weaponization paths, but **no achieved KASLR, controlled read, or arbitrary write**. Its own limits section says no pointer forging for code pointers, no value richness, no collateral skip, no output from armed session. `CVE-2026-112611` repo claims deterministic on-device CoreGraphics crash on unpatched 27.0; crash oracle only. `[REPOSITORY]`
- **PoC existence:** repositories include PoC generators, harnesses, claimed receipts; `panicIDK.c`, `ds_kernel_write_min.c` present. Not independently reproduced.
- **Device evidence:** author-reported, AI-generated artifacts; multiple inconsistencies possible; not target.
- **Patch state:** 27.0 RC vs 27.2 checks; 27.0.1 likely shares pre-fix bugs but exact behavior may differ.
- **Relevance to 0x1Break:** **Medium as hypothesis source for AVE geometry** (±1-slot ladder, loop bases, vps_extension gate), **low as evidence**. Its claimed description of a one-slot partial write is worth checking against our 27.0.1 disassembly/device behavior, but not trusting.
- **Confidence:** low for nearly all device/exploit claims; medium for CVE mapping ideas; high that it is not independently verified and may be wrong.
- **Open questions:** does N=16464/16465 produce the claimed partial overwrite on actual 27.0.1/iPhone16,2? Are the three loops and bases accurate? Can the teardown sink be held armed? Does AI-generated methodology invalidate specific claims?

---

## E-07 — wiyw/jb-research (VM diff/tooling; retraction of 112477 panic)

- **Project/vuln:** iOS 27.0.1 (24A446) vs 27.2 (24B119) firmware diff/tooling on iPhone17,3 (vresearch101 virtual device), Cinder27 PoC validation. `[REPOSITORY]`
- **Author:** wiyw.
- **URL:** https://github.com/wiyw/jb-research
- **Dates:** latest commit 2026-12-09/10 (`45ffd75`).
- **Affected versions/SoCs:** iPhone17,3 virtual device, iOS 27.0.1 and 27.2; not iPhone16,2. Reference source list also points to many other repos (Rust505, sparticle62ops, etc.).
- **Subsystem:** dyld shared cache, CoreGraphics/ImageIO, AppIntents, CoreMedia, Cinder27 modules, IOSurface/CVE-2026-112477.
- **Demonstrated capability:** reproducible `ipsw diff` workflow (filesystem +78/−18/2006 updated, etc.; kernel versions 27.0.1 13432.2.10~2 vs 27.2 13432.42.3~28); Cinder27 sweep 52/58 modules; **CVE-2026-112611** in-process crash on VM; **CVE-2026-112688** false positive fixed; **CVE-2026-112621** in-process crash on VM; AVE NTL >7 refused by userland (`-12900`) on this VM/device; **112477 panic** observed once with Kimi harness but upstream later retracted panic attribution due shared bundle ID; 112507 request table never armed; 112706/113910 probes etc. No kernel R/W. `[REPOSITORY]`
- **PoC existence:** analysis scripts, docs; no exploit payload.
- **Device evidence:** VM logs/receipts; not physical target.
- **Patch state:** focuses on 27.0.1→27.2 diff; highlights fixed bugs and partial coverage.
- **Relevance to 0x1Break:** **Medium-high for methodology and negative/retraction evidence**; not exact target. Its 112477 retraction is important because it contradicts overconfident claims in other repos. Its AVE NTL clamp at >7 on iPhone17,3 is an unexplained discrepancy with our iPhone16,2 and others.
- **Confidence:** VM results **MEDIUM-HIGH**; cross-device generalization **LOW**; retraction report **MEDIUM** (secondary summary in repo docs; original Kimi repo changes not fully audited).
- **Open questions:** why its VM clamps AVE NTL >7 while physical target/others accept large counts; whether its “public 112477 PoC” is the same sequence as Rust505/Kimi; whether iPhone17,3 virtual hardware lacks AVE acceleration.

---

## E-08 — Arch087146/iOS-27.0.1-27.2-jailbreak-patch-analysis

- **Project/vuln:** Binary patch analysis of iOS 27.0.1 vs 27.2 on **iPhone19,2 (`v63ap`, T8160)**, focused on “MIE bypass surface is SPTM”, SPTM/TXM/iBoot/kernel diffs and MIE implications. `[REPOSITORY]`
- **Author:** Arch087146.
- **URL:** https://github.com/Arch087146/iOS-27.0.1-27.2-jailbreak-patch-analysis
- **Dates:** latest commit 2026-11-04 (`df50273`); PDF `Calif-iOS-27.2-Patch-Analysis.pdf`.
- **Affected versions/SoCs:** iPhone19,2/T8160 (A20 Pro class), not A17 Pro; iOS 27.0.1 vs 27.2.
- **Subsystem:** SPTM, TXM, kernelcache, kext strings, bootloader; 304 kexts diff.
- **Demonstrated capability:** static diff report; claims 27.2 adds IOMMU/DART page-table refcount parity (`iommu_read_refcnt` vs `read_refcnt`), GMMU TLB-invalidation verification, hibernation handoff page-count bound; SPTM payload grows 1,261,600→1,327,136 bytes; MIE bypass surface on A20 Pro is SPTM. Analysis only, no exploit code, no decryption keys, cryptex DMGs encrypted. `[REPOSITORY]`
- **PoC existence:** none; static analysis/tooling.
- **Device evidence:** none; binary diff only.
- **Patch state:** compares 27.0.1 to 27.2 on A20 Pro.
- **Relevance to 0x1Break:** **Low-medium**: wrong SoC (A20 Pro/T8160) and MIE is absent on A17 Pro, but its SPTM hardening/IOMMU refcount findings are useful hypotheses for what Apple fixed in 27.2 broadly; do not transfer to T8122 without checking.
- **Confidence:** static diff existence **HIGH**; interpretation/MIE relevance to target **LOW**.
- **Open questions:** which changes are T8160-specific vs generic SPTM? Does iPhone16,2/T8122 27.2 have the same IOMMU/refcount/TLBI checks or different code paths?

---

## E-09 — Mac-XK/iOS27-Kernel-Primitives (untested PoCs)

- **Project/vuln:** Collection of iOS 27.0–27.1 kernel memory corruption PoCs: AVE OOB, IOSurface race, kernel `spec_vnops` revoke race, ANE OOB. `[REPOSITORY]`
- **Author:** Mac-XK.
- **URL:** https://github.com/Mac-XK/iOS27-Kernel-Primitives (not to be confused with `Mac-XK/ios27-jb-kit`)
- **Dates:** latest commit 2026-11-11 (`1f0b058`); README says PoCs untested on real device.
- **Affected versions/SoCs:** iOS 27.0/27.0.1/27.1, A13+ (ANE requires H16+); no exact target evidence.
- **Subsystem:** AppleAVE2, IOSurface, spec_vnops, AppleH16ANE.
- **Demonstrated capability:** code written but **not device-tested**. README claims AVE entry validation/bounds confirmed statically, IOSurface selectors 17/18 race, spec revoke race, ANE descriptor index OOB; requires testers and says AVE service open in sandbox is a key unknown. No results.
- **PoC existence:** PoC source (`poc/ave_oob`, `poc/iosurface_race`, `poc/spec_race`, `poc/ane_oob`).
- **Device evidence:** none.
- **Patch state:** bugs fixed 27.2; targets pre-27.2.
- **Relevance:** **Medium as static hypothesis/PoC seeds**, not evidence.
- **Confidence:** untested status **HIGH**; technical claims **LOW/MEDIUM**.
- **Open questions:** device test results once available; whether AVE service open is blocked by MACF/entitlement.

---

## E-10 — murk-sus/natsuk1 and murk-sus/F1OOB-PoC

- **Project/vuln:** IOSurface 32-bit size wrap (F1 bug) allowing 4 GiB+64 KiB declared plane geometry for a 64 KiB allocation; GPU-local OOB write across Metal buffers; `natsuk1` experiments with AGX reconnect. `[REPOSITORY]`
- **Author:** murk-sus.
- **URL:** https://github.com/murk-sus/natsuk1 ; https://github.com/murk-sus/F1OOB-PoC
- **Dates:** latest commits 2026-11-30 (`36f2383`) and 2026-11-07.
- **Affected versions/SoCs:** iPhone14,7 / T8110 A15, iOS 27.2 (24B115); not iPhone16,2. `toamcuatien/f1oob-poc` repeats the same F1 primitive for iPhone14,7 and claims code path identical in 27.0.1/27.2/27.2.1/27.3.
- **Subsystem:** IOSurface plane size / slice count, AGX/IOGPU GPU page tables, Metal `newBufferWithBytesNoCopy`.
- **Demonstrated capability:** F1 create passes check with 64 KiB alloc; GPU cross-object write within app’s GPU context (confirmed on A15/27.2 per toamcuatien evidence), not kernel read/write; AGX/selector 8/Accelerator paths inert; AGX reconnect hangs on 18th open; unsigned IPAs. No kernel R/W. `[REPOSITORY]`
- **PoC existence:** PoC/app source and unsigned IPA.
- **Device evidence:** author-reported A15/iPhone14,7; no target result.
- **Patch state:** reportedly not fixed in 27.3 betas; no Apple CVE mapping identified; treat as unverified zero-day-ish IOSurface logic bug.
- **Relevance:** **Low-medium for target**: F1 affects IOSurface and might exist on A17 Pro, but public capability is GPU-local only and does not bypass SPTM/PAC. Could combine with GPU/TTBAT or kernel mapping bug, unknown.
- **Confidence:** A15 result **MEDIUM** (multiple repos including toamcuatien evidence); target applicability **UNKNOWN**; kernel exploitability **LOW**.
- **Open questions:** does F1 create accept on iPhone16,2/27.0.1 (see E-03 f1probe)? Can GPU-local OOB reach kernel memory on A17 Pro or is it DART-confined? Is the slice-wrap bug eventually fixed in 27.3/27.4?

---

## E-11 — ramonburf/Tims-Cooked and RussPalms/Tims-Cooked_dev (fork erratum)

- **Project/vuln:** Broad iOS 27.0.1 IOSurface/kernel surface exploitation harness/lab; fork claims CVE-2026-112514 socket-buffer UAF race won with 20 stale writes. `[REPOSITORY]`
- **Author:** ramonburf; fork by RussPalms.
- **URL:** https://github.com/ramonburf/Tims-Cooked ; https://github.com/RussPalms/Tims-Cooked_dev
- **Dates:** latest commits 2026-12-05 (`fea2b71`), fork 2026-11-14 (`cc0c569`).
- **Affected versions/SoCs:** iPhone 13 Pro/17 Pro per repo description; our prior notes say device probe batch 2026-11-25 userland self-memory + one ANE service open; not target.
- **Subsystem:** IOSurface, sockets/UAF, ANE, AVE, IOKit; userspace harness.
- **Demonstrated capability:** v0.6 harness, no R/W; remontsuri says CVE-112706 read-only 2 dirs/5 fds/24,656 bytes; fork’s 20 stale-write claim retracted by upstream as ordinary file-descriptor reuse (socket fd reuse erratum). No conversion/reclamation. `[REPOSITORY]`
- **PoC existence:** harness code/IPA; no kernel exploit.
- **Device evidence:** author-reported; upstream corrected fork claim.
- **Patch state:** 27.0.1 research.
- **Relevance:** **Low-medium**: valuable errata example for avoiding false UAF signals; no KRW.
- **Confidence:** erratum **HIGH** (per our earlier repo review); fork claim **LOW**.
- **Open questions:** does any path other than fd reuse show real corruption? (currently no.)

---

## E-12 — lqvp/cider27_fixed and Cinder27

- **Project/vuln:** Cinder27: 57 modules / 34 CVE folders, unsigned IPA, iOS 27.0.1 research/test harness; modules include 112705, 112507, 112477, 112706, 112611, 112688, etc. `[REPOSITORY]`
- **Author:** lqvp (snapshot 2026-11-06); upstream Cinder27 research/mirrors referenced in wiyw.
- **URL:** https://github.com/lqvp/cider27_fixed
- **Dates:** commit 2026-11-06 (`a4565d4`).
- **Affected versions/SoCs:** iPhone19,7 / T8160 A20 Pro class; also tested on iPhone17,3 VM and other devices in wiyw.
- **Subsystem:** wide CVE coverage (AVE, IOSurface, Kernel, CoreGraphics, CoreMedia, Audio, ImageIO, ANE, etc.).
- **Demonstrated capability:** modules are trigger/harness probes; Cinder27 notes **112705 DoS**, 112507 reachability retracted (`mach_port_request_notification` -300, 0/12,288 armed), 27.2 fixes; 112507 no name reuse; no KRW. It calls AVE 112705 alone DoS-only; this is a hypothesis to compare with our local path.
- **PoC existence:** module source and unsigned IPA; multiple CVE folders.
- **Device evidence:** author/wiyw VM tests; not target.
- **Patch state:** 27.0.1.
- **Relevance:** **Medium as a broad harness/catalogue**; not evidence of KRW; wrong SoC; its “AVE 112705 DoS-only” claim contrasts with Ping-2o’s claimed one-dword write, but our own work already shows fixed-offset writes/panics.
- **Confidence:** module count/coverage **MEDIUM**; DoS-only claim **LOW/MEDIUM** (does not prove no controlled neighbor write on another SoC); no KRW **HIGH**.
- **Open questions:** can its AVE or IOSurface modules be adapted to iPhone16,2/27.0.1? Does the 112705 module reach the loop or only teardown? Compare its test device/userland clamp behavior.

---

## E-13 — SKVLENT/iOS27-Research-Exploits

- **Project/vuln:** Several device-tested PoCs for selected 27.0.1 bugs: AVE NTL last accepted count 20066/20067 write dword; 27.2 plugin bounds; 112688 Dolby Vision RPU OOB; 112515 IOHID caps OOB read; 113910 decmpfs; 112477 UAF; 112507/112476/112516/112517/112514/112474/84495 UAF wave; 89696/84494 ANE; 65385 IOKit event; etc. `[REPOSITORY]`
- **Author:** SKVLENT.
- **URL:** https://github.com/SKVLENT/iOS27-Research-Exploits
- **Dates:** latest commit 2026-11-30 (`36f2383`); 27.0.1 tests.
- **Affected versions/SoCs:** iPhone 17 Pro (`iPhone18,1`, A19 Pro), 27.0.1; not target.
- **Subsystem:** AppleAVE2, CoreGraphics, CoreMedia, IOHID, decmpfs, XNU IPC, ANE.
- **Demonstrated capability:** **AVE**: NTL 20067 writes one dword at `object+0x18000`, `AppleAVE2+0x11C08C`, x9=20066, w24=1, deterministic panic; last accepted NTL 20066; no controlled write. 27.2 plugin rejects NTL outside 1..7. CoreGraphics ShadingType5 OOB write no code exec. Brotli 111497 probe device MTE crash, no public full chain; 113910 no kptrs; 112706 read; etc. `[REPOSITORY]`
- **PoC existence:** crash/harness PoCs; no KRW.
- **Device evidence:** author-reported on A19 Pro; not independently replicated.
- **Patch state:** 27.0.1; bugs fixed 27.2 (brotli in 27.2.1).
- **Relevance:** **Medium-high for AVE/KRW hypothesis**, despite wrong SoC; its one-dword loop-sink result matches zkennedy on A18 and informs our target. No KRW.
- **Confidence:** AVE device reports **MEDIUM-HIGH** (specific addresses/values); other CVE claims **MEDIUM**; no KRW **HIGH**.
- **Open questions:** exact threshold differences across iPhone16,2 (our N=16463 teardown vs their N=20067 loop); whether 20067 write can land on a controllable neighboring object on target; whether any 27.2 fix is backported differently on A17.

---

## E-14 — Kimi-2011/ios27-iosurface-uaf

- **Project/vuln:** CVE-2026-112477 IOSurfaceRoot UAF harness; selector 17 async + lock threads + close/release. `[REPOSITORY]`
- **Author:** Kimi-2011.
- **URL:** https://github.com/Kimi-2011/ios27-iosurface-uaf
- **Dates:** latest commit 2026-10-17 (`82d802e`) per earlier clone; earlier checkpoint.
- **Affected versions/SoCs:** iPhone 17 Pro Max (`iPhone18,2`), A19 Pro, iOS 27.0.1 (author-reported); not target.
- **Subsystem:** IOSurfaceRoot notify list/UAF.
- **Demonstrated capability:** claims 4/4 kernel panic at `0xa346324 ldr x0,[x22,#0x58]`→`ldr x0,[x0,#0xd8]` tag mismatch, requires async selector 17 + `IOServiceClose` before `CFRelease`; 27.2 fix flag `+0xf1`; no R/W. **However**, wiyw reports upstream retracted panic attribution because another harness shared the bundle ID and no single-in-process sequence demonstrated planting the stale node. Our own prior target work saw no stale node. `[REPOSITORY]` `[EXTERNAL]`
- **PoC existence:** harness source; panic logs? retracted attribution.
- **Device evidence:** author-reported A19 Pro; contested/retracted.
- **Patch state:** fixed 27.2.
- **Relevance:** **Medium as 112477 trigger research**, **low confidence** after retraction.
- **Confidence:** retraction fact **MEDIUM** (wiyw summary); original 4/4 panic **LOW-MEDIUM**; no KRW **HIGH**.
- **Open questions:** was the original panic due to another harness? What exact single-process sequence plants stale node? Does selector 17 atomic/async state differ on A17?

---

## E-15 — remontsuri/ios27-surface-audit

- **Project/vuln:** Surface audit on iPhone 14/A15, iOS 27.0.1 (24A446). `[REPOSITORY]`
- **Author:** remontsuri.
- **URL:** https://github.com/remontsuri/ios27-surface-audit (and fork `flyingsquirrel0419/ios27-surface-audit` later debunked 112477 on 27.2)
- **Dates:** latest commit 2026-11-10 (`add1862`).
- **Affected versions/SoCs:** iPhone 14 (A15), 27.0.1; not target.
- **Subsystem:** IOSurface selector 17 notify race, AVE layer-ID arrays, TIFF planar missing check, CoreMedia fd leak; wants 24A446 vs 24B156 diff.
- **Demonstrated capability:** selector-17 notify race DoS-only (no controlled memory access); AVE layer-ID arrays rejected by userland `-12900`; NTL out-of-range panics with `x0=0x59`; TIFF planar missing check no file trigger; 112706 read-only 2 dirs/5 fds/24,656 bytes. No KRW.
- **PoC existence:** audit tools/probes.
- **Device evidence:** author-reported A15; not target.
- **Patch state:** 27.0.1.
- **Relevance:** **Medium-low**; helps negative-map IOSurface/Ave behavior, but SoC/validation flows differ.
- **Confidence:** negative results **MEDIUM**; cross-SoC transfer **LOW**.
- **Open questions:** 24A446↔24B156 diff now known: kernel unchanged, so any behavior difference is userland/config/SoC.

---

## E-16 — TOOLS, forks and other repos

### jaycetheog081-ux/ios27-sbx-chain (theoretical chain)

- **Fields:** Author jaycetheog081-ux; URL https://github.com/jaycetheog081-ux/ios27-sbx-chain ; commits 2026-12-19 (`4d11316`); target iOS 27.0–27.2.1. **Capability:** chain specification from public 27.3 advisories: sandboxed app → FaceTime daemon (CVE-2026-132466 OOB write / alternate TCC CVE-2026-132413) → AMFI (elevated privilege, CVE-2026-132369?) → kernel/PAC tail; lists 44 live escape-class CVEs on 27.0.1 vs 36 on 27.2/27.2.1. **No trigger or exploit included**; status says no public PoC for these CVEs and trigger is recovered by diffing 27.2.1→27.3 binaries. **Evidence:** advisory analysis only. **Patch state:** 27.3 fixes; target live. **Relevance:** **Medium speculative** for future sandbox escape; no working chain. **Confidence:** advisory mapping **MEDIUM**, exploitability **SPECULATIVE**. **Open questions:** are 132466/132413 actually reachable from a sandbox on 27.0.1 A17 Pro; does AMFI transition yield kernel R/W or only elevated userland; is CVE-2026-132369 in 27.3 advisory? (our focused parse did not list 132369 in 27.3; verify before relying).

### Rust505/CVE-2026-112477 (negative 112477 on 27.0.x)

- **Fields:** Author Rust505; URL https://github.com/Rust505/CVE-2026-112477 ; commit 2026-12-05; iOS 27.0.x; source comments say on iOS/macOS behavior differs: on macOS sequence gives stale-read, on iOS 27.0.x 24A437/24A446 selector 18 dereg removes entry and stale read is dead; `kread` isn't from 112477, claims limited kernel write goes through CVE-2026-112705 AVE/NTL (reference). **No kernel R/W via 112477.** **Evidence:** userland PoC/code comments; no device log in repo. **Relevance:** corroborates our negative 112477 result and undercuts Azozz claim. **Confidence:** medium (code comments only but aligns with our work). **Open questions:** exact difference between iOS 27.0.x and macOS sequence; whether pre-27.2 bug is only on teardown vs dereg.

### sparticle62ops/israce-probe

- **Fields:** Author sparticle62ops; URL https://github.com/sparticle62ops/israce-probe ; latest commit 2026-11-20 (`bd52deb`), v3.8.1; target 27.0.1; IOSurfaceRoot kernel UAF repro probe from Kimi harness; app-reachable, no private entitlements; log to Documents. wiyw reports it ran 5,711 cases on VM with no panic. **No positive result.** **Relevance:** low-medium; another negative 112477 probe. **Confidence:** author/wiyw **MEDIUM**. **Open questions:** physical device test absent.

### liyansum/KRWProbe and liyansum/probe10

- **Fields:** Author liyansum; URLs https://github.com/liyansum/KRWProbe and https://github.com/liyansum/probe10 ; latest commits 2026-12-16; **iPhone 14 Pro (iPhone15,2, T8120, A16)** on 27.0.1; multi-probe harness (AVE, IOSurface, spec, scaler crop/tile, IGMP UAF, etc.) with safe/risky queue; `probe10` decmpfs leak probe CVE-2026-132412. README explicitly “not a jailbreak or working exploit”; no KASLR/KRW confirmed. **Relevance:** low for A17 target, but probe design and negative/risk results informative. **Confidence:** no KRW **MEDIUM**; not target.

### Win-Sandbox/jbprobe-24a446

- **Fields:** Author Win-Sandbox; URL https://github.com/Win-Sandbox/jbprobe-24a446 ; commit 2026-12-12; target iPhone14,2/A15, 27.0.1; JBProbe tests ImageIO TIFF mode-4 product overflow and CoreGraphics PDF `/Index` count mismatch as decoder robustness probes; no kernel exploit, no crash evidence yet. **Relevance:** low-medium; diagnostic. **Confidence:** untested **HIGH**.

### wiyw/jb-research (already E-07)

See E-07.

### 7331/27-soon-tm

- **Fields:** Author 7331; URL https://github.com/7331/27-soon-tm ; commit 2026-11-04; iPhone18 Pro (`iPhone19,2`, A20 Pro) 27.0.1; confirms CoreMedia `CMVideoFormatDescriptionCreateFromHEVCParameterSets` accepts unbounded `parameterSetCount` (3→18,432) and negative SPS dimensions (e.g., −82×−120) with 96 fds in sweep; 27.2 adds kext-side count validation; userland validation gaps, no kernel memory corruption shown. **Relevance:** low-medium (HEVC parser attack surface and 27.2 fix context). **Confidence:** author-reported **MEDIUM**; no exploitation **HIGH**.

### Frollir/avetemporalpoc-cve-2026-112705

- **Fields:** fork/mirror of MchinaMd57764 with same commit `ace18d2` (2026-10-30); duplicate of V-01; A19 Pro device panic logs. Not independent.

### Xplo8E/CVE-2026-112621-oob-write-poc

- **Fields:** Author Xplo8E; URL https://github.com/Xplo8E/CVE-2026-112621-oob-write-poc ; commit 2026-10-29; generator and WebKit delivery pages for LinkPresentation HEIC OOB write; no device crash logs in repo. **Relevance:** low (userland). **Confidence:** advisory fix **HIGH**, exploitability **LOW**.

### 3j27/jsToWasm-CVE-2026-86974-partial-register-control

See V-08. `[REPOSITORY]` author 3j27; commit 2026-12-07; partial register control only; iOS 27.0.1 exact target? README says vulnerable consumer release iOS 27.0.1, device not specified.

### MchinaMd57764/CVE-2026-112706-CoreMedia-fd-leak

See V-04; public sandbox fd leak PoC; userland only.

### MchinaMd57764/AVETemporalPoC / Lak453/CVE-2026-112705-poc / zkennedy137/ave-ntl-oob

See V-01. Public AVE crash repros; zkennedy is A18/iPhone16e and documents loop-sink at +0x11c08c; Lak453 claims iPhone18,4 iOS 26.0, 32768×16384 H.264 crash; Frollir duplicate; no KRW.

### Ping-2o/CVE-2026-112611-cg-shading

Already E-06/V-06; deterministic CG crash oracle only.

### hotd0g ecosystem / sandbox customization (not kernel)

- **hotd0g/lostfnm** — userspace sandbox escape for iOS 15.0–27.3 RC, report 2026-07-24, published 2026-12-11; reads/writes containers, Media, Library; excludes Keychain/TCC/live Health; no kernel primitive; author says Apple not fixed by publication. See V-11.
- **WQFiles (kolbicz/WQFiles)**, **Samae (Mikasa-san/Samae)**, **Swiss Knife (werpon2k16/swiss-knife v1.2, 2026-12-18)**, **TweakLab (lorepelle13/TweakLab, 1.0, 2026-11-28)**, **ChillDog**, **Filza-27**, **Minis build**, **ToneSilence**, etc. — userspace customization/file management built on hotd0g/worse_query/Airlift/blobswap/MCM; some claim iOS 27.x support; not jailbreak or KRW. `[REPOSITORY]`/API search results, not individually audited except Samae/Swiss Knife/TweakLab README. Swiss Knife lists historical engines (KFD, MacDirtyCow, DarkSword, SparseRestore, Airlift, Escape etc.) for old iOS ranges; none is a public A17 Pro/27.0.1 kernel R/W. `Airlift` in Swiss Knife supported iOS 18.0–27.0.1 but described as network/file transport, not kernel exploit. Treat claims as marketing/feature-dependent, not evidence.
- **forcequitOS/worse_query** and **bad_query**, **Erosion (jailbreakdotparty)**, **GestaltX (huami1314)** — sandbox/customization; worse_query patched in 27.3 beta 2 per press/WQ Files/AppleInsider; not kernel. `bad_query` old MCM path traversal patched 27.2 (TweakLab README). No KRW.
- **Obsid1an (kilianbalaguer)** — UI/simulation for jailbreak experience, payload “pending from calif.io”; not an exploit.
- **alfiecg24/Trigon** — historical deterministic exploit + PPL bypass CVE-2023-32434, A9–A16 iOS 13–16.5.1; `HISTORICAL_ONLY`, not iOS 27/A17.
- **dawgyg/AppleResearch** — macOS UDF/HFS write PoCs; low relevance to iOS 27.
- **lqvp/cider27_fixed**, **PalanBanana**, **iMaxTomas** — see E-12, J-06.
- **Guigui357/ios27-exploit** — Swift shellcode executor app with JIT entitlements, not kernel primitive; latest commit 2026-07-28.
- **f9czm8s4k7-star/IOS-web-exp** — WebKit behavior testing page, no exploit.
- **LuckyLivio/iOS27-Security-Research** — early static research notes on iOS 27.0; no exploit.
- **SpiwalObsessed/iOS-AI-PoC-Collection** — AI-generated CVE diff/PoC collection, explicitly “EXPECT SLOP”; no validated target KRW; useful only as keyword index.
- **xxmauro22/kcache** — README-only research project (as cloned), no artifacts.
- **BashSQ/Bad-Kernel**, **TypeHi/Corilzon**, **rett1sm/PhoenixJB**, **lorepelle13/Dopamine-demo**, **Kingexplosion707/hurr1c4ne**, **cobradagoat/CH3CKMAT3** — see JAILBREAK_PROJECTS.md.
- **califio/publications**, **pwnlambda/talks** — no iOS 27 exploit/write-up found as of 2026-12-19.
- **Arch087146** — E-08.

---

## Synthesis of experimental findings

1. **Two adjacent-A17 Pro audits (KexProofV5 on 27.0.1 and flyingsquirrel on 27.2) found no kernel R/W primitive.** They map reachable surfaces and call out hard gates; they are the best public negative evidence.
2. **AstraSaw and Azozz are unreliable for target compatibility:** actual logs/identity contradict the claimed A17 Pro hardware; AstraSaw itself logs `kread=0 kwrite=0`; Azozz claims are uncorroborated. Their long lists of dead paths are useful hypotheses, not proof.
3. **Direct-target tooling exists** (`toamcuatien`), but no results; this is an opportunity for disciplined static verification, not blind execution.
4. **The F1 IOSurface 32-bit wrap is a real-looking logic bug on A15/27.2 with public evidence for GPU-local cross-object write, not kernel R/W.** Whether it exists on A17 Pro/27.0.1 is unverified; `f1probe` is designed to test it.
5. **The AVE cluster is the best-supported exact-target kernel crash family; public work still lacks a controlled read/write, value control, or leaked pointer on the target.** New 27.3 credit CVE-2026-145426 suggests Apple fixed another AVE “write kernel memory” bug after 27.2.1, keeping AVE as the top hypothesis space.
