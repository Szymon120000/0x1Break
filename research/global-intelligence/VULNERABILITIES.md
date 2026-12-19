> [!WARNING]
> **THIS PROJECT DOES NOT WORK.** There is no working exploit, kernel read/write (KRW), KASLR leak, SPTM bypass, jailbreak, or usable payload in this repository. Everything here is unfinished security research, diagnostic code, and static/live evidence. Crashes and panics are not exploitation. Check `STATUS.md` for details.

# Vulnerabilities and Primitives Relevant to iPhone16,2 / iOS 27.0.1

**Sweep date:** 2026-12-19. **Scope:** static intelligence only; no exploit was run during this sweep. On-device results below are either our own prior receipts (`all.md`) or **author-reported** results from cloned repositories. Compatibility labels are relative to iPhone 15 Pro Max (`iPhone16,2`, D84AP, A17 Pro/T8122, arm64e) on iOS 27.0.1 (`24A446`).

## 0. How to read the records

Every entry uses the same fields: **project/vuln**, **author**, **URL**, **dates**, **affected versions/SoCs**, **subsystem**, **demonstrated capability**, **PoC existence**, **device evidence**, **patch state**, **relevance to 0x1Break**, **confidence**, **open questions**.

**Bottom line:** on 2026-12-19 there is **no public, independently reproducible controlled kernel read/write (KRW) primitive** for the exact target. The strongest target-specific evidence remains our own AppleAVE2 crash receipts (`all.md` §§0–28) plus a large cluster of bugs that Apple fixed in 27.2. The most important unreleased leads are Terminus (KRW claim, exact 27.0.1 confirmation by @0xjohnny, not iPhone16,2-specific) and Calif.io/pwnlambda (27.3 credit on an AVEVideoEncoder “write kernel memory” bug, CVE-2026-145426).

---

## V-01 — AppleAVE2 `NumberOfTemporalLayers` OOB write (CVE-2026-112705)

- **Project/vuln:** `com.apple.driver.AppleAVE2` temporal-layer / PSGen fill OOB write, CVE-2026-112705; fixed in 27.2. Original discovery credit belongs to Calif / Chollima per our prior notes and the upstream PoC READMEs; Apple’s advisory credits Marco Schmitt, Andrey Chernykh, and Josh Maine of Calif.io.
- **Author:** Apple advisory reporters above; independent repros/analyses by SKVLENT, Ping-2o, MchinaMd57764 (mirrored by Frollir), Lak453, zkennedy137, wiyw, and our 0x1Break work. `[EXTERNAL]` `[REPOSITORY]`
- **URL:** https://support.apple.com/en-us/149230 ; https://github.com/SKVLENT/iOS27-Research-Exploits ; https://github.com/Ping-2o/duper-cves ; https://github.com/Ping-2o/panicIDK ; https://github.com/MchinaMd57764/AVETemporalPoC-CVE-2026-112705 ; https://github.com/Lak453/CVE-2026-112705-poc ; https://github.com/zkennedy137/ave-ntl-oob ; https://github.com/wiyw/jb-research
- **Dates:** fixed/released 2026-10-26 in 27.2 (24B119). Panic evidence: Mchina 2026-10-28; Lak453 2026-10-30; wiyw 27.2 diff/validation 2026-12-05; zkennedy 2026-12-10; our device receipts from 2026-12-19 project sessions.
- **Affected versions/SoCs:** iOS 27.0.1 (24A446) and earlier pre-27.2 builds; fixed 27.2. Device evidence spans iPhone 15 Pro Max / A17 Pro (`iPhone16,2`) in our work; iPhone 17 Pro / A19 Pro (`iPhone18,1`); iPhone 17 Pro Max class (`iPhone18,2`); iPhone 16e / A18 (`iPhone17,5`); iPhone 18 Pro/iPhone 17 Pro-class sources in Ping-2o; and an iPhone17,3 VM. Not every author reports the same accepted `NumberOfTemporalLayers` threshold — see contradictions.
- **Subsystem:** AppleAVE2 kext, VideoToolbox `kVTCompressionPropertyKey_NumberOfTemporalLayers` plumbing, `AVE_PSGen::Init` fill loops.
- **Demonstrated capability:** fixed-start, fixed-count, constant (small-integer) fill in kernel heap. Our 27.0.1 work shows `N=16463` overwrites the first surface-pool slot at `client+0x147b0` and panics on a later dereference of `0x1`; `N=20067` faults at `client+0x18000`; earlier analysis identifies an SPS-entry loop and a DPB/usage path. SKVLENT reports on A19 Pro: NTL 20067 writes one dword at `object+0x18000` (`AppleAVE2+0x11C08C`, value 1) with deterministic panic, no controlled write. The public `ave-ntl-oob` harness (A18, 27.0.1) reports the same loop-sink boundary at count ≥20066 and a second teardown sink at `+0xDA78` (`x0=0x100000059`); it claims one-dword write completion when the neighbour page is mapped, but no readback, value control, or target choice. Ping-2o/`panicIDK` (AI-generated, iOS 27.0 RC 24A435) claims a ±1 slot ladder, partial 64-bit pointer corruption, and deterministic teardown writes; these are **author claims**, not independently verified.
- **PoC existence:** **Public crash-only reproducers exist** (Lak453, Mchina/Frollir, zkennedy, SKVLENT harness, wiyw tests). No public KRW/arbitrary write PoC was found.
- **Device evidence:** **Our own exact-target receipts** prove the bug on iPhone16,2/27.0.1 (panic strings and loop addresses in `all.md`; exact KASLR-slide-independent fault sites). Third-party receipts exist on other SoCs; Ping-2o’s device is not clearly matched to iPhone16,2 and its writeup is AI-generated. `[DEVICE]` `[REPOSITORY]` `[EXTERNAL]`
- **Patch state:** **Fixed in 27.2** by expanded validation/bounds checks around AVE parameter fields; iOS 27.0.1 has no published CVE entry (27.0.1 is between 27.0 and 27.2), so the bug is present on 27.0.1. Still unfixed in 27.2.1, fixed before 27.3.
- **Relevance to 0x1Break:** **High as the current exact-target bug family; medium-low as a direct KRW route.** A fixed-offset constant fill is not KRW. Usefulness depends on whether the target can place a controllable object at `+0x18000` and whether the scheme can read the value back or turn `0/1/9` fills into a pointer or length corruption.
- **Confidence:** bug existence and exact-target panic: **HIGH**; fixed version: **HIGH**; public controlled KRW: **HIGH confidence that none is public**; Ping-2o detailed writeup/weaponization claims: **LOW**; third-party acceptance discrepancies: **HIGH** that they exist, **LOW** on cause.
- **Open questions:** why `wiyw`’s iPhone17,3/27.0.1 VM accepted only NTL 1/7 and rejected >7 while SKVLENT, Mchina/Frollir, Ping-2o, zkennedy, and our iPhone16,2 reached large counts; whether the `+0x18000` adjacent allocation can be forced on iPhone16,2; whether the one-dword completion can be made observable/readable without panic; whether the loop count/value can be influenced beyond the small computed range; exact CVE split among 112705/112468–70/112689 etc.

