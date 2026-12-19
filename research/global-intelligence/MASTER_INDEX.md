> [!WARNING]
> **THIS PROJECT DOES NOT WORK.** There is no working exploit, kernel read/write (KRW), KASLR leak, SPTM bypass, jailbreak, or usable payload in this repository. Everything here is unfinished security research, diagnostic code, and static/live evidence. Crashes and panics are not exploitation. Check `STATUS.md` for details.

# Global Intelligence Sweep — Master Index

**Prepared:** 2026-12-19 (static intelligence sweep; no exploit execution)
**Target:** iPhone 15 Pro Max (`iPhone16,2`, board `D84AP`), A17 Pro, arm64e, iOS 27.0.1 (`24A446`, released 2026-09-28)
**Scope:** public-internet sweep of vulnerabilities, exploit PoCs, jailbreak projects, primitives, technical discussion, and unfinished research relevant to jailbreaking the target on iOS 27.0.1. Includes obscure, abandoned, forked, issue-level, and conceptual sources. Apple advisories for 27.0, 27.2, 27.2.1 and 27.3 were parsed as version baselines.

> **Boundary:** this directory contains static analysis and intelligence only. No exploit was executed, no weaponized chain was built, and no privilege-escalation tool was produced. Third-party on-device results are reproduced as **author-reported** unless explicitly marked as our own receipts. No source, CVE, or compatibility claim is invented here.

## 1. Target baseline (verified facts and provenance)

| Item | Value | Provenance |
|---|---|---|
| Device / SoC | iPhone 15 Pro Max `iPhone16,2`, board `D84AP`, A17 Pro, arm64e | `[REPOSITORY]` `~/27.0.1-jb/README.md`, `all.md` §28 |
| Firmware | iOS 27.0.1, build `24A446`, released 2026-09-28 | `[EXTERNAL]` Apple security release listing/search results; `[REPOSITORY]` PalanBanana mapping |
| Apple CVE entries for 27.0.1 | None published (“This update has no published CVE entries”); bug-fix update | `[EXTERNAL]` Apple security releases page/search results; `[REPOSITORY]` PalanBanana `apple-27x-cve-mapping.md` |
| Kernel | Darwin 27.0.0, `xnu-13432.2.10~2` | `[REPOSITORY]` locally decoded `inputs/27.0.1_24A446.kernelcache.decoded` |
| SPTM | `820.0.22` (build timestamp 2026-08-08) | `[REPOSITORY]` local `sptm/inputs/d84ap/v2701/sptm.t8122.release.bin` |
| AppleAVE2 | `913.43.1` | `[REPOSITORY]` `sptm/docs/static-analysis.md` |
| Next fixes that matter | 27.2 (`24B119`, 2026-10-26), 27.2.1 (`24B156`, 2026-11-09), 27.3 (`24C69`, 2026-12-14) | `[EXTERNAL]` Apple advisories 149230, 149715, 150141; release timeline coverage |
| 27.1 | iPhone Duo only, 2026-10-23, no CVE entries | `[EXTERNAL]` Apple security releases / press timeline |

iOS 27.0.1 sits between 27.0 (`24A437`, 2026-09-14) and 27.2. Therefore: CVEs listed only on the 27.0 advisory were already fixed before the target build, while CVEs listed as fixed in 27.2, 27.2.1, or 27.3 are the plausible unpatched candidates on 27.0.1 (subject to CVE version ranges and backports). Apple’s advisory pages do not state affected ranges.

## 2. Deliverables

| File | Contents |
|---|---|
| `MASTER_INDEX.md` | This overview, conventions, headline assessment, reading order |
| `JAILBREAK_PROJECTS.md` | Claimed jailbreak projects, trackers, tethered-only projects, and private/unreleased chains |
| `VULNERABILITIES.md` | Per-CVE and per-finding records for unpatched/likely-unpatched issues on 27.0.1 plus research-only findings |
| `EXPERIMENTAL_PROJECTS.md` | Obscure, negative-result, fork, issue-level, and unusual research projects |
| `SPTM_PPL_RESEARCH.md` | SPTM/PPL/TXM/Exclave research, local static workstream, third-party claims, discrepancies |
| `A17_ARM64E_COMPATIBILITY.md` | Target-vs-other-SoC evidence matrix, device-identity traps, compatibility labels |
| `IOS_VERSION_PATCH_MATRIX.md` | Build timeline, advisory counts, CVE patch-state and per-project SPTM version matrix |
| `SOURCE_REGISTER.md` | Every primary/secondary source, commit, URL, access status |
| `SEARCH_COVERAGE.md` | Queries run, repos cloned/attempted, failures, blind spots |
| `RELEVANCE_RANKING.md` | Ranked leads by relevance to 0x1Break on the target |
| `NEXT_RESEARCH_DIRECTIONS.md` | Prioritized, falsifiable next steps |

