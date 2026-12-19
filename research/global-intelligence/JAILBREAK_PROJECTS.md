> [!WARNING]
> **THIS PROJECT DOES NOT WORK.** There is no working exploit, kernel read/write (KRW), KASLR leak, SPTM bypass, jailbreak, or usable payload in this repository. Everything here is unfinished security research, diagnostic code, and static/live evidence. Crashes and panics are not exploitation. Check `STATUS.md` for details.

# Jailbreak Projects, Claimed Chains and Unreleased Exploits

**Sweep date:** 2026-12-19. **Target:** iPhone16,2 (D84AP, A17 Pro/T8122), iOS 27.0.1 (24A446). Static review only; no IPA was installed or executed in this sweep. “Device evidence” is author-reported unless marked as our own receipt.

## Summary

No **public, reproducible, end-user jailbreak** for iPhone16,2/iOS 27.0.1 exists as of 2026-12-19. The only exact-target live evidence in our possession is our own AppleAVE2 crash receipts and diagnostic app (`all.md`), not a jailbreak. The most relevant announced-but-unreleased chains are **Calif.io/pwnlambda** and **Revealer Project Terminus/Slopamine**.

---

## J-01 — 0x1Break (our project; diagnostic research app, not a jailbreak)

- **Project/vuln:** 0x1Break (formerly ISRace), v0.2.2 public/working tree, v0.3 lab harness untracked; research on AppleAVE2 CVE-2026-112705 and IOSurface CVE-2026-112477. `[REPOSITORY]`
- **Author:** our project; public mirror `Szymon120000/0x1Break` (commit `97674ff`, 2026-12-18) mirrors v0.2.2.
- **URL:** `~/27.0.1-jb/` and `https://github.com/Szymon120000/0x1Break` (own mirror, not independent corroboration).
- **Dates:** active through 2026-12-19; v0.2.2 build 5; v0.3 lab harness built earlier in session.
- **Affected versions/SoCs:** iPhone16,2 / A17 Pro / iOS 27.0.1 24A446, XNU 13432.2.10~2, AppleAVE2 913.43.1, SPTM 820.0.22.
- **Subsystem / capability:** AppleAVE2 temporal-layer OOB fill (device panics at N=16463 and N=20067); IOSurfaceRoot lifecycle/timing (no stale node yet); SPTM DART GAPF static analysis (host-side only). v0.3 app is installed on the physical target; no live KRW, KASLR leak, SPTM bypass, or jailbreak.
- **PoC existence:** diagnostic app/IPA; no weaponized exploit.
- **Device evidence:** **our own exact-target receipts** (`all.md` §§0–28, `notes/ave_panics`, `notes/iosurface_112477_patchdiff.md`, `sptm/`).
- **Patch state:** target 27.0.1 is vulnerable to the AVE bug; 27.2 fixed it; stay on 27.0.1.
- **Relevance:** baseline project; cannot be cited as third-party validation.
- **Confidence:** own device results **HIGH**; SPTM exploitability **SPECULATIVE**.
- **Open questions:** how to convert fixed-offset AVE fill or IOSurface race into read/write; see `NEXT_RESEARCH_DIRECTIONS.md`.

---

## J-02 — Calif.io / Anna Groza (@pwnlambda) / “Chollima” untethered chain (private/unreleased)