---

## V-02 — IOSurfaceRoot lifecycle / notification race (CVE-2026-112477)

- **Project/vuln:** IOSurfaceRootUserClient registry/notification race/UAF, CVE-2026-112477; Apple calls it a race condition fixed by improved locking. Apple credits an anonymous researcher.
- **Author:** anonymous reporter; public analyses by Kimi-2011, AzozzALFiras, remontsuri, Ping-2o, flyingsquirrel0419, Rust505, sparticle62ops, lixue1228321-cmyk (AstraSaw archive), toamcuatien, and our 0x1Break team. `[REPOSITORY]` `[EXTERNAL]`
- **URL:** https://support.apple.com/en-us/149230 ; https://github.com/Kimi-2011/ios27-iosurface-uaf ; https://github.com/AzozzALFiras/iOS-Research ; https://github.com/remontsuri/ios27-surface-audit ; https://github.com/flyingsquirrel0419/ios27-surface-audit ; https://github.com/Rust505/CVE-2026-112477 ; https://github.com/lixue1228321-cmyk/AstraSaw-iOS27
- **Dates:** fixed in 27.2, released 2026-10-26. Flyingsquirrel audit 2026-11-15→22; Rust505 commit 2026-12-05; AstraSaw archive dated 2026-11-15/19 and wrapper commit 2026-11-23; our prior IOSurface investigation in `all.md` and `notes/iosurface_112477_patchdiff.md`.
- **Affected versions/SoCs:** fixed 27.2; 27.0.1 is in scope. Third-party claims are on A19 Pro (Kimi iPhone17 Pro Max), A18 Pro-class (`iPhone17,2`/D94AP) in AstraSaw, A15 (remontsuri iPhone 14), A17 Pro T8122 (flyingsquirrel iPhone 15 Pro on **27.2**, i.e. fixed build), and our prior 27.0.1 device/VM work. The exact target is iPhone16,2.
- **Subsystem:** IOSurfaceRootUserClient selectors 17/18 (register/deregister notifications), client close/release and lock teardown; 27.2 adds sticky per-owner flag at `owner+0xf1`/`client+0xf1` and rejects re-register after teardown under the root lock.
- **Demonstrated capability:** **Bug existence is confirmed; exploitability is not.** Our prior work proved the notification/walker pipeline and measured teardown timing but produced no stale node. remontsuri reports selector-17 race causes DoS only and no controlled memory access. Azozz claims a kernel read primitive via UAF + `vm_remap` stale mapping + `CopyAllValues`, with leaked pointers, but it is a single-author, unverified claim on `iPhone17,2` (whose own README says A18 Pro-class, not A17 Pro). Kimi-2011 reported 4/4 kernel panics (`Kernel tag check fault`) on iPhone17 Pro Max; however `wiyw` reports that the upstream notes later **retracted attribution** of the panic because another harness shared the bundle ID and no single-process stale-node sequence was established. AstraSaw’s own log on `iPhone17,2` shows sandbox escape working, `trigger=YES`, `reclaim=NO`, `kread=0`, `kwrite=0`, and “KASLR DEAD”; its `DEAD_PATHS.md` lists IOSurface UAF as alive-trigger/no-reclaim. Ping-2o/`duper-cves` claims a proven 112477 uc pending-list teardown race, but no public controlled read/write demo is included. flyingsquirrel’s 27.2 audit reports the public selector-17 “dup” PoC is a misreading of normal re-registration (`0xE00002C9` = `kIOReturnStillOpen`), though that audit is on the **fixed 27.2** build and therefore does not alone disprove a pre-fix race.
- **PoC existence:** many public trigger/harness PoCs; **no verified public KRW PoC** for 27.0.1 or the exact target.
- **Device evidence:** our prior exact-target work (no stale node, timing measurements); third-party panic/trigger receipts are author-reported. AstraSaw’s log is internally contradictory with its wrapper README and shows an unexpected `iPhone17,2`/D94AP device. `[DEVICE]` `[REPOSITORY]`
- **Patch state:** fixed in 27.2 (`owner+0xf1` sticky flag); not fixed in 27.0.1; 27.2.1 unchanged kernel (see `IOS_VERSION_PATCH_MATRIX.md`).
- **Relevance to 0x1Break:** **High as the project’s original surface and a potential UAF/read route**, but the evidence to date supports a narrow race/DoS, not reached KRW. A reliable reclaim/oracle is missing.
- **Confidence:** existence/fix: **HIGH**; our prior negative stale-node result: **HIGH** for our tested sequences; Azozz kread claim: **LOW**; Kimi UAF claim: **LOW/MEDIUM** after retraction; AstraSaw trigger=YES/reclaim=NO: **MEDIUM** as self-reported log; “no public reproducible KRW”: **HIGH**.
- **Open questions:** whether pre-27.2 27.0.1 selector/teardown sequence can actually plant a stale entry (vs. the 27.2 fixed build debunk); whether A17 Pro’s lack of MTE/EMTE changes crash observability and reclaim; whether Azozz’s reported pointer values can be reproduced on `iPhone16,2`; whether `vm_remap` participates in a real stale mapping or a misread; relationship between the AstraSaw “trigger=YES” log and actual UAF.

