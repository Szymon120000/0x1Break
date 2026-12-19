> [!WARNING]
> **THIS PROJECT DOES NOT WORK.** There is no working exploit, kernel read/write (KRW), KASLR leak, SPTM bypass, jailbreak, or usable payload in this repository. Everything here is unfinished security research, diagnostic code, and static/live evidence. Crashes and panics are not exploitation. Check `STATUS.md` for details.

# iOS Version / Patch Matrix Relevant to iPhone16,2 / A17 Pro

**Sweep date:** 2026-12-19. Static/advisory and binary-diff data. Advisory entries below were parsed from saved Apple Support HTML/JSON (`/tmp/opencode/global-intel/sources/apple-*.json`). “Target” = iPhone16,2/D84AP/A17 Pro/T8122. **No claim is made that a CVE listed for a later release is reachable on the target**; version timing only indicates the fix is absent in 27.0.1.

## 1. Release timeline and build/signing state

| iOS | Build(s) | Release (2026) | Advisory / parse | Advisory counts (parsed) | Target status | Notes |
|---|---|---|---|---|---|---|
| 27.0 | `24A437` | Sep 14 | Apple 149034 | 157 entries / **163 unique CVEs** | superseded | Base 27 release; advisory credit to Calif.io, pwnlambda, etc. on various bugs. Fixed bugs from 27.0 are already in 27.0.1. |
| **27.0.1** | **`24A446`** | **Sep 28** | **none published** | **0 CVEs** | **TARGET** | SPTM `820.0.22`, XNU `13432.2.10~2`, Darwin 27.0.0, AppleAVE2 `913.43.1`; unsigned per iMaxTomas tracking; preserve this build. |
| 27.1 | (iPhone Duo only) | Oct 23 | none published | 0 | n/a | iPhone Duo-only release; no target applicability. |
| 27.2 | `24B119` | Oct 26 | Apple 149230 | **174 entries / 206 unique CVEs** in saved parse (PalanBanana reported 162 / press 163 — unresolved parse/coverage discrepancy; see §5) | vulnerable (older). Not directly target build | Major security wave: AppleAVE2 (112705 etc.), IOSurface 112477, CoreMedia, Kernel UAF/OOB wave, WebKit, CoreGraphics, LinkPresentation. |
| 27.2.1 | `24B156` | Nov 9 | Apple 149715 | **9 entries / 9 unique CVEs** | vulnerable (older) | Kernelcache vs 27.2: `73,351,168 B` both, **1,920 differing bytes, 1 changed file-backed section (`AppleFSCompression` cstring), zero code changes** (local diff `27.2_24B119_vs_27.2.1_24B156.json`; flyingsquirrel also found 129 metadata regions). SPTM D84AP `820.40.24|2026-10-03` (SHA-verified) vs 27.0.1 `820.0.22`. |
| 27.3 | `24C69` (RC `24C65` Dec 7) | Dec 14 | Apple 150141 | **126 entries / 137 unique CVEs** | vulnerable (older); **27.3 likely only signed focus** | SPTM/Exclaves post-KRW bypass CVEs, Kernel PAC bypass, AVE OOB write 145426 (pwnlambda/Calif), Logging kread race 132508, root UAF 132409, etc. SPTM `820.60.12` beta per Cinder27 summary (T8160; T8122 not extracted). |
| 27.4 beta 1 | `24D5036h` | Dec 15 | beta, no advisory | — | future | Early beta; no security notes. |
| 26.7.x (older branch) | e.g. 26.7.2 | Oct 26 | Apple 149227 | 127 entries / 155 unique CVEs | irrelevant to target OS | Only relevant for historical bugs (e.g., CVE-2026-86950 Glyph Grift fixed 26.7.1). |

**Signing note:** public tracking indicates 27.0.1/27.1/27.2 were unsigned as of late Nov/Dec 2026 (iMaxTomas tracker, 2026-11-22 snapshot; treat as secondary and time-sensitive). 27.2.1 and later were the signed path. **Do not update/restore the target blindly.**

## 2. SPTM firmware matrix (D84AP and comparison SoCs)

| SoC / device class | Build | SPTM version | Size (if known) | Source |
|---|---|---|---|---|
| T8122 A17 Pro (target) | 27.0.1 `24A446` | `820.0.22` | 1,212,448 B (SPTM Mach-O) | our SHA-verified `sptm/inputs/d84ap/v2701/` |
| T8122 A17 Pro (target) | 27.2.1 `24B156` | `820.40.24\|2026-10-03:14:50:35` | 1,212,448 B | our SHA-verified D84AP extraction (file located under historical `v2721` label; binary is 27.2.1, not 27.2) |
| T8110 A15 family | 27.0.1 `24A446` → 27.2 beta `24B5099f` | `820.0.22` → `820.40.23` | — | reyyanbereka2010-dotcom/sptm-dart-diff |
| T8150 A16 class | 27.0.1 `24A446` / 27.2b1 `24B5084k` → 27.2b3 `24B5099f` | `820.40.18` (27.0.1 and b1 byte-identical) → `820.40.23` (+3,320 B `__text`) | — | IvanIVGrozny/iOS27.0.1-SPTM-Research |
| T8160 A20 Pro class | 27.0.1 `24A446` → 27.2 `24B119` → 27.3 beta | `820.0.22` (1,261,600 B) → `820.40.24` (1,327,136 B, +65,536) → `820.60.12` (beta; per summary) | — | lqvp/cider27_fixed; Arch087146 |