Existing local evidence referenced throughout lives in `~/27.0.1-jb/all.md`, `notes/iosurface_112477_patchdiff.md`, `sptm/`, and `inputs/` — not in this directory.

## 3. Label conventions

**Provenance labels**

- `[REPOSITORY]` — read directly from a cloned repository, local project file, or saved local artifact.
- `[DEVICE]` — on-device measurement. For third-party projects this means **reported by the repository author** and not independently reproduced by us; our own device results are marked “our receipts.”
- `[VM]` — virtual-machine observation. No new VM results were produced in this sweep.
- `[EXTERNAL]` — Apple advisories, CVE records, press, or web-search result text not stored in a cloned repo.
- `[CONVERSATION]` — retained from earlier session context; not re-verified in this sweep.
- `[INFERENCE]` — analytical conclusion drawn from the cited facts, not itself a primary claim.

**Confidence:** `HIGH` / `MEDIUM` / `LOW` / `SPECULATIVE`.

**Compatibility (relative to iPhone16,2 on iOS 27.0.1):**

- `CONFIRMED` — directly demonstrated on the exact device+firmware (or an Apple release fact whose correctness is certain).
- `STRONGLY_SUPPORTED` — multiple independent sources or strong indirect evidence (e.g., Apple fixed the bug in a later release and the code path exists in 27.0.1).
- `PLAUSIBLE` — consistent with evidence but no exact-device demonstration or explicit version range.
- `HISTORICAL_ONLY` — relevant background; not applicable to iOS 27.
- `INCOMPATIBLE` — evidence shows it cannot work on the target (wrong SoC family/build/range).
- `UNKNOWN` — insufficient evidence to classify.

## 4. Executive assessment

1. **No public, reproducible jailbreak or kernel read/write (KRW) chain for A17 Pro / iOS 27.0.1 exists as of 2026-12-19.** The only public artifact we can independently tie to the exact target is our own prior work: AppleAVE2 `NumberOfTemporalLayers` device panics (N=16463 and N=20067) with no controlled write/leak/KASLR bypass (`all.md` §§0–27). That is a crash bug, not KRW.
2. **The two most relevant private/unreleased KRW claims are:**
   - **Calif.io / Anna Groza (@pwnlambda):** Hexacon 2026 demo of an untethered chain on iPhone 18 Pro, iOS 27.0.1, reported to bypass MIE; Groza separately claimed a KRW exploit + write-up from AVE research, delayed on 11-13, no ETA/no public release found. Apple’s **27.3 advisory credits pwnlambda of Calif.io on CVE-2026-145426, AVEVideoEncoder, “write kernel memory”** — a concrete post-sweep signal that an AVE write bug existed and was fixed in 27.3, hence presumably live on 27.0.1. This is the single strongest public lead for a 27.0.1 AVE-based KRW path. [EXTERNAL][INFERENCE]
   - **The Revealer Project’s Terminus:** KRW exploit announced 2026-12-14 for iOS 27.0–27.2.1 (iOS 27.0.1 explicitly confirmed by @0xjohnny), tested across iPhone 11 through iPhone Duo; no source/IPA/repo as of 2026-12-19. Its full-jailbreak combination `Slopamine` (Terminus + Momentarius) is **A12/A13 only**; the team states A14+ has no SPTM bypass for a full jailbreak. Terminus could still be a KRW lead for A17 Pro, but no exact-iPhone16,2 claim exists. [EXTERNAL]