---

## V-03 — AppleAVE2 related count / validation bugs fixed in 27.2

- **Project/vuln:** Apple advisory 149230 lists a cluster of AVEVideoEncoder OOB writes/reads fixed in 27.2:
  - CVE-2026-112468, CVE-2026-112469, CVE-2026-112470 — OOB write (Hcamael and 章鱼哥@aipy / aipyaipy.com); impact: unexpected termination or corrupt kernel memory.
  - CVE-2026-112466, CVE-2026-112465 — OOB read (same researchers); impact: unexpected termination or read kernel memory.
  - CVE-2026-112689 — OOB write (Franco Belman at Blackwing Intelligence); impact: unexpected termination or corrupt kernel memory.
  - Also CVE-2026-112688 (CoreMedia, DOVI RPU, fixed 27.2) is sometimes grouped by researchers but is a separate subsystem (see V-06).
- **Author:** Apple credits as listed; Ping-2o, Mac-XK, SKVLENT, and Cinder27 (lqvp) contain PoC/analysis.
- **URL:** https://support.apple.com/en-us/149230 ; https://github.com/Ping-2o/duper-cves ; https://github.com/Mac-XK/iOS27-Kernel-Primitives ; https://github.com/SKVLENT/iOS27-Research-Exploits ; https://github.com/lqvp/cider27_fixed
- **Dates:** fixed 2026-10-26 in 27.2. Ping-2o findings and Mac-XK repo commits late Oct–Nov 2026.
- **Affected versions/SoCs:** pre-27.2, so 27.0.1 in scope. Apple credits imply broad iPhone support; device-specific validation is mostly A19 Pro/A18/A17 Pro/VM as above, not exact iPhone16,2 except our 112705 receipts.
- **Subsystem:** AppleAVE2 (VPS/SPS/PPS counts, layer arrays, MCTF/LRME config, DPB walk).
- **Demonstrated capability:** Ping-2o reports pre-fix primitives: 112470 VPS-ext layer-set fill, 112469 temporal-index writes, 112466 VPS serialization OOB read, 112689 MCTF/LRME config fields; Ping-2o/`panicIDK` reports a 27.0-RC AVE3-loop primitive with device receipts. Mac-XK provides `poc/ave_av1_oob.c`, `poc/ave_oob`, and ANE/spec PoCs described as **not device-validated**; TESTING.md explicitly says all PoCs are untested. Cinder27’s AVE NTLfire test was blocked by userland refusal on iPhone17,3. No public controlled KRW was found.
- **PoC existence:** crash/harness code exists; controlled-write PoC not verified.
- **Device evidence:** author-reported/VM/static mostly; our own 112705 receipts are the only exact-target device evidence in this cluster.
- **Patch state:** all listed CVEs fixed in 27.2; not in 27.0.1.
- **Relevance to 0x1Break:** **High for AVE surface mapping**; several entries are leak/read or controlled-field candidates, but the public evidence is mostly static or author-reported. Priority for local 27.0.1 disassembly and target validation.
- **Confidence:** CVEs and fixed version: **HIGH**; Ping-2o detailed primitive claims: **LOW/MEDIUM** (AI-generated; device receipts not independently reproduced); Mac-XK PoC untested: **HIGH** that untested; no verified target KRW: **HIGH**.
- **Open questions:** which AVE bug maps to which CVE; whether 112466/112465 OOB reads can leak kernel pointers on iPhone16,2; whether the DPB/MCTF/LRME fields can produce attacker-chosen addresses or lengths; whether `AppleAVE2UserClient` is reachable from a sandbox on 27.0.1/A17 Pro in a way that bypasses MACF/entitlement (our prior type sweep shows the MACF gate blocks types 1–5 and entitlement blocks other paths).

---

## V-04 — CoreMedia bytestream XPC fd leak (CVE-2026-112706)

- **Project/vuln:** CoreMedia `mediaplaybackd.bytestream.xpc` sandbox/data-access issue, CVE-2026-112706; Apple impact: “An app may be able to access sensitive user data”; fixed with additional restrictions. Apple credits Adriatik Raci, Rodolphe BRUNETTI (@eisw0lf) of Lupus Nova, and Chris Bailey – Short Circuit. Independent writeup/PoC by MchinaMd57764 (reported 2026-10-15, acknowledged as duplicate of earlier report, published 2026-10-28).
- **URL:** https://github.com/MchinaMd57764/CVE-2026-112706-CoreMedia-fd-leak ; https://support.apple.com/en-us/149230
- **Dates:** reported 2026-10-15; fixed/published 2026-10-26/28, 2026.
- **Affected:** verified by author on iOS 26.5 (23F77), iOS 27.0 (24A437), iOS 27.0.1 (24A446) (author report); fixed 27.2. Device SoC not clearly specified in README; likely A-series iPhone/iPad.
- **Subsystem:** `com.apple.coremedia.mediaplaybackd.bytestream.xpc` Mach service; unauthenticated FigXPC memory-origin handshake; `Curl` create with client-controlled `CreationURL`; daemon opens file and returns live file descriptor.
- **Demonstrated capability:** a sandboxed app can obtain live fds (and directory fds / existence oracle) for files outside its sandbox; read protected files, enumerate directories, and test path existence using daemon credentials. **Userland sandbox/data-access primitive, not kernel R/W.**
- **PoC existence:** yes, public source/writeup (MchinaMd57764). remontsuri also reports a read-only surface using 2 directories/5 fds/24,656 bytes on iPhone 14/A15 27.0.1; AstraSaw’s log says “sandbox escape (CVE-2026-112706) WORKING” on iPhone17,2/27.0.1.
- **Device evidence:** author-reported on 27.0.1; remontsuri/AstraSaw author logs. Not independently reproduced on iPhone16,2 in this sweep. `[EXTERNAL]` `[REPOSITORY]`
- **Patch state:** **fixed in 27.2** (released 2026-10-26); no 27.0.1 Apple CVE entry, live on 27.0.1.
- **Relevance to 0x1Break:** **Medium-high for sandbox-escape reachability**, not for KRW directly. Useful to access files/daemons otherwise blocked, but does not grant `AppleAVE2` entitlement or bypass SPTM/PAC. Worth testing on the target as a prerequisite/enabler if the project needs container/outside-sandbox file access.
- **Confidence:** bug/fix **HIGH**; author-reported 27.0.1 reproduction **MEDIUM**; exact iPhone16,2 reproduction **UNKNOWN/LOW** until locally verified.
- **Open questions:** whether iPhone16,2/27.0.1 firmware has the same unauthenticated XPC handshake; whether fd leak exposes any path to a privileged daemon or kernel attack surface; whether it can assist AVE/IOSurface UAF heap grooming or only data access.