**Interpretation:** SPTM is not constant across 27.x; Apple hardened DART/IOMMU/GAPF/TLBI logic in 27.2/27.2.1 on all inspected SoCs. The T8122 27.0.1→27.2.1 static diff (our work) adds per-entry locking (stride `0x10`→`0x18`, lock at `entry+0x10`), zero/limit checks before store, and a violation call (`VIOLATION_T8110_DART_UNGANG_GAPF_RACE`, class 6 index 40). Note the local label caveat: the `v2721` SPTM binary is **27.2.1 `24B156`**, while the decoded kernelcache at `~/research/artifacts/decoded/27.2_24B119.kernelcache.decoded` is 27.2 `24B119` (UUID `527E5CB5-…`); the 27.2.1 kernelcache has UUID `64E66C1C-…`.

## 3. Kernelcache / kext diffs (local artifacts)

| Diff | Size effect | Findings |
|---|---|---|
| 27.0 `24A437` → 27.0.1 `24A446` | local structure diff exists (`27.0_24A437_vs_27.0.1_24A446.json`) | Patch release; SPTM/AVE/IOKit notes in project `all.md`; 27.0.1 published no CVE advisory. |
| 27.0.1 `24A446` → 27.2 `24B119` | XNU `13432.2.10~2` → `13432.42.3~28`; 236 updated kexts / 1 new (wiyw on VM; local `27.0.1_24A446_vs_27.2_24B119.json`) | 27.2 security wave: AVE, IOSurface, CoreMedia, WebKit, Kernel, CoreGraphics, LinkPresentation, etc. |
| 27.2 `24B119` → 27.2.1 `24B156` | identical file size 73,351,168 B; **1,920 differing bytes**, 264 kexts both, 3,108 file-backed sections; 1 changed section (`com.apple.AppleFSCompression.AppleFSCompressionTypeZlib::__TEXT::__cstring`, 74 bytes); zero text/code changes | 27.2.1 is effectively a userland/brotli + metadata update; no kernel code changes. Matches flyingsquirrel’s 129 metadata-only regions result. |
| 27.0.1 `24A446` vs 27.2.1 `24B156` | local diffs `27.0.1_24A446_vs_27.2.1_24B156.json` and `27.0.1_vs_27.2.1_kexts_diff.txt` exist | Combined 27.2+27.2.1 delta. |

27.2.1 advisory (149715) full list of 9 CVEs (all fixed in 27.2.1, absent in 27.0.1):
- `CVE-2026-113968` AirPlay — Bluetooth-range pairing-code rate-limit bypass
- `CVE-2026-113963` App Intents — app may access sensitive user data
- `CVE-2026-113970` Bluetooth — memory corruption from Bluetooth-range attacker
- **`CVE-2026-111497` brotli — malicious input may lead to memory corruption** (SKVLENT reports brotli decoder OOB write; no public two-stage exploit found; kernelcache unchanged so bug is userland)
- `CVE-2026-113965` CoreUtils — Bluetooth pairing without user interaction
- `CVE-2026-113964` CoreUtils — Bluetooth pairing rate-limit bypass
- `CVE-2026-113961` Messages — remote attacker may join iMessage group and receive messages
- `CVE-2026-113960` Messages — user added to group may access earlier messages
- `CVE-2026-113969` rapportd — same-network AirPlay pairing-code rate-limit bypass

## 4. Patch-state-by-finding matrix (target 27.0.1 vs fixes)

