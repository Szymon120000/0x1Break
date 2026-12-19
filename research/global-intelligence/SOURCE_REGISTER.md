> [!WARNING]
> **THIS PROJECT DOES NOT WORK.** There is no working exploit, kernel read/write (KRW), KASLR leak, SPTM bypass, jailbreak, or usable payload in this repository. Everything here is unfinished security research, diagnostic code, and static/live evidence. Crashes and panics are not exploitation. Check `STATUS.md` for details.

# Source Register

**Sweep date:** 2026-12-19. Provenance tags used in deliverables: `[REPOSITORY]` (cloned/read source), `[DEVICE]` (our own target device receipts, primarily `all.md`), `[VM]` (virtual device results, author-reported unless local), `[EXTERNAL]` (Apple advisories, press, web pages, trackers), `[CONVERSATION]` (prior session/context), `[INFERENCE]` (analysis derived by us). Confidence labels: `HIGH`, `MEDIUM`, `LOW`, `SPECULATIVE`. Nothing in this sweep executed exploit code on a device; all device behavior from third parties is **author-reported** unless explicitly tied to our own `[DEVICE]` receipts in `all.md`/`sptm/`.

## 1. Primary Apple advisories (parsed HTML/JSON)

Saved under `/tmp/opencode/global-intel/sources/`. Counts are from our parser (`entries` = advisory rows, `unique_cves` = distinct CVE IDs across rows).

| Version | Build | URL | Saved files | Entries / unique CVEs | Notes |
|---|---|---|---|---|---|
| iOS 27 / iPadOS 27 | 24A437 | https://support.apple.com/en-us/149034 | `apple-149034.html/.txt`, `apple-27.json` | 157 / 163 | Released 2026-09-14. Credits Calif.io/pwnlambda on multiple entries. |
| iOS 27.0.1 | 24A446 | (no security-content page found) | — | 0 / 0 | Released 2026-09-28. No advisory published as of sweep. |
| iOS 27.1 | iPhone Duo only | (no security-content page found) | — | 0 / 0 | Released 2026-10-23, iPhone Duo only. |
| iOS 27.2 / iPadOS 27.2 | 24B119 | https://support.apple.com/en-us/149230 | `apple-149230.html/.txt`, `apple-27.2.json` (+ macOS 149521; Tahoe 149522; Sequoia 149523; tvOS 149524; watchOS 149525) | **174 / 206** parsed (external tracker PalanBanana reported 162; press 163 — unresolved) | Released 2026-10-26. AVE/CoreMedia/IOSurface/Kernel/WebKit/CoreGraphics wave. |
| iOS 27.2.1 / iPadOS 27.2.1 | 24B156 | https://support.apple.com/en-us/149715 | `apple-149715.html/.txt`, `apple-27.2.1.json` | 9 / 9 | Released 2026-11-09. Brotli OOB write among 9. |
| iOS 27.3 / iPadOS 27.3 | 24C69 (RC 24C65) | https://support.apple.com/en-us/150141 | `apple-150141.html/.txt`, `apple-27.3.json` | 126 / 137 | Released 2026-12-14. AVE 145426, Secure Exclaves 145396/145402/145421, PAC 113926, Logging 132508, root UAF 132409, etc. |
| iOS 26.7.2 / iPadOS 26.7.2 | (older branch) | https://support.apple.com/en-us/149227 | `apple-149227.html/.txt`, `apple-26.7.2.json` | 127 / 155 | Background/historical only. |

Note: the advisory URLs are Apple Support article IDs as saved; parse counts depend on our HTML→JSON extractor and should not be treated as Apple’s official totals (see `IOS_VERSION_PATCH_MATRIX.md` §5).

## 2. Local target artifacts and project sources (`[DEVICE]`/`[REPOSITORY]`)