---

## V-05 — Kernel UAF / OOB cluster fixed in 27.2

- **Project/vuln:** Apple advisory 149230 lists multiple Kernel/IOKit bugs with memory-corruption impact, including:
  - CVE-2026-112507 / CVE-2026-112549 (Kernel, OOB write; Tim Michaud, Tucker Willenborg); Apple text includes “write kernel memory.”
  - CVE-2026-65350 / CVE-2026-112679 (Kernel, UAF; Nebula Security, Tim Michaud, Xinru Chi/Pangu Lab, Billy Jheng Bing Jhong & Pan Zhenpeng/STAR Labs SG); impact “corrupt kernel memory” (65350 also referenced in Azozz/AstraSaw as IGMP UAF blocker).
  - CVE-2026-112517 (Kernel UAF), CVE-2026-112514 (Kernel UAF; Marc Newlin, STAR Labs SG, greenbynox), CVE-2026-112501 (Kernel race), CVE-2026-84495 / CVE-2026-112474 (Kernel UAF, write kernel memory; Wang Yu, STAR Labs SG), CVE-2026-112476 (related Kernel row), CVE-2026-112516 (related Kernel row), CVE-2026-112554 (IOStorageFamily OOB read), CVE-2026-112515 (IOHIDFamily OOB read; Charles Stevenson, Seung Je Seong, Mathis Mansière), CVE-2026-112479 (USB OOB read; Rotce, Sandeep Wawdane, Marc Newlin, Ankur Saini, Kwak Kiyong, Song nuri), CVE-2026-112576 (Kernel CoW memory changes; cited in KexProofV5).
- **Author:** see credits; public analyses by Ping-2o/`duper-cves`, SKVLENT, remontsuri, Cinder27, KexProofV5, lixue1228321-cmyk, Tims-Cooked/RussPalms.
- **URL:** https://support.apple.com/en-us/149230 ; repository URLs in `SOURCE_REGISTER.md`.
- **Dates:** fixed 2026-10-26 in 27.2.
- **Affected versions/SoCs:** pre-27.2, so 27.0.1 in scope; device evidence mostly A19 Pro/A18/A15/VM; no exact iPhone16,2 proof for these specific bugs.
- **Subsystem:** XNU Mach IPC/ports, sockets, VM CoW, IOHIDFamily, IOStorageFamily, USB, kernel kexts.
- **Demonstrated capability:** Mostly triggers/crash receipts, not controlled KRW. Notables:
  - Ping-2o/`duper-cves` claims 112515 IOHID caps-table OOB read, 112507/112476/112516/112517/112514/112474/84495 UAF wave, 112507 kernel event write, 112514 socket-buffer UAF, and second-window counts (claims are AI-assisted and not independently reproduced).
  - SKVLENT reports 112474 IPC UAF stale entry write; no kernel ptr leak; 112706 read; 113910 decmpfs disclosure no kptrs.
  - remontsuri reports 112514 socket UAF mapping unverified; the `RussPalms/Tims-Cooked_dev` fork’s “20 stale writes” claim is attributed by upstream `ramonburf/Tims-Cooked` to ordinary file-descriptor reuse (erratum).
  - Cinder27/wiyw tests 112507 reachability: `mach_port_request_notification` returns -300 / 0 of 12,288 armed on iPhone17,3 VM; no name reuse. Ping-2o claims a 112507 write path on other devices.
  - Azozz/AstraSaw list CVE-2026-65350 (IGMP UAF) as a kwrite blocker; AstraSaw log says `kwrite=0` and “no controlled R/W”.
  - KexProofV5 audits 27.0.1 on iPhone 15 Pro/T8122: reachable surfaces mapped, Stage 3 KRW 0% as of v5.0.176; no working primitive.
  - 112576/CoW is listed by KexProofV5 as a Tier-1 candidate, not confirmed as KRW.
- **PoC existence:** public crash/harness code and PoCs for some entries (Rust505 112477, Kimi, Ping-2o, Cinder27), but no verified public controlled KRW.
- **Device evidence:** author-reported, VM, static; no exact-target confirmed KRW. `[EXTERNAL]` `[REPOSITORY]`
- **Patch state:** fixed in 27.2; 27.2.1 kernel unchanged; thus these CVEs are plausible live on 27.0.1 but only 27.2 fixes them.
- **Relevance to 0x1Break:** **High as a target list for 27.0.1 kernel vulnerability research**, especially 112507/112514/112517/112474/84495/112576/112515. However, public work is mostly pre-KRW.
- **Confidence:** advisory existence/fix **HIGH**; any specific primitive claim from AI-generated Ping-2o or unverified fork **LOW**; bug class relevance **MEDIUM**; no public target KRW **HIGH**.
- **Open questions:** exact reachability from an unentitled app on iPhone16,2/27.0.1; whether 112507 notification request table is reachable (Cinder27 says no on iPhone17,3 VM); whether any UAF has a public reclaim/oracle; whether Tims-Cooked fork’s stale-write claim is entirely fd-reuse artifact; whether 112576 CoW bug is a read/write primitive or only crash.