| Finding / CVE | Component | Fixed in | Live on 27.0.1? | Kernel-relevant? | Public controlled R/W? |
|---|---|---|---|---|---|
| CVE-2026-112705 + AVE cluster 112468/69/70/65/66/689 | AppleAVE2 | 27.2 | yes | yes (OOB write/read) | no (crash repros only) |
| CVE-2026-112477 | IOSurfaceRoot notify/locking | 27.2 | yes | yes (race/UAF; exploitability contested on fixed 27.2 and unproven on 27.0.1) | no verified |
| CVE-2026-112706 | CoreMedia bytestream XPC fd leak | 27.2 | yes | no (sandbox data access) | userland PoC (not KRW) |
| CVE-2026-112611 / 112610 | CoreGraphics PDF | 27.2 | yes | no (in-process OOB write) | crash oracle only |
| CVE-2026-112688 | CoreMedia Dolby Vision RPU | 27.2 | yes | no clear | no |
| CVE-2026-112621 | LinkPresentation HEIC | 27.2 | yes | no (in-process crash) | crash only |
| CVE-2026-86974 | WebKit JSC JS→Wasm | 27.2 | yes | no | partial register control (`x9`) only |
| Kernel wave: 112507, 112514, 112517, 112474, 84495, 112576, 112515, 112554, etc. | XNU/IOKit/IOHID | 27.2 | yes | yes (UAF/OOB/CoW) | no verified |
| SPTM DART GAPF/TLBI hardening (no public CVE text located) | SPTM | 27.2/27.2.1 (SoC-dependent) | yes | post-KRW/DMA | no |
| CVE-2026-111497 | brotli | 27.2.1 | yes | no | no public |
| CVE-2026-145426 | AVEVideoEncoder | 27.3 | plausible/strong (timing) | yes (“write kernel memory”) | no public |
| CVE-2026-145396 / 145402 / 145421 | Secure Exclaves | 27.3 | plausible | post-KRW protection bypass | no public |
| CVE-2026-113926 | Kernel PAC | 27.3 | plausible | post-KRW PAC bypass | no public |
| CVE-2026-132409 | Kernel root UAF | 27.3 | plausible | yes (root) | no public |
| CVE-2026-132508 | Logging kread race | 27.3 | plausible | yes (kernel read) | no public |
| CVE-2026-132466 / 132413 | FaceTime / TCC sandbox escape | 27.3 | plausible | no (userland sandbox) | no trigger public |
| CVE-2026-132490 / 113928 / 113923 / 132465 / 132470 / 132539 / 132377 / 145423 / 132537 / 145403 / 132463 / 132534 / 132460 / 132439 / 132418 / 145400 / 132531 / 114001 / 145398 / 113927 / 145387 / 132557 | Mixed (AVE, APFS, ANE, Compression, USB, IOSurfaceAccelerator, Kernel, CoreMedia, CoreGraphics, IOHID, SMB) | 27.3 | plausible | many | no public |
| `hotd0g` (no CVE) | sandbox (`siriactionsd` + PhotosFileProvider) | unfixed per author as of 27.3 | likely live | no | sandbox file access only |
| `worse_query` (no CVE) | sandbox/customization | 27.3 beta 2 (press) | yes | no | sandbox only |
| IOSurface F1 32-bit slice wrap (no CVE located) | IOSurface/IOGPU | reportedly unfixed through 27.3b (author claim) | unknown on target | GPU-local OOB on A15 evidence | GPU-local write only |

## 5. Advisory-count and parsing discrepancies (record, do not resolve by invention)

- **27.0 (`apple-149034`)**: saved parse gives 157 entries / 163 unique CVEs.
- **27.2 (`apple-149230`)**: saved parse gives **174 entries / 206 unique CVEs**. `PalanBanana` tracker reported **162**, some press **163**. Reason not resolved; likely differences in parsed HTML pages (e.g., duplicate/multi-CVE entries, counts per platform page, or Apple page updates over time). The saved JSON is the local ground truth for this sweep; treat count comparisons with external trackers as **methodology-dependent**. Do not claim Apple’s “official count” from either figure.
- **27.2.1 (`apple-149715`)**: 9 entries / 9 unique CVEs (clean match).
- **27.3 (`apple-150141`)**: 126 entries / 137 unique CVEs.
- **26.7.2 (`apple-149227`)**: 127 entries / 155 unique CVEs (background only).

## 6. Direct target-version conclusions

1. **27.0.1 is exposed to all pre-27.2 bugs** (AVE cluster, IOSurface 112477, Kernel UAF/OOB wave, CoreMedia 112706, SPTM pre-hardening state) and to later fixes (brotli 27.2.1; 27.3 AVE/Exclaves/PAC/Kernel/Logging bugs) absent by version timing. Nature of 27.0.1's own zero-CVE advisory means there may also be fixes in 27.0.1 silently folded into 27.0’s release cycle (no public list).
2. **The 27.2 fix is the single biggest cliff for app-reachable bugs**: it removes the entire AVE/IOSurface/CoreMedia/Kernel wave that public research on 27.0.1 targets.
3. **27.2 vs 27.2.1 kernel is virtually identical** (1,920 metadata bytes; zero code changes), so a kernel primitive found on 27.2 by static analysis should generally be present on 27.2.1 unless SPTM/other firmware changed it (SPTM did change to `820.40.24`). 27.2.1’s only notable public memory-safety bug is brotli (userland).
4. **27.3 (Dec 14) is the newest boundary**: 126 entries/137 CVEs, including 27.3’s AVE `write kernel memory` (145426) and Secure Exclaves/PAC post-KRW bypasses. No public PoC/trigger as of 2026-12-19. Whether 27.3 fixed bugs present in 27.0.1 or introduced in 27.2/27.2.1 is not determinable from advisories alone; most “app may…” entry bugs are likely long-present.
5. **Signing/downgrade risk:** with 27.3 released and 27.0.1 likely unsigned, preserve the target on 27.0.1; do not restore/update if objective is to keep 27.0.1 exploitable. 27.4 beta 1 is not a security reference.
