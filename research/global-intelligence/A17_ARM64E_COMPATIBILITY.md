> [!WARNING]
> **THIS PROJECT DOES NOT WORK.** There is no working exploit, kernel read/write (KRW), KASLR leak, SPTM bypass, jailbreak, or usable payload in this repository. Everything here is unfinished security research, diagnostic code, and static/live evidence. Crashes and panics are not exploitation. Check `STATUS.md` for details.

# A17 Pro / arm64e Compatibility Analysis for Third-Party Findings

**Sweep date:** 2026-12-19. Static only. This file answers: *which public research actually targets or transfers to iPhone16,2 (D84AP, A17 Pro/T8122, arm64e) on iOS 27.0.1 (24A446), and what are the pitfalls of assuming compatibility?* Labels: `CONFIRMED`, `STRONGLY_SUPPORTED`, `PLAUSIBLE`, `HISTORICAL_ONLY`, `INCOMPATIBLE`, `UNKNOWN` are relative to the exact target.

## 1. Target identity and protection stack

| Property | Target value | Evidence |
|---|---|---|
| Marketing model | iPhone 15 Pro Max | project record |
| Apple model / board | `iPhone16,2` / `D84AP` | project record; SPTM inputs |
| SoC | A17 Pro (`T8122`, `H15.h`) | `sptm/docs/static-analysis.md`; third-party T8122 references |
| CPU | arm64e (ARMv8.6-A class, PAC) | platform architecture |
| OS build | iOS 27.0.1 `24A446` (released 2026-09-28) | version research |
| Kernel | XNU `13432.2.10~2`, Darwin 27.0.0, `RELEASE_ARM64_T8122` | kexproofv5/lab notes |
| AppleAVE2 | `913.43.1` | project notes |
| SPTM | `820.0.22` | our verified D84AP extraction |
| TXM | present | our / Cinder27 / Arch087146 notes |
| Exclaves | present | 27.3 advisory Secure Exclaves entries |
| PAC | present (arm64e) | platform architecture; 27.3 CVE-113926 “Kernel PAC bypass” |
| SPTM / PPL | present | SPTM is the monitor; no PPL bypass public |
| **MIE / EMTE** | **NOT available on A17 Pro** (A19/A20-only) | `flyingsquirrel0419/ios27-surface-audit` (iPhone 15 Pro T8122: “MIE/EMTE not available”); prior project/Apple notes; Cinder27 A19/A20 notes |
| MTE | not modeled for target T8122 | `sptm/docs/static-analysis.md` (“MTE is not modeled for this target”) |

**Implications:**
- Any exploit write-up that relies on **MTE tag-check faults** for detection/observability (e.g., SKVLENT’s brotli “MTE crash”, some panic logs on A19 Pro) may behave differently on A17 Pro (no MTE). Crashes may be silent corruption, or panic via other paths.
- Any exploit step that depends on **MIE/EMTE** (memory integrity / external memory tagging) does not apply; conversely A17 Pro has one fewer specialized layer than A19/A20 once kernel R/W is obtained.
- **arm64e/PAC** means pointer-authentication boundaries matter: forged kernel pointers, function pointers and return addresses need PAC bypass or reuse of signed pointers. Public gadget/PoC claims that merely show controlled register values (e.g., `3j27` JS→Wasm `x9` control) are not fake-object/arbitrary-control primitives on arm64e without a PAC-compatible target.

## 2. Device/SoC compatibility matrix (actual hardware studied vs target)