| Source | Path | Use in deliverables |
|---|---|---|
| Mandatory project archive | `~/27.0.1-jb/all.md` (504 lines, §§0–28.7 before §29) | Exact-target AVE panics, IOSurface negative work, SPTM recovery/validation report, prior external claims. |
| Project handoff | `~/27.0.1-jb/README.md` | Scope, build/status, blockers. |
| IOSurface patch-diff notes | `~/27.0.1-jb/notes/iosurface_112477_patchdiff.md` | 27.2 IOSurface fix (`owner+0xf1`), target surface details. |
| SPTM static/host/device code | `~/27.0.1-jb/sptm/` (docs, evidence, host, device) | T8122 SPTM `820.0.22` vs `820.40.24` GAPF/TLBI/SmartIO analysis, validation counts, FILL list. |
| SPTM pending summary | `~/27.0.1-jb/sptm/.work/pending_analysis_summary.txt` | Static queue/bootstrap/map-init/class-init findings and open FILLs. |
| Verified SPTM inputs | `sptm/inputs/d84ap/v2701/sptm.t8122.release.bin`, `.../v2721/sptm.t8122.release.bin` (+ SmartIO, DeviceTree) | SHA-256 verified; `v2721` binary is 27.2.1 `24B156` (build stamp `SPTM-820.40.24\|2026-10-03:14:50:35`). |
| Decoded kernelcaches | `~/research/artifacts/decoded/27.2_24B119.kernelcache.decoded`, `.../27.2.1_24B156.kernelcache.decoded` and 27.0/27.0.1 artifacts | 27.2 vs 27.2.1 byte diff (1,920 bytes metadata only; `27.2_24B119_vs_27.2.1_24B156.json`). |
| Project public mirror | https://github.com/Szymon120000/0x1Break (`97674ff`, 2026-12-18) | Mirrors project v0.2.2; **own project**, not independent third-party evidence. |

## 3. Third-party Git repositories cloned and statically reviewed (70 total)

All under `/tmp/opencode/global-intel/<owner>_<repo>/`. Latest commit/date shown as cloned on 2026-12-19. “Key content” summarizes only what was actually reviewed; use the finding-specific files for fields and confidence.