- **Project/vuln:** Calif.io untethered iPhone jailbreak demo; AVE/AppleAVE2 and related work; pwnlambda claimed KRW exploit/write-up; 27.3 CVE-2026-145426 credit. “Chollima” appears in prior notes/third-party writeups as a codename associated with the Calif/Chollima AVE family; treat as a label, not a separate verified team. `[EXTERNAL]` `[CONVERSATION]` `[REPOSITORY]`
- **Author:** Calif.io team; Anna Groza (@pwnlambda); Stefan Esser (Calif) quoted in press; Josh Maine, Dion Blazakis, Huy Nguyen, Gia Bui and others at Calif credited across advisories. `[EXTERNAL]`
- **URL:** https://calif.io/ (research posts; `https://calif.io/research/the-great-glyph-grift` is older/CVE-2026-86950); https://github.com/califio/publications ; https://github.com/pwnlambda/talks ; Apple advisory https://support.apple.com/en-us/150141
- **Dates:** Hexacon Paris demo reported **2026-10-16** (heise online, 2026-10-16); pwnlambda X post **2026-11-03** promising exploit + write-up “within the next week or so” (`https://x.com/pwnlambda/status/2117668187873448013`); reported delay **2026-11-13** and no ETA **2026-11-15**; search as of **2026-12-19** finds no release. Apple 27.3 advisory **2026-12-14**.
- **Affected versions/SoCs:** Hexacon demo reported on **iPhone 18 Pro (A20 Pro)** running **iOS 27.0.1**, with an untethered (reboot-surviving) chain; Stefan Esser interview reportedly said it “basically applies to any iPhone running iOS 27.0.1” — this is a statement about code reuse, **not an iPhone16,2 device demonstration**. The MIE/EMTE bypass discussed in coverage applies to A19/A20-era protection; A17 Pro does not have MIE/EMTE per our prior notes/Apple documentation and is not shown to be a target. 27.3 CVE-2026-145426 is listed for iOS 27.3 and would be expected live on pre-27.3 releases, including 27.0.1, but affected device list is not in advisory.
- **Subsystem / capability:** reported untethered jailbreak on iOS 27.0.1; bypasses MIE/EMTE on supported hardware; no end-user tool planned per coverage; post-compromise details not public. pwnlambda’s promised kernel R/W write-up (separate from, or part of, the Calif effort) has **not been published** as of 2026-12-19. `califio/publications` was cloned and contains no iOS 27 exploit; `pwnlambda/talks` contains only unrelated PDFs. The 27.3 CVE-2026-145426 (“AVEVideoEncoder OOB write, write kernel memory”) credited to pwnlambda/Calif and Franco Belman is concrete evidence that a further AVE bug exists and was patched in 27.3, consistent with an ongoing AVE KRW workstream, but it is not a PoC.
- **PoC existence:** no public exploit/PoC/IPA found; demo was a stage demonstration. `[EXTERNAL]` press/search snippets (X/Twitter posts are login-walled; secondary coverage only).
- **Device evidence:** press/demo on iPhone 18 Pro (A20 Pro), not iPhone16,2/A17 Pro. Apple credits corroborate researcher identity and 27.3 AVE bug, not the jailbreak claim.
- **Patch state:** 27.0.1 is vulnerable to the reported demo target; 27.2 fixed earlier AVE CVEs; 27.3 fixed CVE-2026-145426. Apple’s 27.0 advisory credits Calif.io on multiple CVEs (28968, 65409, 65410, 86886, etc.) and 27.2 on 112611, 112684, 112692, 112705, 113912, 113950. No signal that target 27.0.1 is specifically supported.
- **Relevance to 0x1Break:** **Very high as a lead** — AVE-based, 27.0.1-targeting, and Apple-credited — but **not directly usable evidence** for iPhone16,2 because of device difference and lack of public details. CVE-2026-145426 is the strongest post-sweep lead for our AVE work.
- **Confidence:** demo existence and hardware **MEDIUM** (multiple press quotes, no primary X access); “works on any 27.0.1” **LOW** for exact target; CVE-145426 credit/impact **HIGH** from advisory; public release **HIGH confidence none exists as of 2026-12-19**; “Chollima” identity **LOW**.
- **Open questions:** does the Calif chain use AVE 145426 or another bug? Did the Hexacon demo actually require A20/MIE-specific features or is the AVE portion portable to A17 Pro? Will pwnlambda publish the delayed write-up/exploit? Is the iPhone18 Pro demo untethered only because of boot-chain/SPTM features unavailable on A17 Pro?

---

## J-03 — Revealer Project: Terminus KRW + Slopamine / Momentarius (unreleased)