| Device / board / SoC | SoC family | Build actually studied | Project(s) | Relationship to target | Compatibility of findings |
|---|---|---|---|---|---|
| **iPhone16,2 / D84AP / T8122 / A17 Pro** | **target** | **27.0.1 24A446** | **0x1Break (our project)**, probe-design repos `toamcuatien/ios27-a17pro-*` | **exact target** | Our AVE panics: `CONFIRMED`; our IOSurface negatives: `CONFIRMED` for tested sequences; SPTM static: target-specific static; outsiders: `UNKNOWN` (no logs) |
| iPhone16,1 / D83AP / T8122 / A17 Pro | same SoC family, smaller model | 27.0.1 24A446 (kexproofv5); 27.2 24B119 (flyingsquirrel) | `Neural-type/kexproofv5`, `flyingsquirrel0419/ios27-surface-audit` | **adjacent, same SoC** | **STRONGLY_SUPPORTED** to transfer (same T8122/arm64e, same SPTM generation); kexproofv5 on 27.0.1 is the closest public surface map; flyingsquirrel on 27.2 tests a *fixed* build |
| iPhone17,3 (vphone VM, A18-class) | T8140 class | 27.0.1 24A446 vs 27.2 24B119 | `wiyw/jb-research` | different SoC + VM | **PLAUSIBLE only as context**; its AVE NTL clamp >7 and retraction evidence diverge from physical devices; VM lacks real accelerators |
| iPhone17,2 / D94AP (A18 Pro class) | T8140 | 27.0.1 24A446 | `AzozzALFiras`, `lixue1228321-cmyk/AstraSaw-iOS27` (actual log device) | different SoC | **PLAUSIBLE/UNKNOWN**; Azozz’s claims are unverified and device-inconsistent; AstraSaw’s own log says kread=0/kwrite=0 |
| iPhone17,5 / A18 | T8140 | 27.0 RC 24A435 | `Ping-2o/duper-cves`, part of `panicIDK` | different SoC/build | **PLAUSIBLE** hypotheses only; AI-generated, unverified |
| iPhone15,2 / T8120 / A16 (iPhone 14 Pro) | T8120 | 27.0.1 24A446 | `liyansum/KRWProbe`, `liyansum/probe10` | older SoC | **PLAUSIBLE** for shared AVE/IOSurface code; no KRW result |
| iPhone14,7 / T8110 / A15 (iPhone 14?) | T8110 | 27.2 24B115 | `murk-sus/natsuk1`, `murk-sus/F1OOB-PoC`, `toamcuatien/f1oob-poc` | older SoC | **PLAUSIBLE** for F1 IOSurface wrap code-path similarity; GPU-local only; `toamcuatien/f1probe` exists to test on iPhone16,2 |
| iPhone14,2 / A15 | T8110 | 27.0.1 24A446 | `remontsuri/ios27-surface-audit`; `reyyanbereka` SPTM T8110 | older SoC | **PLAUSIBLE** for SPTM DART structural analog; IOSurface behavior differs (remontsuri AVE layer-ID arrays rejected; our target accepted NTL large counts) |
| iPhone18,1 / iPhone18,2 / iPhone18,4 / iPhone19,2 etc. (17/18 Pro class) | A19/A19 Pro/A20 Pro (T8150/T8150?/T8160) | 27.0.1/27.0.0/27.2/27.2.1 | `Kimi-2011`, `SKVLENT` (iPhone18,1), `MchinaMd57764` (iPhone18,1), `Lak453` (iPhone18,4, 26.0), `lqvp/cider27_fixed`, `Arch087146` (iPhone19,2/T8160), `7331` (iPhone19,2) | newer SoCs | **PLAUSIBLE bug presence, UNKNOWN exploitation on T8122**; behavior differences (AVE acceptance counts, MTE/MIE presence) documented |
| iPhone11 (`n104ap`) / A13 | T8030 | 27.x (27.0.1 etc.) | `Xplo8E/Liter8` | older boot-chain | **INCOMPATIBLE** (SecureROM/DFU exploit path A12/A13 only; not runtime chain for A17) |
| A12/A13 (iPhone XS/XR/11/SE2) | T8020/T8030 | 27.0–27.2.1 | Terminus/Slopamine claim (unreleased); `BashSQ/Bad-Kernel` | older SoC | **INCOMPATIBLE** for SPTM bypass (`Slopamine` A12/A13 only); **PLAUSIBLE** Terminus KRW component may cover A17 but unverified |
| A9–A16 iOS 13–16.5.1 | various | old iOS | `alfiecg24/Trigon`, `dawgyg/AppleResearch` | historical | **HISTORICAL_ONLY** |
| iPhone18 Pro (A20 Pro) | T8160 | 27.0.1 24A446 | Calif.io/pwnlambda Hexacon demo | newer SoC, untethered claim | **PLAUSIBLE/UNKNOWN** for target; MIE/EMTE and boot-chain differences may not transfer; no public code |

## 3. Cross-device behavioral discrepancies that matter (do not flatten)