| # | Repo (`owner/name`) | Latest | Date | Key content / relevance |
|---:|---|---|---|---|
| 1 | `3j27/jsToWasm-CVE-2026-86974-partial-register-control` | `5d93c10` | 2026-12-07 | JSC JS→Wasm IC PoC; partial `x9` register control only; fixed 27.2. |
| 2 | `7331/27-soon-tm` | `0ed1167` | 2026-11-04 | HEVC parameter-set count/dimension validation gaps on iPhone19,2/27.0.1; fixed 27.2. |
| 3 | `alfiecg24/Trigon` | `82d802e` | 2026-10-17 | Historical A9–A16 iOS 13–16.5.1 PPL bypass (CVE-2023-32434); HISTORICAL_ONLY. |
| 4 | `Arch087146/iOS-27.0.1-27.2-jailbreak-patch-analysis` | `df50273` | 2026-11-04 | T8160/A20 Pro static SPTM/TXM/kernel diff; post-drive analysis; no exploit. |
| 5 | `AzozzALFiras/iOS-Research` | `476c91a` | 2026-12-08 | Single-author claims (112477 kread via vm_remap, SmartIO/SilentIO, SPTM notes); device mismatch; unverified/LOW. |
| 6 | `BashSQ/Bad-Kernel` | `e7e14d8` | 2026-08-30 | A12/A13 sandbox/IOSurface/kernel RW claim; incompatible with A17. |
| 7 | `califio/publications` | `0a1c715` | 2026-10-16 | No iOS 27 exploit/write-up; OpenBSD “Big Fish” post. |
| 8 | `cobradagoat/CH3CKMAT3` | `92f9ed4` | 2026-12-14 | README-only unsupported “a14–a18 jailbreak 27.2.1” claim. |
| 9 | `dawgyg/AppleResearch` | `2e13f4a` | 2026-12-15 | macOS UDF/HFS PoCs (CVE-2026-132348 etc.); low iOS relevance. |
| 10 | `f9czm8s4k7-star/IOS-web-exp` | `6cdd293` | 2026-11-28 | Web test page; no exploit. |
| 11 | `flyingsquirrel0419/ios27-surface-audit` | `9d6728b` | 2026-11-22 | **Key**: iPhone15 Pro/T8122 27.2 surface audit; 115 tables/1,506 handlers; no LPE/leak; IOMFB local DoS; 112477 PoC debunk on 27.2; MIE/EMTE absent on A17. |
| 12 | `forcequitOS/bad_query` | `73ef6da` | 2026-08-10 | Sandbox customization path (MCM); older `partDomain` path patched 27.2. |
| 13 | `forcequitOS/worse_query` | `d1540e2` | 2026-11-08 | Sandbox/customization engine; patched 27.3 beta 2 per press/repos; not kernel. |
| 14 | `Frollir/avetemporalpoc-cve-2026-112705` | `ace18d2` | 2026-10-30 | Identical fork/mirror of MchinaMd57764 AVE PoC; not independent. |
| 15 | `Guigui357/ios27-exploit` | `2648924` | 2026-07-28 | Swift JIT shellcode executor app; not kernel primitive. |
| 16 | `huami1314/GestaltX` | `e4dd894` | 2026-12-19 | Sandbox customization; notes worse_query only ≤27.3 beta 1. |
| 17 | `iMaxTomas/ios27-jb-tracker` | `2becd08` | 2026-11-22 | Secondary tracker of 27.0.1 claims/signing; partially superseded. |
| 18 | `IvanIVGrozny/iOS27.0.1-SPTM-Research` | `84a5c7d` | 2026-10-21 | T8150 SPTM 27.2b1→b3 TLBI race fix analysis; no exploit. |
| 19 | `jailbreakdotparty/Erosion` | `e70969f` | 2026-12-18 | Sandbox/customization engine; not kernel. |
| 20 | `jaycetheog081-ux/ios27-sbx-chain` | `4d11316` | 2026-12-19 | Advisory-derived theoretical sandbox→AMFI→kernel chain spec; no trigger/PoC; cites CVE-2026-132369 (needs verification). |
| 21 | `kilianbalaguer/Obsid1an` | `ef1f138` | 2026-11-10 | UI/simulation for jailbreak experience; no exploit. |
| 22 | `Kimi-2011/ios27-iosurface-uaf` | `601f146` | 2026-11-06 | Selector-17 112477 UAF harness; later commit attributes UAF to 112477; wiyw reports upstream retraction of panic attribution. |
| 23 | `Kingexplosion707/hurr1c4ne` | `0883a86` | 2026-10-16 | Early Objective-C scaffold; TODOs only, no exploit. |
| 24 | `Lak453/CVE-2026-112705-poc` | `4e5b932` | 2026-10-30 | Crash-only AVE H.264 32768×16384 repro claimed on iPhone18,4 iOS 26.0. |
| 25 | `lixue1228321-cmyk/AstraSaw-iOS27` | `8cdec39` | 2026-11-23 | Uploaded AstraSaw archive: claimed Stages 0–5; log actually shows iPhone17,2/D94AP and kread=0/kwrite=0; identity mismatch. |
| 26 | `lixue1228321-cmyk/iOS-Exploitation` | `1dbc885` | 2026-11-27 | iPadOS 27.0.1 logs/notes wrapper; no validated KRW. |
| 27 | `lixue1228321-cmyk/surface-saw` | `7a25898` | 2026-11-23 | Duplicate AstraSaw README/archive. |
| 28 | `liyansum/KRWProbe` | `c65a289` | 2026-12-16 | `KRWProbe` multi-probe harness for iPhone14 Pro/T8120/27.0.1; no KRW. |
| 29 | `liyansum/probe10` | `956fb98` | 2026-12-16 | decmpfs leak probe (CVE-2026-132412) on T8120; no target evidence. |
| 30 | `lorepelle13/Dopamine-demo-Sileo-demo` | `2e8b5dc` | 2026-11-28 | “DEMO ONLY” UI; no exploit. |
| 31 | `lorepelle13/TweakLab` | `1144dcb` | 2026-11-28 | MCM class-7/part-directory symlink partial sandbox escape for 27.0.1–27.2; not root/kernel. |
| 32 | `lostfnm/hotd0g` | `7419636` | 2026-12-11 | **Key**: sandbox escape iOS 15.0–27.3 RC via siriactionsd + PhotosFileProvider; containers/Media/Library R/W; no kernel, Keychain, TCC, live Health; reported to Apple 2026-07-24, unfixed at writing. |
| 33 | `lqvp/cider27_fixed` | `a4565d4` | 2026-11-06 | Cinder27/58 modules; SPTM-MIE/KERNEL-RW docs; T8160; no KRW. |
| 34 | `LuckyLivio/iOS27-Security-Research` | `5387a3f` | 2026-09-26 | Early static research notes; no exploit. |
| 35 | `Mac-XK/ios27-jb-kit` | `49ce510` | 2026-11-06 | usbliter8+Liter8 tethered kit for A12/A13 only; INCOMPATIBLE. |
| 36 | `Mac-XK/iOS27-Kernel-Primitives` | `1f0b058` | 2026-11-11 | Untested PoCs (AVE/IOSurface/spec/ANE); README says not device-validated. |
| 37 | `MchinaMd57764/AVETemporalPoC-CVE-2026-112705` | `ace18d2` | 2026-10-30 | AVE PoC source/panics; iPhone18,1/27.0.1 receipts (16462 OK/16463 panic/16464 `0x100000059`); no R/W. |
| 38 | `MchinaMd57764/CVE-2026-112706-CoreMedia-fd-leak` | `ead6cf1` | 2026-10-28 | CoreMedia bytestream XPC fd-leak PoC/writeup; userland sandbox access. |
| 39 | `Mikasa-san/Samae` | `2afc43d` | 2026-12-18 | Customization app using MCM/hotd0g/blobswap/worse_query; not jailbreak/kernel. |
| 40 | `murk-sus/F1OOB-PoC` | `8b24c5e` | 2026-11-07 | IOSurface F1 32-bit wrap GPU-local OOB PoC; A15/27.2 evidence; no kernel R/W. |
| 41 | `murk-sus/natsuk1` | `36f2383` | 2026-11-30 | AGX/IOSurface F1 experiments; iPhone14,7/T8110; no KRW. |
| 42 | `Neural-type/kexproofv4` | `51b131e` | 2026-12-06 | Predecessor audit rig; no KRW. |
| 43 | `Neural-type/kexproofv5` | `33e3751` | 2026-12-10 | **Key**: iPhone16,1/T8122/27.0.1 surface telemetry; 176 reports; reachability map; Stage 3 KRW 0%. |
| 44 | `PalanBanana/ios27-a17pro-jailbreak-tracker` | `c16b401` | 2026-11-13 | Independent tracker for iPhone 15 Pro Max/27.0.1; CVE counts differ from our parse (162 vs 174/206). |
| 45 | `Ping-2o/CVE-2026-112611-cg-shading` | `ef20b59` | 2026-10-27 | CoreGraphics shading fix-diff/PoC; crash oracle only. |
| 46 | `Ping-2o/duper-cves` | `7e819c0` | 2026-12-16 | AI-generated CVE sweep/harnesses; many claimed receipts, not independently reproduced. |
| 47 | `Ping-2o/panicIDK` | `1a7301e` | 2026-10-27 | AI-generated AVE 913.43 3-loop “write primitive” campaign on 27.0 RC; unverified/LOW. |
| 48 | `pwnlambda/talks` | `46ed3b9` | 2026-11-03 | Unrelated talk PDFs; no iOS 27 exploit/write-up. |
| 49 | `ramonburf/Tims-Cooked` | `fea2b71` | 2026-12-05 | Broad 27.0.1 surface harness; no KRW; upstream erratum on fd reuse. |
| 50 | `remontsuri/ios27-surface-audit` | `add1862` | 2026-11-10 | iPhone14/A15 27.0.1 surface audit; 112477 DoS only; AVE arrays rejected; 112706 read-only; requests 24A446↔24B156 diff. |
| 51 | `rett1sm/PhoenixJB` | `8663339` | 2026-11-20 | Beta UI only; README says exploit/bootstrap in development. |
| 52 | `reyyanbereka2010-dotcom/sptm-dart-diff` | `d6922a9` | 2026-10-21 | **Key**: T8110 SPTM/DART TOCTOU diff 27.0.1→27.2; `t8110dart_verify_bypass`, iommu refcount, TLBI, GAPF. |
| 53 | `RussPalms/Tims-Cooked_dev` | `cc0c569` | 2026-11-14 | Fork claiming 112514 20 stale writes; retracted upstream as fd reuse; unverified. |
| 54 | `Rust505/CVE-2026-112477` | `0ca8fcf` | 2026-12-05 | Public 112477 sel17/18 PoC; comments say stale read dead on iOS 27.0.x; no KASLR leak. |
| 55 | `SKVLENT/iOS27-Research-Exploits` | `327c09d` | 2026-11-28 | AVE NTL dword write at 20067 (iPhone18,1/A19 Pro); 112515/112688/brotli/etc; no KRW. |
| 56 | `sparticle62ops/israce-probe` | `bd52deb` | 2026-11-20 | Unsigned 112477 race probe; wiyw reports 5,711 cases no panic. |
| 57 | `speedyfriend433/CVE-2026-84636-PoC` | `09add5c` | 2026-10-28 | Wi-Fi SSID/router-MAC leak via SCDynamicStore; fixed iOS 27; low relevance; wiyw notes partial exposure on 27.0.1 unresolved. |
| 58 | `SpiwalObsessed/iOS-AI-PoC-Collection` | `bd1656c` | 2026-10-28 | AI-generated PoC collection; explicitly unverified/slop; keyword index only. |
| 59 | `Szymon120000/0x1Break` | `97674ff` | 2026-12-18 | **Own project mirror** (v0.2.2). Not independent corroboration. |
| 60 | `toamcuatien/ios27-a17pro-f1oob-poc` | `d280399` | 2026-12-17 | F1 GPU OOB PoC documented on iPhone14,7/A15; target applicability untested. |
| 61 | `toamcuatien/ios27-a17pro-f1probe` | `645bbd7` | 2026-12-17 | Direct iPhone16,2 probe for F1 IOSurface slice wrap; no results posted. |
| 62 | `toamcuatien/ios27-a17pro-israce` | `3a1ea75` | 2026-12-17 | Direct iPhone16,2 ISRace/Tims-Cooked oracle harness; no results posted. |
| 63 | `TypeHi/Corilzon-Jailbreak-IOS` | `23ec8c6` | 2026-09-27 | Web/JS installer claim ≤27.0; unverified, no native exploit evidence. |
| 64 | `werpon2k16/swiss-knife` | `ceb68a1` | 2026-12-18 | v1.2 customization toolbox; lists many engines (hotd0g, worse_query, Airlift, KFD, etc.); no new kernel R/W. |
| 65 | `Win-Sandbox/jbprobe-24a446` | `a854210` | 2026-12-12 | iPhone14,2/A15 27.0.1 decoder robustness probes; no kernel exploit. |
| 66 | `wiyw/jb-research` | `45ffd75` | 2026-12-09 | **Key**: 27.0.1 vs 27.2 diff tooling on iPhone17,3 VM; Cinder27 validation; 112477 panic retraction; AVE NTL >7 refusal `-12900`. |
| 67 | `Xplo8E/CVE-2026-112621-oob-write-poc` | `c514d0e` | 2026-10-29 | LinkPresentation HEIC OOB write delivery PoC; in-process crash only on VM. |
| 68 | `Xplo8E/Liter8` | `c15bac4` | 2026-12-18 | Tethered SecureROM/DFU jailbreak, iPhone 11/A12/A13 only; INCOMPATIBLE. |
| 69 | `xxmauro22/kcache` | `c26d902` | 2026-12-14 | README-only/small research repo; no artifacts. |
| 70 | `zkennedy137/ave-ntl-oob` | `aff5f99` | 2026-12-10 | iPhone16e/A18 27.0.1 AVE NTL OOB harness; loop sink `+0x11c08c`, teardown `+0xDA78`; crash only. |

