> [!WARNING]
> **THIS PROJECT DOES NOT WORK.** There is no working exploit, kernel read/write (KRW), KASLR leak, SPTM bypass, jailbreak, or usable payload in this repository. Everything here is unfinished security research, diagnostic code, and static/live evidence. Crashes and panics are not exploitation. Check `STATUS.md` for details.

# Search Coverage, Methodology and Blind Spots

**Sweep window:** 2026-12-19 (single-day static public-internet sweep; earlier project work in `all.md` covered prior sessions on the same date). **Target:** iPhone16,2 / D84AP / A17 Pro (T8122) / arm64e / iOS 27.0.1 (24A446). **No exploit executed on any device; no third-party IPA installed; all clone review was static text/code/log inspection.**

## 1. What was searched and reviewed

### 1.1 Sources checked

- **Apple security advisories parsed:** iOS 27 (`149034`), 27.2 (`149230`), 27.2.1 (`149715`), 27.3 (`150141`), plus background 26.7.2 (`149227`). Saved HTML/TXT/JSON under `/tmp/opencode/global-intel/sources/`.
- **Local primary target artifacts:** complete `all.md` (504 lines/§§0–28.7), `README.md`, `notes/iosurface_112477_patchdiff.md`, complete `sptm/.work/pending_analysis_summary.txt`, `sptm/docs/*`, `sptm/evidence/*` (via prior validation), local kernel diff artifacts in `~/research/artifacts/`.
- **GitHub repositories:** **70 cloned** with full static review (list and commits in `SOURCE_REGISTER.md`), spanning jailbreak claims, surface audits, PoC repos, SPTM/TXM research, trackers, forks, sandbox-customization tooling, UI-only repos, AI-generated PoC collections and historical iOS/macOS repos.
- **GitHub API repository searches (unauthenticated, sorted updated, `per_page=30`):**
  - Known result totals from this/stated sweep: `ios 27 jailbreak` **62**; `27.0.1 jailbreak` **7**; `iOS 27.0.1` **59**; `hotd0g` **49**; `CVE-2026-112705` **3**; **`Terminus Revealer kernel` 0**; **`Slopamine jailbreak` 0**; **`CVE-2026-145426` 0**.
  - Other queries run across the sweep (results partially reviewed/truncated in session output): `CVE-2026-112477`, `iOS 27 security research`, `A17 Pro iOS 27`, `iOS 27.2 jailbreak`, `iOS 27 kernel exploit`, plus keyword pulls that surfaced `lostfnm/hotd0g`, `lixue1228321-cmyk/AstraSaw-iOS27`, `toamcuatien/ios27-a17pro-*`, `jaycetheog081-ux/ios27-sbx-chain`, `liyansum/KRWProbe`, `reyyanbereka2010-dotcom/sptm-dart-diff`, `IvanIVGrozny/iOS27.0.1-SPTM-Research`, `lqvp/cider27_fixed`, `murk-sus/*`, etc.
- **Web/secondary:** Apple Support pages, heise online Hexacon coverage, NextJailbreak/ONE Jailbreak/TechFeatured/hify.ai/pbxscience articles on Revealer/Terminus/Slopamine, calif.io pieces, secondary quotes of X/Twitter posts, press coverage of `hotd0g` and `worse_query`, `iMaxTomas` and `PalanBanana` trackers, `all.md` prior external notes.
- **Provenance tagging:** every finding entry carries author/URL/dates/versions/SoC/subsystem/capability/PoC/device-evidence/patch-state/relevance/confidence/open-questions; provenance tags `[REPOSITORY] [DEVICE] [VM] [EXTERNAL] [CONVERSATION] [INFERENCE]` are used across deliverables.

### 1.2 Version comparison coverage