---

## V-06 — CoreGraphics PDF OOB writes (CVE-2026-112611/112610) and CoreMedia DOVI RPU (CVE-2026-112688)

- **Project/vuln:** CVE-2026-112611/112610 (CoreGraphics, malicious PDF may lead to memory corruption; OOB write; fixed 27.2) and CVE-2026-112688 (CoreMedia DOVI RPU memory corruption, “unexpected app termination or arbitrary code execution”; fixed 27.2). Separate from AppleAVE2 despite occasional grouping in AVE writeups.
- **Author:** Apple credits CVE-2026-112611/610 to Mathis Mansière, f4&Zhiniang Peng (HUST), Aobo Wang, Xiang Chen, Jakob Pammer, Anna Groza (@pwnlambda) of Calif.io, Piotr Jerzy Duszynski, an anonymous researcher (per parsed advisory); 112688 credited to 정우 하 (@0xfa11babe), Chris Bailey – Short Circuit. Independent analyses: Ping-2o (CVE-2026-112611), SKVLENT, Cinder27/wiyw, Mac-XK.
- **URL:** https://support.apple.com/en-us/149230 ; https://github.com/Ping-2o/CVE-2026-112611-cg-shading ; https://github.com/SKVLENT/iOS27-Research-Exploits ; https://github.com/wiyw/jb-research
- **Dates:** fixed 2026-10-26 in 27.2; Ping-2o proof 2026-10-27; wiyw/Cinder27 tests 2026-12-05/07.
- **Affected versions/SoCs:** pre-27.2; 27.0.1 in scope. SKVLENT tested on iPhone 17 Pro/A19 Pro 27.0.1: CoreGraphics ShadingType5 OOB write, no code execution. Ping-2o reports on-device proof on an owned unpatched iOS 27.0 device (device not clearly iPhone16,2; crash oracle only). wiyw/Cinder27 on iPhone17,3 VM 27.0.1: `cg.shading` deterministic `EXC_BAD_ACCESS` at `0x3ff000000000001c`; `cm.rpu` ABI false positive corrected. Mac-XK includes untested PoCs.
- **Subsystem:** CoreGraphics PDF Type-5 shading / CMap, CoreMedia Dolby Vision RPU parser.
- **Demonstrated capability:** deterministic in-process crash/OOB write with attacker-chosen double in the PDF shading path; no kernel R/W, no sandbox escape, no code exec public. Ping-2o says crash fingerprint proves attacker-chosen value; SKVLENT says no code exec. RPU path requires payload/ABI fixes; no kernel primitive.
- **PoC existence:** public crash PoCs/generators exist.
- **Device evidence:** SKVLENT exact-ish 27.0.1 but wrong SoC (A19 Pro); Ping-2o author-reported; wiyw VM.
- **Patch state:** fixed 27.2.
- **Relevance to 0x1Break:** **Low-medium**: useful as userspace crash/field-value control test cases, not a direct kernel KRW path. Could matter for a zero-click chain if combined with other primitives, but no public chain.
- **Confidence:** advisory/fix **HIGH**; on-device crash **MEDIUM**; exploitability to kernel **LOW/UNKNOWN**.
- **Open questions:** whether the CoreGraphics attacker-chosen double write can reach a kernel pointer via a shared service or only crash Preview; whether 112688 RPU OOB write can be made controlled; exact CVE assignment of two CoreGraphics checks.

---

## V-07 — LinkPresentation HEIC OOB write / in-process crash (CVE-2026-112621)

- **Project/vuln:** LinkPresentation HEIC decode OOB write, CVE-2026-112621; fixed 27.2. Apple impact: maliciously crafted image may result in memory corruption; impact row is in 27.2 advisory.
- **Author:** Apple credit not extracted in our focused output; `Xplo8E` public generator/PoC, `wiyw`/Cinder27 validation.
- **URL:** https://github.com/Xplo8E/CVE-2026-112621-oob-write-poc ; https://github.com/wiyw/jb-research
- **Dates:** 27.2 fix 2026-10-26; Xplo8E PoC commit 2026-10-29; wiyw validation 2026-12-07.
- **Affected versions/SoCs:** pre-27.2; tested by wiyw on iPhone17,3 VM 27.0.1: in-process `EXC_BAD_ACCESS` in `__bzero` → `CGBlt_fillBytes` → `argb32_mark` → `RIPLayerBltShape` → `ripc_DrawRects` → CGContextClearRect → `-[LPAnimatedImageTranscoder encodeNextFrame]`; kernel stayed up. Xplo8E repo is a HEIC/WebKit delivery PoC; no device evidence in checkpoint.
- **Subsystem:** LinkPresentation HEIC transcoder / ImageIO / CoreGraphics.
- **Demonstrated capability:** in-process crash (userspace OOB) only as validated; no kernel R/W.
- **PoC existence:** public code/generator.
- **Device evidence:** VM only for actual crash; author PoC exists.
- **Patch state:** fixed 27.2.
- **Relevance:** **Low** for KRW; background for zero-click/userland chain only.
- **Confidence:** bug/fix **HIGH**; in-process crash **MEDIUM**; no kernel primitive **HIGH**.
- **Open questions:** whether a different heap layout turns the OOB into controlled corruption; whether delivery path is reachable without user interaction.

---

## V-08 — WebKit JSC jsToWasm partial register control (CVE-2026-86974)