1. **AppleAVE2 `NumberOfTemporalLayers` acceptance varies by device/config:**
   - Our iPhone16,2/27.0.1: kernel accepts large values; N=16463 panic, N=20067 fault at `client+0x18000`.
   - `SKVLENT` iPhone18,1/A19 Pro/27.0.1: last accepted 20066; N=20067 writes one dword at `object+0x18000` (`AppleAVE2+0x11C08C`), deterministic panic.
   - `MchinaMd57764` (fork `Frollir`) iPhone18,1/A19 Pro/27.0.1: NTL 16462 survives, 16463 panics; N=16464 gives `0x100000059`; 27.2 returns `-12900`.
   - `zkennedy137` iPhone16e/A18/27.0.1: loop-sink at count ≥20066/20067 variants.
   - `wiyw` iPhone17,3 VM/27.0.1: userland accepted only NTL 1 and 7; refused 0, 8, 64, 1024, 16462, 16463 with `-12900`.
   - `remontsuri` iPhone14/A15/27.0.1: out-of-range NTL panic with `x0=0x59`.
   **Interpretation:** the `-12900` refusals come from different userland paths/encoders or a VM's non-accelerated AVE config, whereas physical devices with AVE acceleration accept the values and reach the kernel loop. The exact accepted threshold differs between our A17 Pro and A19 Pro (`16463` vs `20067`) — this is a real per-device/userland-path discrepancy. **Do not assume A19 Pro’s `20067` result transfers to A17 Pro; test the local device's accepted range.**
2. **IOSurface CVE-2026-112477 evidence is mixed:** `flyingsquirrel` (A17 Pro, 27.2 fixed build) debunks the public selector-17 “dup” PoC as normal re-registration (`0xE00002C9 = kIOReturnStillOpen`); our target (27.0.1) saw no stale node; `remontsuri` sees DoS only; Azozz claims kread via `vm_remap` (unverified, wrong/ambiguous SoC); Kimi’s panic attribution was retracted by upstream. Pre-27.2 A17 Pro exploitability remains unproven.
3. **SPTM versions/build numbers are SoC-specific:** `820.0.22` on T8122 27.0.1 and T8160 27.0.1, but `820.40.18` on T8150 27.0.1; 27.2 T8110 = `820.40.23`, T8160 = `820.40.24`; T8122 27.2.1 = `820.40.24`. **Do not infer binary parity from matching version strings or from kernel `__DATA_SPTM` hashes.** Our D84AP 27.2.1 SPTM (820.40.24) differs in size from T8160 27.2 SPTM, so same version string ≠ same build; T8122’s 27.2.1 delta vs 27.0.1 includes per-entry lock/cas + GAPF check (our static evidence).
4. **MTE presence:** A19 Pro tests use MTE crash signals; A17 Pro lacks MTE, so crash types/observability differ. Do not cite A19 MTE panics as target behavior.
5. **MIE/EMTE presence:** A20 Pro/A19 have MIE/EMTE; A17 Pro does not. Any MIE/EMTE bypass step in a chain is irrelevant on target (though absence may ease post-KRW persistence).
6. **GPU/ANE/display differences:** A17 Pro = 6-core GPU with hardware ray tracing, 16-core ANE, ProMotion display; A18/A19/A20 have different GPU/ANE firmware/kext versions. IOSurface/IOGPU/IOMFB/ANE payload behavior may differ (e.g., IOMFB DoS seen on A17 Pro 27.2 by flyingsquirrel; not verified on 27.0.1 or on other SoCs).

## 4. What has been demonstrated vs claimed on A17 Pro / arm64e

### CONFIRMED (exact target iPhone16,2/27.0.1, unless noted)
- AppleAVE2 `NumberOfTemporalLayers` path reaches kernel OOB fill loop; panics at N=16463 and N=20067 (our device receipts). Bug existence `HIGH`.
- Our sandbox/harness can open/reach a set of IOKit user clients per prior type sweep (`all.md`); our IOSurface test sequences produced no stale node; no KRW, no KASLR leak.
- SPTM static facts for D84AP 27.0.1 (`820.0.22`): shared-entry accounting race without per-entry lock; present in target firmware. `HIGH` as static fact, not exploit.
- `flyingsquirrel0419` (iPhone16,1/A17 Pro, 27.2): **no exploitable kernel info leak/LPE** found across audited sandbox-reachable surfaces; public 112477 PoC invalid on fixed 27.2; IOMFB local DoS reproduced (3 reboots) and reportedly unfixed in 27.2/27.2.1. `MEDIUM-HIGH` author-reported, same SoC.
- `Neural-type/kexproofv5` (iPhone16,1/A17 Pro, 27.0.1): surface reachability telemetry; **Stage 3 KRW 0%** as of latest report (v5.0.175/176). `MEDIUM` author-reported, same SoC.
- iOS 27.0.1 is fixed-version-unpatched for all bugs whose fix is in 27.2/27.2.1/27.3 (version timing). `HIGH` at advisory level.