| Version | Build | Advisory parsed | Repo/device evidence covering it | Target relevance |
|---|---|---|---|---|
| 27.0 | 24A437 | yes (149034) | Ping-2o (27.0 RC `24A435`), trackers | Superseded by 27.0.1; bugs fixed in 27.0 not relevant, bugs fixed later remain |
| **27.0.1** | **24A446** | none | **our device receipts**, kexproofv5 (iPhone16,1), Kimi/SKVLENT/Azozz/AstraSaw (wrong/ambiguous SoC), toamcuatien probes (untested), remontsuri (A15) | **TARGET** |
| 27.1 | (Duo) | none | iMaxTomas mention only | Not applicable; iPhone Duo only |
| 27.2 | 24B119 | yes (149230) | flyingsquirrel (27.2 T8122), murk-sus/toamcuatien F1 (27.2 A15), wiyw VM diff (27.0.1→27.2) | Fixed build for huge CVE wave; flyingsquirrel’s surface audit |
| 27.2.1 | 24B156 | yes (149715) | Our kernel diff 27.2↔27.2.1; our SPTM D84AP binary `820.40.24` (verified 24B156) | 27.2.1 has no kernel code change vs 27.2; SPTM changed |
| 27.3 | 24C69 | yes (150141) | Advisory-only; Cinder27 beta SPTM note (T8160); jaycetheog theoretical chain; hotd0g author says unfixed; worse_query patched beta 2 | Newest fixes (AVE 145426, Exclaves 145396/145402, PAC 113926, root UAF 132409, Logging 132508); plausibly live on 27.0.1 |
| 27.4 beta 1 | 24D5036h | — | iMaxTomas/press mention | No security content |

### 1.3 Per-deliverable coverage

- **Vulnerabilities:** all CVE IDs cited in `VULNERABILITIES.md` cross-checked against parsed 27.2/27.2.1/27.3 JSON. Not every one of the 206/137 parsed CVEs has an individual entry; low-relevance/unevidenced parser/browser CVEs are summarized by component in `VULNERABILITIES.md` V-12 and `IOS_VERSION_PATCH_MATRIX.md`.
- **SPTM/PPL:** our complete local D84AP static/host workstream; T8110/T8150/T8160 third-party SPTM diffs; A19/A20 MIE/EMTE differences; post-KRW Exclaves/PAC 27.3 CVEs. No T8122 27.2 `24B119` SPTM binary was extracted; 27.3 T8122 not extracted.
- **Compatibility:** device/SoC/build for each repo determined from README/logs/commit where available; identity mismatches recorded (Azozz/AstraSaw) rather than resolved.
- **Jailbreak projects / experimental projects:** 70 repos triaged; 20 detailed rows in `EXPERIMENTAL_PROJECTS.md`; jailbreak claims (Terminus/Slopamine, Calif/pwnlambda, Liter8/usbliter8, AstraSaw, Azozz, CH3CKMAT3, hurr1c4ne, PhoenixJB, Corilzon, Bad-Kernel, Dopamine demo) all explicitly classified.

## 2. Search results that returned nothing / negative results

| Query / target | Result on 2026-12-19 | Interpretation |
|---|---|---|
| GitHub API `Terminus Revealer kernel` | 0 repos | No public source/IPA/repo for Revealer Project Terminus found. |
| GitHub API `Slopamine jailbreak` | 0 repos | No public Slopamine source found. |
| GitHub API `CVE-2026-145426` | 0 repos | No public PoC for 27.3 AVE “write kernel memory” bug. |
| Public source for Momentarius, Terminus, Slopamine | none in clones/press links | Release “extremely soon” is secondary reporting only. |
| Calif/pwnlambda promised AVE write-up/exploit | not published; X post Nov 3 promised within a week, delayed Nov 13, no ETA Nov 15; `pwnlambda/talks` and `califio/publications` have no iOS 27 content | Still private as of 2026-12-19. |
| Public iOS 27 full jailbreak for A17 Pro/27.0.1 | none found | Only crash/diagnostic/negative evidence on target. |
| Public controlled KRW PoC on iPhone16,2/27.0.1 | none found | Azozz/Ping-2o/AstraSaw claims unverified/contradicted. |
| CVE-2026-145426 / 145396 / 145402 / 113926 / 132409 / 132508 PoCs | none | Advisory-only. |
| T8122 27.2 SPTM (`820.40.23`?) / 27.3 SPTM local binary | not present | Only 27.0.1 and 27.2.1 D84AP SPTM extracted. |
| Direct iPhone16,2 test logs from `toamcuatien` probes | none in repos | Designed for target, results not posted. |