- **Project/vuln:** **Terminus** kernel read/write exploit; **Momentarius** SPTM bypass; **Slopamine** combination advertised as a full jailbreak for A12/A13 (iPhone XS/XS Max/XR, 11/11 Pro/Pro Max/SE2). `[EXTERNAL]`
- **Author:** Revealer Project team; credits listed in coverage for Terminus: **0xjohnny, forcequitOS, htrowii, weezerOSINT**; co-ordination with Dopamine team for Slopamine. @0xjohnny’s quoted caution: A14+ lacks an SPTM bypass for a full jailbreak as of 2026-12-16.
- **URL:** no official repository/IPA/source located as of 2026-12-19. Evidence is secondary press/aggregator coverage: NextJailbreak (2026-12-17), ONE Jailbreak (2026-12-15/16), pbxscience (2026-12-18), TechFeatured (2026-12-17), hify.ai (2026-12-14), Telegram mirrors. Telegram/Discord not independently accessible.
- **Dates:** Revealer Project Terminus demo **2026-12-14**; initial range 27.1–27.2.1 corrected **2026-12-15** to **27.0–27.2.1** (26.x “possible” untested; 18.x not susceptible); @0xjohnny confirmed **27.0.1 works**; 2026-12-16 Slopamine announced A12/A13-only; as of 2026-12-17–19 no public repo/IPA/source; release “extremely soon”; @weezerOSINT posted an iOS 27.2.1 jailbreak using Terminus; @opa may backport to 27.0.1.
- **Affected versions/SoCs:** Terminus range **iOS 27.0–27.2.1**, devices tested “iPhone 11 through iPhone Duo” per coverage; exact iPhone16,2/A17 Pro named? **Not explicitly in retained coverage**. 26.x untested; 18.x not susceptible. Slopamine full jailbreak **A12/A13 only**, explicitly **not A14+** (“A14+ does not have an SPTM bypass for a full jailbreak as of now”). Terminus is described as **KRW only**, not a complete jailbreak on modern devices.
- **Subsystem / capability:** Terminus = kernel read/write exploit (separate bug/chain, not AVE-specific; no technical details public). Momentarius = SPTM bypass (A12/A13 only in Slopamine). Slopamine = Terminus + Momentarius full jailbreak on A12/A13. On A17 Pro, Terminus would at best be a KRW primitive; no SPTM bypass and no PAC/jailbreak payload has been stated.
- **PoC existence:** **None public** as of 2026-12-17/19. GitHub API searches for “Terminus Revealer kernel” and “Slopamine jailbreak” returned 0 repos on 2026-12-19. No IPA, source, or technical write-up located.
- **Device evidence:** multi-outlet press quoting official posts; @0xjohnny’s 27.0.1 confirmation. No exact iPhone16,2 receipt located. Treat as **author/secondary-reported**, not independently reproduced.
- **Patch state:** 27.0–27.2.1 live; 27.3 (2026-12-14) presumably fixes the relevant bug(s), but no specific CVE mapping was found. If Terminus uses an unpatched bug fixed in 27.3, staying on 27.0.1 preserves it; Apple signing windows may limit downgrade/restore after 27.3.
- **Relevance to 0x1Break:** **Very high as an unreleased KRW lead**, especially if exact iPhone16,2 is in the claimed range; **low as evidence** because nothing is public and A14+ lacks the SPTM bypass needed for a full jailbreak. If Terminus is a real standalone KRW, it could solve the project’s primary objective; but no code has been released to validate.
- **Confidence:** existence of announcement and range **MEDIUM** (multiple secondary outlets, no primary page); exact 27.0.1 behavior **MEDIUM**; exact iPhone16,2/A17 Pro support **LOW/UNKNOWN**; full jailbreak on A17 Pro **INCOMPATIBLE** per team statement (no SPTM bypass); public availability **HIGH confidence none as of 2026-12-19**.
- **Open questions:** which vulnerability does Terminus exploit? Is A17 Pro/iPhone16,2 explicitly supported? Does it require a sandbox escape or work from an app? Is it only pre-27.3? Can it be combined with our SPTM work or another SPTM bypass to build a full chain? What is the actual reliability/entitlement requirement?

---

## J-04 — Liter8 / usbliter8 / ios27-jb-kit (tethered, A12/A13 only — incompatible)