### STRONGLY_SUPPORTED / PLAUSIBLE (not exact target, or unverified)
- 27.2/27.2.1 SPTM hardening (DART GAPF/IOMMU/TLBI) affects T8122 too (our static D84AP diff + cross-SoC reports). `STRONGLY_SUPPORTED`.
- A18/A19/A20 AVE NTL crash results share the same bug family on their SoCs. `STRONGLY_SUPPORTED` for bug family; `UNKNOWN` for A17 exploitation.
- 27.3 CVEs (145426 AVE, 145396 Exclaves, 113926 PAC, 132409 root UAF, 132508 Logging) plausibly exist on 27.0.1 (version timing); no PoC. `PLAUSIBLE` for presence, `SPECULATIVE` for reachability on T8122.
- `toamcuatien` F1 IOSurface wrap (verified on A15/27.2 per its F1OOB README) plausibly exists on A17/27.0.1 since same IOSurface code path; unverified. `PLAUSIBLE/UNKNOWN`.
- `hotd0g` sandbox escape (userspace) described as iOS 15–27.3 RC; if SoC-independent, `PLAUSIBLE` on target; does not give kernel R/W.

### UNKNOWN / UNVERIFIED / UNSUPPORTED
- AzozzALFiras kread/SmartIO/SilentIO claims (`LOW`; device mismatch/contradictions).
- AstraSaw “tag-matched orphan”/groom reclaim (`LOW`; log says kread=0/kwrite=0; wrong logged device).
- Ping-2o `panicIDK` partial u64 write/“kernel-write primitive” (`LOW`; AI-generated, 27.0 RC, 16464/16465 not reproduced).
- CH3CKMAT3 “a14–a18 jailbreak 27.2.1” (`UNSUPPORTED`, README only).
- Terminus exact iPhone16,2 support (`UNKNOWN`; only `@0xjohnny` 27.0.1 works and tested range “iPhone 11 through iPhone Duo”; A17 not excluded but not confirmed).
- Calif/pwnlambda applicability to A17 Pro (`UNKNOWN`; demo A20 Pro; “any iPhone on 27.0.1” is statement not device proof).
- MIE/EMTE bypass on A17 Pro is N/A.

### INCOMPATIBLE / HISTORICAL_ONLY
- `Slopamine` full jailbreak (A12/A13 only per team statement; A14+ lacks public SPTM bypass).
- `Liter8` / `usbliter8` / `ios27-jb-kit` (tethered SecureROM/DFU, iPhone 11/A12/A13 only).
- `BashSQ/Bad-Kernel` (A12/A13 prerequisites).
- `alfiecg24/Trigon` (A9–A16 iOS 13–16.5.1 CVE-2023-32434), `dawgyg/AppleResearch` (macOS UDF/HFS), `CVE-2026-86950` Glyph Grift (fixed 26.7.1) — historical.

## 5. Portability rules for 0x1Break

1. **Never cite another SoC’s device claim as target confirmation.** Label as `PLAUSIBLE`/`STRONGLY_SUPPORTED` only if the same SoC (iPhone16,1) or same binary class is shown.
2. **Explain the three variables:** SoC (T8122 vs T8140/T8160), build (27.0.1 vs 27.2/27.2.1/27.3), and environment (physical vs VM; userland clamp; MTE/MIE presence). The AppleAVE2 NTL discrepancy across physical devices shows userland acceptance path matters as much as the kernel bug.
3. **arm64e-specific:** all proof-of-concept claims that stop at “controlled crash/register” (e.g., JS→Wasm `x9`, CoreGraphics double crash, HEIC in-process crash) are not kernel R/W and not fake-object primitives. PAC requires a separate bypass or signed-pointer reuse once arbitrary R/W exists.
4. **The only exact-target escalations confirmed are negative/crash-level:** AVE panics (our receipts) and no KRW (our + adjacent-SoC audits). Treat any public “KRW on 27.0.1/A17 Pro” claim with default skepticism until it shows a reproducible device log with board/SoC/build and a read-back/control oracle.