- **Project/vuln:** WebKit JavaScriptCore JS→Wasm call IC type confusion, CVE-2026-86974, originally reported by Hossein Lotfi (@hosselot) / TrendAI ZDI, fixed in Safari/iOS 27.2 (and 26.7.2) 2026-10-26.
- **Author:** 3j27 independent reproduction; original credit Hossein Lotfi.
- **URL:** https://github.com/3j27/jsToWasm-CVE-2026-86974-partial-register-control ; https://support.apple.com/en-us/149230
- **Dates:** fix 2026-10-26; repo commit 2026-12-07.
- **Affected versions/SoCs:** iOS 27.0.1 vulnerable (repo targets it); architecture arm64e; likely not SoC-specific.
- **Subsystem:** JavaScriptCore WebAssembly call IC (`RTT::jsToWasmICEntrypoint`).
- **Demonstrated capability:** partial register control (`x9` JSValue value), not arbitrary register control; read not write; reachable address window unmapped → controlled-address crash/fingerprint, not fake object.
- **PoC existence:** yes, public.
- **Device evidence:** repo claims iOS 27.0.1 reproduction, device model not specified in excerpt; not independently verified here. `[REPOSITORY]`
- **Patch state:** fixed 27.2.
- **Relevance to 0x1Break:** **Low for kernel KRW**; potentially relevant only as part of a full browser exploit chain.
- **Confidence:** bug/fix **HIGH**; limitation to partial register control **MEDIUM**; kernel path **LOW**.
- **Open questions:** whether another JIT path gives write/control; whether browser process has any kernel-reachable surface.

---

## V-09 — Brotli OOB write (CVE-2026-111497), fixed in 27.2.1

- **Project/vuln:** brotli out-of-bounds write, CVE-2026-111497, fixed in iOS 27.2.1 (24B156) released 2026-11-09; advisory 149715 has 9 entries/9 CVEs and no kernel entry.
- **Author:** Apple advisory (no credit line extracted); SKVLENT research mentions Brotli two-stage probe.
- **URL:** https://support.apple.com/en-us/149715 ; https://github.com/SKVLENT/iOS27-Research-Exploits
- **Dates:** fixed 2026-11-09; SKVLENT summary from Nov 2026.
- **Affected versions/SoCs:** iOS 27.0.1 → vulnerable; fixed 27.2.1. Likely all SoCs.
- **Subsystem:** brotli decoder (userland library / mail/web content).
- **Demonstrated capability:** SKVLENT reports a native two-stage probe and device MTE crash/no public code exec; not independently verified. 27.2.1 patch is userland-only; kernelcache 27.2 vs 27.2.1 has only 1,920 bytes metadata changes, no code differences (flyingsquirrel + our kernelcache comparison).
- **PoC existence:** upstream? no public exploit found; SKVLENT probe not public in reviewed files.
- **Device evidence:** author-reported on iPhone 17 Pro/A19 Pro; no exact target.
- **Patch state:** fixed 27.2.1, not 27.0.1.
- **Relevance:** **Low** for kernel KRW; **medium** for userland zero-click chain if combined with another bug.
- **Confidence:** CVE/fix **HIGH**; exploitability **LOW/MEDIUM**.
- **Open questions:** whether a 27.0.1 target has a usable brotli memory-corruption path and whether it can escape a sandbox without another bug.

---

## V-10 — iOS 27.3 advisory CVE cluster (released 2026-12-14, not yet in 27.0.1)

- **Project/vuln:** Apple advisory 150141 (iOS 27.3, build 24C69/24C65, released 2026-12-14) lists 126 parsed entries / 137 distinct CVEs. Key high-relevance entries for a 27.0.1 jailbreak:
  - **CVE-2026-145426** — AVEVideoEncoder, “An app may be able to cause unexpected system termination or write kernel memory”; **OOB write**; credited **Anna Groza (@pwnlambda) of Calif.io, Franco Belman at Blackwing Intelligence**.
  - **CVE-2026-145396** — Secure Exclaves, “An attacker that has already achieved kernel code execution may be able to bypass kernel memory protections”; integer overflow; credited **Stefan Esser (Calif)**.
  - **CVE-2026-145402** — Secure Exclaves, same impact; memory corruption; credited Apple.
  - **CVE-2026-145421** — Secure Exclaves, privilege elevation; permissions issue; Apple.
  - **CVE-2026-113926** — Kernel, “An app with arbitrary kernel read and write capability may be able to bypass Pointer Authentication”; memory handling; credited Team PAC/BoB 15th, Adrien Sacco, xia0o0o0o of Nebula Security, etc.
  - **CVE-2026-132508** — Logging, attacker may cause unexpected termination or read kernel memory; race condition; credited Stefan Esser (Calif).
  - **CVE-2026-132409** — Kernel, “An app may be able to gain root privileges”; UAF; credited Paweł Płatek of Trail of Bits.
  - **CVE-2026-132416** — Kernel, app may determine kernel memory layout; logic issue; Pasquale Scola.
  - **CVE-2026-132490** — AVEVideoEncoder OOB write; Hcamael and 章鱼哥@aipy.
  - **CVE-2026-113928** — APFS OOB write (Jacob Hazak, Zero-Defense Labs).
  - **CVE-2026-113923, CVE-2026-132465** — Apple Neural Engine OOB write.
  - **CVE-2026-132470/112411** — Compression kernel memory disclosure.
  - **CVE-2026-132539** — CoreIO USB OOB read kernel memory.
  - **CVE-2026-132537, 145403** — Kernel UAF; **132463** Kernel double free; **132534** Kernel race; **132460** Kernel integer underflow; **132439** Kernel race; **132418/145400/132531** CoreMedia OOB/uninit; **114001/145398** CoreGraphics; **113927** IOHIDFamily kernel state leak; **132377/145423** IOSurfaceAccelerator OOB write; **145387/132557** SMB UAF/integer overflow.
  - **CVE-2026-132466** (FaceTime) “A malicious app may be able to break out of its sandbox” — OOB write; Hcamael/章鱼哥, Narendra Singh; **CVE-2026-132413** (TCC) app may break out of sandbox — race, Spencer Zach et al. These two are cited by `jaycetheog081-ux/ios27-sbx-chain` as a theoretical 27.0.1–27.2.1 sandbox-escape chain entry, but no trigger/PoC exists in that repo.