- **Project/vuln:** `Xplo8E/Liter8` tethered iOS 27 jailbreak; `Mac-XK/ios27-jb-kit` packages `usbliter8` SecureROM → pwn DFU → Liter8 flow (RP2350 helper). `[REPOSITORY]`
- **Author:** Xplo8E; Mac-XK.
- **URL:** https://github.com/Xplo8E/Liter8 ; https://github.com/Mac-XK/ios27-jb-kit
- **Dates:** latest commits 2026-12-18 (Liter8) and 2026-11-06 (ios27-jb-kit).
- **Affected versions/SoCs:** Liter8 **iPhone 11 only (`n104ap`)** per README; tested iOS 27.0b4/RC, 27.0, 27.0.1, 27.2b1–b4, 27.2, 27.2.1, 27.3b1; iPhone 11 Pro/Pro Max experimental untested. ios27-jb-kit: **A12/A13 only**; 27.0.1/24A437 iBSS/iBEC/SPTM/TXM byte-identical for its supported devices. iPhone16,2/A17 Pro is not supported.
- **Subsystem / capability:** tethered boot-chain/SecureROM exploit using USB/DFU, requires Mac + DFU every boot; tfp0/root on iPhone 11; no SEP/passcode, no cellular data, no iCloud/push. It is a real public jailbreak path for a different device, not a runtime vulnerability chain portable to A17 Pro.
- **PoC existence:** public repo/IPA/instructions.
- **Device evidence:** author-reported on iPhone 11; our review confirms code/README claims, not run. `[REPOSITORY]`
- **Patch state:** works via boot-chain patching on vulnerable A12/A13 SecureROM; target A17 Pro has different secure boot and is not listed. iOS 27.3b/27.2.1 support per README.
- **Relevance to 0x1Break:** **Low/incompatible for target**; valuable only as a negative compatibility lesson and a source for SPTM/TXM patch comparisons on A12/A13. Do not assume portability.
- **Confidence:** A12/A13-only constraint **HIGH**; target incompatibility **HIGH**.
- **Open questions:** none for target unless an A17 SecureROM/DFU bug appears.

---

## J-05 — iOS 27.0.1-targeting research chains that are not jailbreaks

These are listed here to prevent “exploit project” overlap with the experimental document. Details are in `EXPERIMENTAL_PROJECTS.md` and `VULNERABILITIES.md`.

| Project | Author/date | Actual status | Target compatibility | Evidence |
|---|---|---|---|---|
| **AstraSaw** (`lixue1228321-cmyk/AstraSaw-iOS27`, archive + wrapper) | uploaded 2026-11-23; internal files 2026-11-15/19 | Claims full chain Stages 0–5; actual log shows **sandbox escape CVE-112706 works**, KASLR **DEAD**, kread **DEAD**, kwrite **PARTIAL/no reclaim**, `kread=0 kwrite=0`; runs on `iPhone17,2`/`D94AP` (A18 Pro class), warns “unexpected device … chain is tuned for A17 Pro”. Not jailbreak. | Not exact target (device wrong); no KRW. | `[REPOSITORY]` logs and `DEAD_PATHS.md` |
| **AzozzALFiras/iOS-Research** | AzozzALFiras; latest commit 2026-12-08 | Claims kread via 112477 + `vm_remap`; exact device `iPhone17,2`/D94AP (README calls it A18 Pro-class; sub-docs inconsistent with “A17 Pro”); single-author, no independent replication. | Not target; unverified kread. | `[REPOSITORY]` |
| **toamcuatien/ios27-a17pro-*** | toamcuatien; commits 2026-12-17 | Direct-target A17 Pro/iPhone16,2 probes: `f1probe` (IOSurface slice-count overflow test), `israce` (Kimi UAF harness + Tims-Cooked oracle), `f1oob-poc` (F1 GPU OOB PoC documented on iPhone14,7/A15). No result logs posted. | **Designed for target** but untested/no evidence. | `[REPOSITORY]` |
| **Tims-Cooked** (`ramonburf/Tims-Cooked`, `RussPalms/Tims-Cooked_dev`) | ramonburf; fork RussPalms | Research/lab harness, no R/W; fork’s 112514 stale-write claim retracted by upstream as fd reuse. | Research only; not target-validated KRW. | `[REPOSITORY]` |
| **Cinder27** (`lqvp/cider27_fixed`) | lqvp; 2026-11-06 | 57 modules / 34 CVE folders, unsigned IPA; 112705 DoS; 112507 reachability retracted (0/12,288); not jailbreak, no KRW. | Research; many devices/VM. | `[REPOSITORY]` |
| **KexProofV5** (`Neural-type/kexproofv5`) | ENI/LO; commits to 2026-12-10 | iPhone 15 Pro (iPhone16,1, T8122) iOS 27.0.1 surface audit; no KASLR/primitive; Stage 3 KRW 0%. | Same SoC family, different model; no KRW. | `[REPOSITORY]` |
| **flyingsquirrel0419/ios27-surface-audit** | flyingsquirrel0419; 2026-11-22 | iPhone 15 Pro (iPhone16,1, T8122) 27.2 audit; no LPE/leak, one IOMFB local DoS; 112477 public PoC debunked. | Same SoC, fixed 27.2 build; strong negative evidence for 27.2. | `[REPOSITORY]` |
| **wiyw/jb-research** | wiyw; 2026-12-09/10 | iOS 27.0.1→27.2 diff tooling on iPhone17,3 VM; confirms AVE NTL refusal >7 on that device/config; public 112477 panic retracted. | VM/not target; no KRW. | `[REPOSITORY]` |
| **CH3CKMAT3** | cobradagoat; commit 2026-12-14 | README only: “A ios 26.0-27.2.1 Jailbreak a14-a18”; no code, PoC, or evidence in tree. | **Unsupported claim**, not usable. | `[REPOSITORY]` |
| **hurr1c4ne** | Kingexplosion707; 2026-10-16 | Early Objective-C semi-jailbreak scaffold/UI; README lists exploit/backend as TODO; no working exploit. | iOS 26.0–27.0.1 claimed; no evidence. | `[REPOSITORY]` |
| **PhoenixJB** | rett1sm; 2026-11-20 | Beta UI for package/Exploit management; README explicitly says real jailbreak/exploit/bootstrap in development; no exploit. | Claim iOS 27.2 (iPhone 11) unsupported; UI only. | `[REPOSITORY]` |
| **Corilzon-Jailbreak-IOS** | TypeHi; 2026-09-27 | Web page/JS/installer with claim “max 27.0”; no native kernel exploit evidence reviewed. Treat as unverified/marketing, do not execute. | Claims ≤27.0; not target-specific. | `[REPOSITORY]` |
| **Bad-Kernel** | BashSQ; 2026-08-30 | A12/A13 sandbox escape + IOSurface physical mapping + kernel R/W claims for iOS 26–27.0 beta 4; old-device prerequisites; not A17 Pro. | **INCOMPATIBLE** (A12/A13). | `[REPOSITORY]` |
| **Dopamine-demo-Sileo-demo** | lorepelle13; 2026-11-28 | README “Dopamine ios 27.0.1 DEMO ONLY!”; no exploit code. Official Dopamine 3.0.13 does not support iOS 27 (prior tracker). | Demo/UI only. | `[REPOSITORY]` |