3. **Strongest version-specific vulnerability evidence on 27.0.1 is the AVE/IOSurface kernel-OOB cluster fixed in 27.2:** CVE-2026-112705, 112468/69/70, 112466, 112465, 112689, plus IOSurface CVE-2026-112477 and a wave of Kernel UAF/OOB entries (112507, 112514, 112517, 112474/84495, etc.). Multiple independent researchers received Apple credit; no public controlled-write PoC for 27.0.1 was found.
4. **SPTM/PPL:** no public SPTM bypass for A14+ is known to the Terminus developers (12-16). The public SPTM work is static/patch-diff analysis (local `sptm/`, reyyanbereka T8110, IvanIVGrozny T8150, Azozz, Cinder27) with no device-validated bypass. Apple’s 27.3 advisory lists Secure Exclaves CVEs including CVE-2026-145396 (Stefan Esser/Calif, “bypass kernel memory protections” after kernel code execution) — high-value signal, target applicability unknown. [EXTERNAL]
5. **Nothing outside Apple/our own local artifacts is confirmed on the exact target.** AzozzALFiras’ self-reported kread is on `iPhone17,2` (an A18 Pro-class device per its own root README, mislabeled A17 Pro in its 27.0.1 docs), so it is not exact-target evidence. Other device work is on iPhone 14 (`A15`), iPhone 18,1/18,2 (`A19 Pro`), iPhone 17,2 (`A18 Pro-class`) or iPhone 11 (`A13`).

## 5. Evidence maturity snapshot

| Claim | Strongest sources | Compatibility | Confidence |
|---|---|---|---|
| Exact target = iOS 27.0.1 24A446, no Apple CVEs | Apple listing/search, local kernelcache/SPTM strings | CONFIRMED | HIGH |
| Our AVE NTL crashes (N=16463, 20067), no KRW | Our receipts in `all.md` | CONFIRMED | HIGH |
| AVE OOB bugs live on 27.0.1, fixed 27.2/27.3 | Apple advisories 149230/150141; SKVLENT, Ping-2o, our work | STRONGLY_SUPPORTED | HIGH (bug presence) / LOW (controlled write) |
| IOSurface 112477 fix in 27.2 | Apple advisory; Azozz/Kimi/remontsuri | STRONGLY_SUPPORTED | HIGH |
| 112477 → kernel read claim | Azozz repo only (single-author, not exact target; no independent replication) | UNKNOWN | LOW |
| SPTM 27.2/27.2.1 adds per-entry lock + new violation string | Local binary diff + reyyanbereka/IvanIVGrozny | CONFIRMED (static delta) | HIGH (static) / SPECULATIVE (exploitability) |
| Calif.io untethered 27.0.1 demo exists | Heise/t3n/press; Apple credits | PLAUSIBLE on target, not demonstrated | MEDIUM |
| pwnlambda AVE KRW write-up exists publicly | None found; talks repo has no iOS content | UNKNOWN | LOW |
| Terminus KRW works on iOS 27.0.1 and covers iPhone 11…Duo | Multiple press quoting official posts; @0xjohnny confirmation of 27.0.1 | PLAUSIBLE (iPhone16,2 not explicitly named) | MEDIUM |
| Slopamine full jailbreak on A17 Pro | Explicit team statement: A14+ lacks SPTM bypass | INCOMPATIBLE | HIGH |
| 27.3 Secure Exclaves / PAC / Logging CVEs | Apple advisory 150141 + CVE-113926 record | UNKNOWN/PLAUSIBLE | HIGH (listing) / LOW (relation to jailbreak) |

## 6. Key contradictions to keep visible

- **AVE reachability:** AzozzALFiras claims VideoToolbox clamps `NumberOfTemporalLayers` to 1 and the kernel never sees >1; SKVLENT reports NTL 20066/20067 reaches the kernel and writes a dword at `object+0x18000`; remontsuri reports userland rejects layer-ID arrays but out-of-range NTL panics with `x0=0x59`; our own device receipts show VT stores/fires while readback reports `1`. The “VT readback = 1” fact does **not** prove clamping before the kernel.
- **IOSurface selector 17 / 112477:** remontsuri calls the selector-17 notify race DoS-only (no controlled memory access), while Azozz claims 112477 + `vm_remap` kread; Ping-2o maps 112477 to a different “uc pending-list teardown race closing flag”; ramonburf says 112514 socket mapping is unverified and retracts its own race evidence.
- **Azozz device identity:** root README says `iPhone17,2 (A18 Pro-class)`; several `27.0.1/` docs say `iPhone 17,2 (A17 Pro, D94AP)`. Those cannot both be right; `iPhone16,2`/D84AP is the actual A17 Pro target.
- **Tims-Cooked fork:** `RussPalms/Tims-Cooked_dev` advertises a race won on hardware (20 stale writes); upstream `ramonburf/Tims-Cooked` later published an erratum attributing those signals to ordinary file-descriptor reuse.
- **Advisory count disagreement:** our parse of the saved 27.2 page finds 174 entries and 206 unique CVE IDs, while PalanBanana’s 2026-11-12 mapping reports 162 and press reported 163. Method/count discrepancy is unresolved; see `IOS_VERSION_PATCH_MATRIX.md`.
- **SPTM version strings vary by SoC/build:** 820.40.23 (T8110), 820.40.24 (D84AP/T8122, T8160 sources), 820.40.18 (T8150 beta 1), 820.60.12 (27.3 beta). Likely SoC/build-specific firmware trains, not necessarily contradictions.
- **Our own build label:** `sptm/` calls its comparison “iOS 27.2.1 (24B119)”. `24B119` is iOS 27.2; the SPTM binary actually matches the 27.2.1 `24B156` IPSW hash (verified in this sweep), while kernelcache context came from 27.2 `24B119` (kernelcache 27.2 vs 27.2.1 differs in only 1,920 bytes, mostly paths). See `IOS_VERSION_PATCH_MATRIX.md`.