## 3. Failed access / blind spots (explicit)

1. **X/Twitter login wall:** primary posts by @pwnlambda, @0xjohnny, @weezerOSINT, @opa etc. could not be read directly; all X-derived claims are quoted via press/aggregators and marked accordingly.
2. **Cloudflare / JS walls:** onejailbreak.com blocked; calif.io Substack content JS-shell only (no full AVE write-up retrieved; July 2026 “expiring link” write-ups not retrieved).
3. **Private/closed channels not covered:** Telegram channels, Discord servers, Slack, private GitHub repos, paid conference talks/slides/videos, direct messages, Apple-internal radar content, unreleased IPSW betas (27.4b1 not downloaded), paid/closed exploit markets.
4. **Non-English coverage incomplete:** some Chinese/Japanese/Korean/Vietnamese forums/blogs and video platforms (Bilibili/YouTube/Zhihu etc.) were not systematically searched; GitHub repos with Chinese/Vietnamese text were reviewed where surfaced.
5. **GitHub API limits:** unauthenticated search, rate-limited, ranking/indexing lag, code search not available unauthenticated; newly created/private/unlisted repos or gists may be missed; search result lists were partially truncated.
6. **No dynamic verification:** no exploit run, no IPA installed, no binary emulation beyond static disassembly/host model, no device contacted in this sweep. Author-reported device receipts (SKVLENT, Mchina, flyingsquirrel, kexproofv5, remontsuri, wiyw VM, etc.) were not independently reproduced.
7. **Advisory parse discrepancy unresolved:** 27.2 saved parse 174 entries/206 unique CVEs vs tracker 162/press 163; 27.0 parse 157/163. Possible causes: dynamic page updates, extractor grouping/duplication, platform-page differences. Recorded, not homogenized.
8. **Identity mismatches left unresolved:** AzozzALFiras (iPhone17,2 A18 Pro-class README vs A17 Pro in subdocs) and AstraSaw (wrapper says iPhone15 Pro Max/A17 Pro; internal log says iPhone17,2/D94AP, which `DEAD_PATHS.md` labels “A17 Pro” wrongly). Recorded as contradictions, not silently corrected.
9. **Unofficial code execution risk:** AI-generated repos (Ping-2o, SpiwalObsessed) and claim-only repos were only statically read; no build/run attempted.
10. **Local SPTM label caveat:** `sptm/inputs/d84ap/v2721/` is 27.2.1 `24B156` despite historical `24B119` context labels; preserved as a correction in deliverables and §29.
11. **Time sensitivity:** events Dec 14–19 2026 (27.3 release, Terminus announcements, hotd0g publication) are actively evolving; signing status/availability can change within days; no live Apple signing API was queried.

## 4. Coverage assessment by question

| Required question | Evidence strength | Main gap |
|---|---|---|
| Most relevant projects | HIGH (full repo list + detailed entries) | Exact iPhone16,2 exploit remains private/absent |
| Most interesting experimental projects | HIGH | No dynamic testing of probes |
| Strongest version-specific vulnerability evidence | HIGH for advisory/fix versions; MEDIUM for device behavior (author-reported except our AVE panics) | No 27.3-based PoC yet; 27.2.1 kernel diff narrow |
| Projects targeting A17 Pro/arm64e | HIGH (kexproofv5, flyingsquirrel, toamcuatien, our project; MIE/EMTE confirmed absent) | No published log from toamcuatien probes on iPhone16,2 |
| What existing investigation overlooked | MEDIUM (synthesis) | Some blind spots above |
| Contradictions | HIGH (recorded many) | Root causes of identity/AI/Acceptance discrepancies not resolvable statically |
| Confirmed on 27.0.1 | Our REG device receipts + version timing; evidence table in `RELEVANCE_RANKING.md` | Public independent confirmation on exact target only for AVE crash family (ours) |
| Biggest unknowns | HIGH clarity | SPTM practical triggerability, Terminus/Calif mechanics, private IPAs |
| Next research directions | HIGH | Execution risk to preserve 27.0.1 signing/device state |