---

## J-06 — Trackers and compatibility projects (not jailbreaks)

- **PalanBanana/ios27-a17pro-jailbreak-tracker** — independent tracker for iPhone 15 Pro Max/A17 Pro on 27.0.1; CVE mapping and asset notes; latest commit 2026-11-13. Not an exploit. Useful source for CVE counts/mapping (but see advisory-count discrepancy).
- **iMaxTomas/ios27-jb-tracker** — fact-check/ongoing tracker for iOS 27.0.1 jailbreak claims (Calif @ Hexacon 2026); 127 refs, data to 2026-11-23, latest commit 2026-11-22. Stale relative to Dec 2026 events (Terminus, 27.3 advisories). Claims A14/M1 no public 27.0.1 PPL bypass, A15–A18/M2–M4 no public SPTM bypass, A19/A20 private Calif chain; “AstraSaw” ETA passed/GitHub unreachable at time, not proven fake; “Chollima” codename single-source. Treat as secondary tracker, now superseded in part by newer evidence (`lixue1228321-cmyk/AstraSaw-iOS27`, flyingsquirrel, KexProofV5).
- **lqvp/cider27_fixed**, **Mac-XK/ios27-jb-kit**, **wiyw/jb-research** — analysis/tool packages, not jailbreaks.

---

## Cross-project observations

1. **Public jailbreak claims on iOS 27 are dominated by A12/A13/old-device boot-chain exploits (Liter8/usbliter8, Bad-Kernel) or UI/claim-only repositories (CH3CKMAT3, hurr1c4ne, PhoenixJB, Corilzon, Dopamine demo).** None gives A17 Pro kernel R/W.
2. **The only claimed near-jailbreak modern chain (Terminus) is unreleased and A12/A13-only for its full Slopamine form.** Its Terminus KRW component is the single most relevant unreleased artifact, but exact iPhone16,2 support is unstated.
3. **Calif/pwnlambda is the strongest researcher-credible lead, but its public traces are a demo on A20 Pro hardware, older 27.x credits, and a 27.3 AVE CVE credit.** The geometry of A17 Pro vs A20 Pro MIE/EMTE matters; do not assume the demo applies unchanged.
4. **All publicly available exact-target iPhone16,2 work found in this sweep is diagnostic/crash-only** (our 0x1Break, toamcuatien probes, perhaps unseen results); no exact-target KRW or jailbreak claim survived review.