## 4. Web / press / secondary sources (`[EXTERNAL]`, snippet-level; primary pages blocked)

| Source | URL | What it supports | Limits |
|---|---|---|---|
| Apple Support advisories | https://support.apple.com/en-us/149034 , 149230 , 149715 , 150141 , 149227 | Version fix lists, CVE credits, impact wording | Parsed counts differ from trackers; no exploit detail. |
| heise online | Hexacon 2026 coverage (2026-10-16) | Calif.io untethered demo on iPhone 18 Pro / iOS 27.0.1; “applies to any iPhone running 27.0.1” quote | Press coverage of talk, not primary slides/video. |
| NextJailbreak (2026-12-17), ONE Jailbreak (2026-12-15/16), TechFeatured (2026-12-17), hify.ai (2026-12-14), pbxscience (2026-12-18) | aggregator articles | Revealer Project Terminus range 27.0–27.2.1, KRW, @0xjohnny 27.0.1 confirmation, Slopamine A12/A13-only, no public IPA/repo | Secondary/aggregator; X/Twitter posts login-walled. |
| X/Twitter posts (@pwnlambda status 2117668187873448013; @0xjohnny; @weezerOSINT; @opa) | x.com | Promise of write-up/exploit (then delay), 27.0.1 confirmation, Slopamine statements | Login-walled; quoted via secondary coverage only. |
| calif.io | https://calif.io/ (e.g., `/research/the-great-glyph-grift`) | Glyph Grift CVE-2026-86950 (fixed 26.7.1 — historical); Calif research context | Substack/JS shell; no 27.0.1 exploit details; July 2026 expiring links not retrieved. |
| iMaxTomas tracker, PalanBanana tracker | GitHub repos (cloned) | Signing status, CVE counts, compatibility claims | Single-author trackers; PalanBanana count 162 vs our 206; iMaxTomas stale at 2026-11-22. |
| Apple platform docs / prior notes | (as cited in `all.md`) | MIE/EMTE A19/A20 only; SPTM/TXM/Exclaves architecture | Secondary/prior context. |
| lostfnm/hotd0g README (cloned) | https://github.com/lostfnm/hotd0g | Sandbox escape details, iOS 15–27.3 RC, unfixed status, report date 2026-07-24 | Author-reported; not verified by Apple advisory. |

## 5. Sources searched but not found / inaccessible

- No public source, IPA, repo or technical write-up for **Revealer/Terminus/Momentarius/Slopamine** (GitHub API searches returned 0; aggregator-only).
- No public write-up/PoC for **Calif/pwnlambda AVE KRW**; `pwnlambda/talks` and `califio/publications` contain no iOS 27 content; the promised post is delayed/unpublished as of 2026-12-19.
- No public PoC for **CVE-2026-145426** (GitHub API 0 results), **CVE-2026-145396**, **CVE-2026-145402**, **CVE-2026-113926**, **CVE-2026-132409**, **CVE-2026-132508**.
- No public iOS 27 **PPL/SPTM bypass for A17 Pro**.
- Primary X/Twitter content login-walled; onejailbreak.com Cloudflare-blocked; calif.io JS-shell only; Telegram/Discord/Slack/private groups not accessible.
- No extracted T8122 SPTM binary for 27.2 (`24B119`) or 27.3 locally (only 27.0.1 and 27.2.1; 27.3 not yet acquired).
- No 27.2.1 or 27.3 physical-device run of any third-party PoC by us.