- **Author:** Apple advisory credits as above; `jaycetheog081-ux` theoretical chain; `pwnlambda`/Calif research context.
- **URL:** https://support.apple.com/en-us/150141 ; https://github.com/jaycetheog081-ux/ios27-sbx-chain
- **Dates:** advisory/version released 2026-12-14; 27.3 beta testing Nov 2026; 27.3 contains fixes not in 27.0.1. 27.3 is the next patch boundary after 27.2.1.
- **Affected versions/SoCs:** 27.0.1–27.2.1 are missing 27.3 fixes per advisory timing; exact affected range not stated by Apple. CVEs with “already achieved kernel code execution” are post-KRW, not entry primitives. AVE 145426 is pre-KRW entry candidate and likely live on 27.0.1; exact device/SoC not specified in advisory. 27.3 CVE list is not a guarantee any bug is reachable on A17 Pro.
- **Subsystem:** AVEVideoEncoder, Secure Exclaves (SPTM/TXM/Exclaves), Kernel/PAC, Logging, APFS, ANE, CoreMedia, CoreGraphics, IOHIDFamily, IOSurfaceAccelerator, SMB, FaceTime/TCC sandbox.
- **Demonstrated capability:** advisory-level impact only; **no public PoC found** for 145426/145396/145402/113926/132508/132409 etc. 145426’s “write kernel memory” is a strong claim but not a demonstrated public primitive. 132466/132413 sandbox escape are advisory claims without public trigger. 113926 explicitly requires arbitrary KRW first.
- **PoC existence:** none found publicly as of 2026-12-19 (`wiyw` and `jaycetheog` state no public PoC; GitHub API search for CVE-2026-145426 returned 0 repositories).
- **Device evidence:** none; advisory/static only. `[EXTERNAL]`
- **Patch state:** fixed in 27.3 (released 2026-12-14); absent from 27.0.1–27.2.1. 27.0.1 is the oldest/highest-exposure of the live window. iOS 27.3 signing/availability changes might make downgrading harder; do not update the target without deliberate preservation.
- **Relevance to 0x1Break:** **Highest-value new lead** is **CVE-2026-145426** (AVE, write kernel memory, pwnlambda/Calif) because (a) our project already has exact-target AVE crash analysis and (b) it fits the same subsystem. **CVE-2026-145396** is a post-KRW SPTM bypass lead if a KRW primitive is obtained. **CVE-2026-132466/132413** are speculative sandbox-escape entries. **CVE-2026-113926** is not an entry primitive; it matters only after KRW.
- **Confidence:** advisory facts and version timing **HIGH**; that 145426 is live on 27.0.1 **STRONGLY_SUPPORTED/PLAUSIBLE** (version timing, same subsystem, no backport evidence); that any 27.3 CVE is reachable/exploitable on A17 Pro **SPECULATIVE/LOW**; no public PoC **HIGH** as of sweep date.
- **Open questions:** is 145426 reachable from an unentitled app on iPhone16,2/27.0.1; does it require pwnlambda’s unpublished multi-stage approach; does 145396 give a direct SPTM/Exclaves bypass after KRW; which 27.3 CVEs are also present in 27.0.1 vs 27.2/27.2.1; whether 145426’s fix is in 27.3 only or was backported to a 27.2.x security update.

---

## V-11 — `hotd0g` sandbox escape (no CVE in advisory; reported to Apple, unfixed in 27.3 per author)

- **Project/vuln:** `hotd0g` (lostfnm / Simon Münch) sandbox escape; `siriactionsd` bookmark authorization check gap + PhotosFileProvider path traversal; published GitHub `lostfnm/hotd0g`, README/report dated 2026-12-11; reported to Apple 2026-07-24; author says affects iOS 15.0–27.3 RC, unfixed in 27.3 stable.
- **Author:** lostfnm / Simon Münch; integrations by WQ Files, Samae, Swiss Knife, and many hotd0g forks.
- **URL:** https://github.com/lostfnm/hotd0g (referenced via secondary/clone ecosystem; not cloned directly in this sweep — see source register caveat)
- **Dates:** 2026-12-11 publication; Apple report 2026-07-24; 27.3 stable 2026-12-14.
- **Affected versions/SoCs:** author claims iOS 15.0–27.3 RC, likely SoC-independent sandbox issue; no kernel primitive.
- **Subsystem:** userspace sandbox (`siriactionsd`, Photos/FileProvider path handling, containers).
- **Demonstrated capability:** reads/writes app containers, Media, Library; cannot access Keychain/TCC/live Health per report; no kernel primitive. Used by app ecosystem (WQ Files, Samae, Swiss Knife) for file writes/customization. `worse_query` (forcequitOS) is separate, patched in 27.3 beta 2 per press/WQ Files.
- **PoC existence:** public project/utility and forks; not kernel exploit. (We did not clone `lostfnm/hotd0g` itself in this sweep; evidence is from secondary repo READMEs and press/search snippets. Mark accordingly.)
- **Device evidence:** author/press claim; third-party integrations claim iOS 27 support. No exact target device receipt in our artifacts. `[EXTERNAL]` `[REPOSITORY]` (secondary)
- **Patch state:** author says unfixed in 27.3 stable despite report; however `hotd0g` ecosystem is actively used on iOS 27.x; do not assume Apple’s 27.3 advisories include it. Treat as live/unfixed as of 2026-12-19 unless contradicted.
- **Relevance to 0x1Break:** **Medium-low for KRW**, **medium for sandbox escape/file access**. Could permit writing containers or manipulating files, but no kernel read/write. It may be useful as a sandbox escape prerequisite/alternative to CVE-2026-112706, but it does not bypass MACF/entitlement gates or SPTM.
- **Confidence:** sandbox capability/report **MEDIUM** (secondary/press); no kernel primitive **HIGH**; unfixed status in 27.3 **LOW/MEDIUM** (author/press, not independently checked).
- **Open questions:** does iPhone16,2/27.0.1 work with hotd0g; does it reach `/System` or only containers/media; can it modify AVE/VideoToolbox configs or inject into `videocodecd`?