## 7. Coverage limits

Primary X/Twitter posts are login-walled and were reviewed only through press/aggregator quotations. We did not execute any exploit or test any third-party IPA. Chinese-language research was limited to cloned repositories, not broad forum coverage. Private Telegram/Discord channels, paid conferences, GitHub private repos, and post-2026-12-19 changes are out of scope. Full details in `SEARCH_COVERAGE.md`.

## 8. Recommended reading order

1. `RELEVANCE_RANKING.md` → 2. `VULNERABILITIES.md` → 3. `SPTM_PPL_RESEARCH.md` → 4. `IOS_VERSION_PATCH_MATRIX.md` → 5. `JAILBREAK_PROJECTS.md` / `EXPERIMENTAL_PROJECTS.md` → 6. `A17_ARM64E_COMPATIBILITY.md` → 7. `NEXT_RESEARCH_DIRECTIONS.md` → 8. `SOURCE_REGISTER.md` / `SEARCH_COVERAGE.md`.

## 9. Post-index expansion addendum (same sweep, 2026-12-19)

After this index was first drafted, the GitHub sweep expanded from 25 to **70 cloned repositories** (full list, commit hashes and URLs in `SOURCE_REGISTER.md`). Highest-signal additions, all reflected in the other 10 deliverables:

- **`flyingsquirrel0419/ios27-surface-audit`** — iPhone 15 Pro (`iPhone16,1`, A17 Pro/T8122), iOS 27.2: 115 IOKit dispatch tables/1,506 handlers; no exploitable kernel leak/LPE; public 112477 “dup” PoC debunked on 27.2 (`0xE00002C9` = `kIOReturnStillOpen`); one IOMobileFramebuffer local DoS; confirms MIE/EMTE unavailable on A17 Pro. `[REPOSITORY]`
- **`Neural-type/kexproofv5`** — iPhone 15 Pro (`iPhone16,1`, T8122), **iOS 27.0.1 `24A446`**: 176 telemetry reports mapping sandbox-reachable surfaces; no KASLR/KRW (Stage 3 0%). `[REPOSITORY]`
- **`toamcuatien/ios27-a17pro-{israce,f1probe,f1oob-poc}`** — direct iPhone16,2/27.0.1 probe harnesses; no posted results. `[REPOSITORY]`
- **`lixue1228321-cmyk/AstraSaw-iOS27`** — uploaded archive; actual log device `iPhone17,2`/D94AP (identity mismatch), sandbox escape works but `kread=0 kwrite=0`, KASLR dead. `[REPOSITORY]`
- **`lostfnm/hotd0g`** — public userspace sandbox escape (containers/Media/Library, no kernel/Keychain/TCC/live Health), author says unfixed in 27.3. `[REPOSITORY]`
- **27.3 advisory `CVE-2026-145426`** (AVEVideoEncoder OOB write, “write kernel memory”, credit Anna Groza/@pwnlambda of Calif.io + Franco Belman) plus Secure Exclaves/PAC/root-UAF/Logging CVEs (no public PoCs). `[EXTERNAL]`
- **Local SPTM/24B119 precision:** `sptm/inputs/d84ap/v2721/sptm.t8122.release.bin` is verified 27.2.1 `24B156` (`SPTM-820.40.24|2026-10-03`); 27.2 kernelcache `24B119` vs 27.2.1 `24B156` differs by only 1,920 metadata bytes/zero code (local diff JSON).

Reading-order note: the earlier snapshot rows in §5 (“STRONGLY_SUPPORTED”, “UNKNOWN”) remain valid; added evidence is mostly same-SoC (`iPhone16,1`) or other-SoC author-reported, so **no third-party claim was upgraded to CONFIRMED on the exact iPhone16,2 target**.