---

## V-12 — Miscellany: Hypervisor / old-device / irrelevant or historical issues

- **CVE-2026-84636 (SystemConfiguration Wi-Fi/SSID leak):** sandboxed app reads SSID/router MAC via `SCDynamicStoreCopyValue` without entitlement; fixed iOS 27 (per speedyfriend433 README) / not in 27.0.1 (since fixed before target). **Not** jailbreak; low relevance. `[REPOSITORY]`
- **CVE-2026-86974 WebKit JSC:** see V-08; userland partial register control, not kernel.
- **CVE-2026-86950 “The Great Glyph Grift” (CoreGraphics, fixed 26.7.1):** Calif.io research article; historical relative to iOS 27.0.1 (26.7.1 fix). `[EXTERNAL]` snippet only; no target relevance beyond technique/context.
- **CVE-2026-112621 LinkPresentation:** V-07; in-process crash only.
- **CVE-2026-112706 CoreMedia:** V-04; sandbox file access.
- **CVE-2026-84636 / 112507 / 112477 / 112705 / 112611 etc** are fixed at or before 27.2; target 27.0.1 is affected by pre-27.2 ones and unaffected by 27.0 fixes.
- **CoreMedia / AppleAVE2 / CoreGraphics / brotli / LinkPresentation** are covered above. Other 27.2/27.3 entries (FontParser, Audio, ImageIO, Model I/O, libarchive, etc.) are numerous; parsed advisory data is in `SOURCE_REGISTER.md` and local `/tmp/opencode/global-intel/sources/apple-*.json`. They were not individually validated on target in this sweep and are lower priority for kernel KRW.

---

## V-13 — 0x1Break project’s own exact-target evidence (not third-party) — summary of record

- **Project:** 0x1Break v0.2.2/v0.3 lab harness + `sptm` static/driver work; repo `~/27.0.1-jb`, `all.md` §§0–28.
- **Author:** our project.
- **URL:** local files only (`all.md`, `notes/iosurface_112477_patchdiff.md`, `sptm/`); public mirror `https://github.com/Szymon120000/0x1Break` (commit `97674ff`, 2026-12-18) contains project v0.2.2, not the untracked `sptm/` or latest lab work; do not treat mirror as independent third-party corroboration.
- **Dates:** 2026-12-19 sessions.
- **Affected:** exact iPhone16,2/A17 Pro, iOS 27.0.1 24A446, XNU 13432.2.10~2, SPTM 820.0.22, AppleAVE2 913.43.1.
- **Subsystem:** AppleAVE2 (confirmed crash), IOSurface control/walker (no stale node yet), SPTM T8110 DART GAPF static analysis (no live KRW/trigger).
- **Demonstrated capability:** live AVE panics at NTL=16463/20067; v0.3 lab harness and type sweep; no KRW, no KASLR leak, no SPTM bypass. `sptm` host verifier 14,995 checks, host model 346+346, device test skeleton 2,781 checks — all host-side only, no target exploitation.
- **PoC existence:** diagnostic app; not a weaponized exploit.
- **Device evidence:** **exact target** device receipts for AVE crashes; v0.3 installed app and control server details in `all.md`; SPTM has no device run.
- **Patch state:** target 27.0.1 is vulnerable to pre-27.2 bugs; AIM: stay on 27.0.1; 27.2/27.2.1/27.3 would remove many candidates.
- **Relevance:** baseline ground truth.
- **Confidence:** our own receipts **HIGH** where recorded in `all.md`; SPTM exploitability **SPECULATIVE**.
- **Open questions:** see `NEXT_RESEARCH_DIRECTIONS.md`.

---

## Quick patch-state table (for visibility)

| CVE / finding | Component | Fixed in | Live on 27.0.1? | Public controlled KRW? |
|---|---|---|---|---|
| CVE-2026-112705 | AppleAVE2 NTL OOB write | 27.2 | yes | no (crash PoCs) |
| CVE-2026-112468/69/70/65/66/689 | AppleAVE2 cluster | 27.2 | yes | no |
| CVE-2026-112477 | IOSurfaceRoot UAF/locking | 27.2 | yes | no verified |
| CVE-2026-112706 | CoreMedia fd leak (sandbox) | 27.2 | yes | userland fd leak PoC |
| CVE-2026-112507 / 112514 / 112517 / 112474 / 84495 / 112576 | Kernel UAF/OOB/CoW | 27.2 | yes | no verified |
| CVE-2026-112515 / 112554 | IOHID/IOStorage OOB read | 27.2 | yes | no verified |
| CVE-2026-112611/610 | CoreGraphics PDF OOB write | 27.2 | yes | crash oracle only |
| CVE-2026-112688 | CoreMedia DOVI RPU | 27.2 | yes | no verified |
| CVE-2026-112621 | LinkPresentation HEIC | 27.2 | yes | in-process crash only |
| CVE-2026-86974 | WebKit JSC | 27.2 | yes | partial register control only |
| CVE-2026-111497 | brotli | 27.2.1 | yes | no public |
| CVE-2026-145426 | AVEVideoEncoder OOB write | 27.3 | plausible/strong | no public |
| CVE-2026-145396/145402 | Secure Exclaves post-KRW bypass | 27.3 | plausible | no public |
| CVE-2026-113926 | Kernel PAC bypass after KRW | 27.3 | plausible | no public |
| CVE-2026-132409 | Kernel root UAF | 27.3 | plausible | no public |
| CVE-2026-132508 | Logging kread/panic race | 27.3 | plausible | no public |
| hotd0g | userspace sandbox escape | author says unfixed in 27.3 | likely | not kernel |
| worse_query | userspace sandbox escape | 27.3 beta 2 (press) | fixed in 27.3; live on 27.0.1 | not kernel |
