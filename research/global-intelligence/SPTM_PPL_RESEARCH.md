> [!WARNING]
> **THIS PROJECT DOES NOT WORK.** There is no working exploit, kernel read/write (KRW), KASLR leak, SPTM bypass, jailbreak, or usable payload in this repository. Everything here is unfinished security research, diagnostic code, and static/live evidence. Crashes and panics are not exploitation. Check `STATUS.md` for details.

# SPTM / PPL / Exclaves Research Relevant to iPhone16,2 on iOS 27.0.1

**Sweep date:** 2026-12-19. Static intelligence only. Target: **iPhone16,2 / D84AP / A17 Pro (T8122) / iOS 27.0.1 (24A446)**, SPTM `820.0.22`, TXM present, Exclaves present, **MIE/EMTE not available on A17 Pro** (A19/A20 only; confirmed for iPhone 15 Pro/T8122 by `flyingsquirrel0419/ios27-surface-audit` and consistent with prior project/Apple notes). On-device results are our own receipts where stated; everything else is author-reported/static.

## 0. Plain-English framing

- **SPTM (Secure Page Table Monitor)** is the arm64e firmware monitor that owns stage-2 / protected page tables and retypes physical frames between kernel-accessible and protected domains (including DMA/IOMMU view constraints). SPTM is a separate Mach-O in the IPSW (`sptm.t8122.release.im4p` for D84AP), not part of the kernelcache.
- **PPL** was the older arm64e page-table monitor concept; in the iOS 27 era the relevant hardware monitor is SPTM plus **TXM** (Trusted Execution Monitor) and **Exclaves**. Public jailbreak discussion often calls any monitor bypass a “PPL/SPTM bypass”. On A17 Pro there is **no MIE/EMTE** (Apple's new memory-integrity/external memory tagging for A19/A20), which changes which protection layer is the outermost wall.
- **Why it matters for 0x1Break:** a kernel read/write primitive is not a jailbreak if SPTM prevents patching protected page tables/code or if PAC/TXM/Exclaves block persistent privileged code. Conversely, SPTM bugs generally need an existing kernel primitive or a DMA-capable co-processor to be useful — they are **post-exploitation** from the perspective of a sandboxed app.

## 1. Our own D84AP workstream (local, verified static/host, no device run)

### S-01 — SPTM T8110 DART unganged-GAPF race (our `sptm/` project)

- **Project/vuln:** SPTM T8110/T8122 DART unganged-GAPF acknowledgement counter race, analogous to the public T8110/T8150 DART fixes (`VIOLATION_T8110_DART_UNGANG_GAPF_RACE`). `[REPOSITORY]` `[INFERENCE]`
- **Author:** our project (0x1Break / `sptm/`); public mirror of the app only.
- **URL:** local `~/27.0.1-jb/sptm/` (§§28.1–28.7 in `all.md`).
- **Dates:** static analysis through 2026-12-19; 27.2.1 comparison used the verified `24B156` binary (shipped in the untrusted `24B119`-labelled input folder; the binary itself carries `SPTM-820.40.24|2026-10-03:14:50:35` and matches the 27.2.1 `24B156` IPSW).
- **Affected versions/SoCs:** target D84AP/T8122 iOS 27.0.1 (`SPTM-820.0.22`, Mach-O UUID `ECD42FC1-59A0-3594-ABD1-9755A0A5D2DA`), fixed behaviour present in 27.2.1 D84AP `SPTM-820.40.24` (UUID `1A61BD1C-B182-305B-AF5B-7BF1DF6A584C`). Not validated on A15/A19/A20 builds locally.
- **Subsystem:** SPTM GAPF (per-state/per-entry map accounting for T8110-family DART), `enable`/`disable` paths, map-init state sharing, violation resolver/lookup tables, SmartIO firmware/DART shim path.
- **Demonstrated capability (static/model):**
  - 27.0.1 enable 1,408 insns / disable 681 insns: lock byte only at `state+0xbf7`; global gate byte read at `0xfffffff027101369` (file zero, runtime FILL); `state+0xc10` bit0 config gate; map index `state+0xc16`; shared global map pointer slot `0xfffffff027101380`; map stride `0x10`; entry `max` u16 at `+0xc`, active u16 at `+0xe`; **no per-entry lock**. Enable increments active **before** checking max vs new (load/store race). Disable subtracts active without zero check, so 0 wraps to `0xffff`. Map-init can assign multiple states to an existing map entry (predicate fields are runtime FILL), creating cross-state contention in principle.
  - 27.2.1 (the binary shipped as `sptm.t8122.release.bin` in `v2721/`, SPTM build `820.40.24` from 27.2.1 `24B156`, while the kernelcache context in earlier notes was 27.2 `24B119`) changes enable/disable to 1,504/792 insns, map stride `0x18`, adds a **per-entry lock byte at `entry+0x10`** via `casab/caslb`, checks zero/limit before store, and routes fatal state to violation call site `0xfffffff0270c8000 → 0xfffffff0270f59ac` resolving to class 6 index 40 `VIOLATION_T8110_DART_UNGANG_GAPF_RACE`.
  - Full static extraction also covered: state lifecycle (`state+0xbf8` init/powerup/powerdown), state init block, queue/controller, bootstrap instance, map-init matching/fields, class-init, resolver helpers, SmartIO RTKit firmware vs kernel SmartIO/DART shim driver paths (kernel trace via 21 BL sites; firmware byte-insertion at `0xc918`).
- **PoC existence:** none live. Host model + device skeleton + controlled exploit-driver API exist (host-tested only). No live trigger, no counter anomaly, no SPTM KASLR disclosure, no SPTM bypass.
- **Device evidence:** none for SPTM (static/host only). The only device evidence tied to 0x1Break is AppleAVE2 panics (see `VULNERABILITIES.md` V-01).
- **Patch state:** the race-mitigation pattern is present in 27.2.1 D84AP SPTM; not in 27.0.1. Whether the exact 27.0.1 D84AP code is practically triggerable from a sandbox or DMA-capable peripheral without a pre-existing kernel primitive is **unproven**.
- **Validation receipts (host only):** independent verifier 14,995 checks; host model 346 normal + 346 ASan/UBSan; device skeleton 2,781 checks/13 sections; deterministic byte-identical outputs across two generator runs; no forbidden path tokens.
- **Open questions / FILL gaps:** runtime values of global gate byte `0xfffffff027101369`, map pointer slot `0xfffffff027101380`, state+0xbf7 lock contents, entry max/active, CPU-private tokens, and the 6 exploit-only FILL fields. No DMA-capable peripheral control (`SmartIO`, DART clients) is available to a plain app on 27.0.1, so the race likely requires either kernel code execution first or a co-processor/DMA foothold. Feasibility of cross-state contention on a single boot remains unmeasured.
- **Relevance to 0x1Break:** **High as the only target-specific monitor-research workstream**, but **post-KRW / DMA-context** in nature; it is not a route from app sandbox to first kernel primitive. Its device-side controlled driver is prepared for a future validated trigger, not usable today.
- **Confidence:** static facts **HIGH** (re-derived, deterministic); interpretation as exploitable race **LOW/SPECULATIVE**; target exploitability **UNKNOWN**; no live primitive **HIGH**.
**Note on build-label precision:** local folder `sptm/inputs/d84ap/v2721/` was historically labelled `24B119` (27.2), but the SPTM binary’s SHA-256 matches the 27.2.1 `24B156` IPSW extraction (`SPTM-820.40.24|2026-10-03`). Our `all.md` records this explicitly. Do not cite the local SPTM binary as “27.2”; cite it as 27.2.1. The 27.2 `24B119` kernelcache is a different artifact; 27.2 `24B119` vs 27.2.1 `24B156` kernelcaches differ in only 1,920 metadata bytes/129 regions, zero code changes.

### S-02 — SmartIO DMA / kernel-driver static path (our `sptm/`)

- **Project/vuln:** Static trace of the kernel SmartIO/DART setup path (`SmartIO` DMA mapper phandles in the D84AP DeviceTree) plus comparison of the standalone SmartIO RTKit firmware (27.0.1 vs 27.2.1). `[REPOSITORY]` `[STATIC]`
- **Subsystem:** SmartIO RTKit firmware `SmartIOFirmware_ASCv6.bin` and kernel `AppleSmartIO`/DART glue.
- **Demonstrated capability:** 21 direct BL call sites into T8110 DART helpers from kernel SmartIO functions; DeviceTree smartio/ADMAC phandle links resolved; firmware semantic diff shows a single `0xc918` insertion and small data deltas on 27.2.1. No mapping exploit, no device test.
- **Relevance:** background for whether any DMA path can reach the SPTM DART accounting race; not an app-reachable primitive.
- **Confidence:** static trace **HIGH** for extracted call sites; exploitability **SPECULATIVE**.

## 2. Third-party SPTM / monitor research

### S-03 — `reyyanbereka2010-dotcom/sptm-dart-diff` (T8110/A15 class)

- **Project/vuln:** “Patched SPTM / DART TOCTOU Bypass in iOS 27.2” — `t8110dart_verify_bypass` (`sub_fffffff0270bfb0c`), generic refcount vs `iommu_read_refcnt`, synchronous GMMU TLBI, Dekker gate, GAPF race assertion. `[REPOSITORY]` `[EXTERNAL]`
- **Author:** reyyanbereka2010-dotcom.
- **URL:** https://github.com/reyyanbereka2010-dotcom/sptm-dart-diff
- **Dates:** commit `d6922a9`, 2026-10-21.
- **Affected versions/SoCs:** T8110 (A15 family) `Firmware/sptm.t8110.release.im4p`; vulnerable iOS 27.0.1 (`24A446`, SPTM `820.0.22`), patched 27.2 (`24B5099f` beta / SPTM `820.40.23`). Possibly references T8150 too.
- **Subsystem:** SPTM DART/IOMMU verification, FTE refcounts, GMMU TLBI.
- **Demonstrated capability:** static binary diff + narrative; no exploit code, no device run, no proof the race is triggerable from a sandbox. Some README claims are stronger than evidence (e.g., “permitted a DMA engine to retain stale translated access” is inferred).
- **PoC existence:** none.
- **Device evidence:** none; static only.
- **Patch state:** 27.2 SPTM.
- **Relevance:** corroborates that **iOS 27.0.x SPTM DART/IOMMU sync was hardened in 27.2**, consistent with our independent D84AP/T8122 observation of the per-entry lock + GAPF race check. This is a crucial cross-SoC structural match: **A15 (T8110), A17 Pro (T8122), A20 Pro (T8160) all appear to receive the same class of DART/GAPF/TLBI hardening in 27.2/27.2.1**.
- **Confidence:** version/SHA/static diff presence **MEDIUM-HIGH** (single author, detailed tables); exploitability **LOW/SPECULATIVE**; that D84AP shares the structural mitigation **HIGH** (our own static evidence).
- **Open questions:** trigger preconditions (DMA client? kernel context?); whether the 27.2.1 D84AP extra build (`820.40.24`) contains further T8122-specific fixes beyond the 27.2 `820.40.23` T8110 build.

### S-04 — `IvanIVGrozny/iOS27.0.1-SPTM-Research` (T8150/A16 class)

- **Project/vuln:** “Anatomy of an SPTM TLB-Invalidation Race Fix” — 27.2 beta 1 → beta 3 change on iPhone18,4/T8150 adding per-CPU mutual-exclusion gate, barriers, optional GMMU TLBI verification, and “failed to verify TLBI” panic. `[REPOSITORY]` `[EXTERNAL]`
- **Author:** IvanIVGrozny.
- **URL:** https://github.com/IvanIVGrozny/iOS27.0.1-SPTM-Research
- **Dates:** commit `84a5c7d`, 2026-10-21.
- **Affected versions/SoCs:** T8150; builds 27.0.1 `24A446` (`SPTM-820.40.18`) and 27.2b1 `24B5084k` (`820.40.18`, byte-identical SPTM) vs 27.2b3 `24B5099f` (`820.40.23`, `__text` +3,320 B).
- **Subsystem:** SPTM UAT stage-2 mapping mutation, TLBI verification, memory barriers.
- **Demonstrated capability:** static analysis/doc/tooling; explicitly **no working exploit**.
- **Device evidence:** none.
- **Patch state:** 27.2 beta 3.
- **Relevance:** another independent SoC line showing SPTM concurrency/TLBI hardening in the 27.2 cycle. Its “byte-identical 27.0.1 vs 27.2b1 for T8150” does **not** hold on T8160 (see Cinder27) or T8122 (our `820.0.22`→`820.40.24`), so patch timing is SoC-dependent.
- **Confidence:** author static report **MEDIUM**; transfer to T8122 **LOW**; relevance **MEDIUM**.
- **Open questions:** whether T8122 has an analogous 27.2beta1→beta3 TLBI change or it was already included earlier; overlap between T8110 `t8110dart_verify_bypass` and T8150 TLBI verification.

### S-05 — `lqvp/cider27_fixed` docs (T8160/A20 Pro class)

- **Project/vuln:** Cinder27 docs `SPTM-MIE-27.2.md`, `IOS27.2-KERNEL-DIFF.md`, `KERNEL-RW-ASSESSMENT.md`. `[REPOSITORY]` `[EXTERNAL]`
- **Author:** lqvp (Cinder27 snapshot).
- **URL:** https://github.com/lqvp/cider27_fixed
- **Dates:** commit `a4565d4`, 2026-11-06.
- **Affected versions/SoCs:** `t8160` (iPhone19,7/A20 Pro class): SPTM `820.0.22` (1,261,600 B) → `820.40.24` (1,327,136 B, +65,536 B), kernel `__DATA_SPTM` **identical**, TXM build-only, `exclavecore.t8160` +229,376 B. Notes MIE strings/references relevant to A19/A20.
- **Demonstrated capability:** static diff/notes; 112705 DoS, 112507 reachability retracted; no KRW. Explicitly notes MIE/EMTE-class memory protections are A19/A20 features; documents that assuming “SPTM unchanged” from kernel `__DATA_SPTM` alone was wrong.
- **Relevance:** confirms that **27.2 also changed SPTM on T8160** (different size delta than T8122) and that A17 Pro lacks MIE/EMTE. It also supplies the `SPTM-820.40.24|2026-10-03` build stamp that matches our D84AP 27.2.1 binary.
- **Confidence:** static diff/notes **MEDIUM-HIGH**; no exploit **HIGH**.

### S-06 — `Arch087146/iOS-27.0.1-27.2-jailbreak-patch-analysis` (T8160/A20 Pro class)

- **Project/vuln:** Patch/diff analysis “Calif iOS 27.2 Patch Analysis” focused on SPTM/TXM/iBoot/kernel changes and MIE implications. `[REPOSITORY]`
- **Author:** Arch087146.
- **URL:** https://github.com/Arch087146/iOS-27.0.1-27.2-jailbreak-patch-analysis
- **Dates:** commit `df50273`, 2026-11-04.
- **Affected versions/SoCs:** iPhone19,2/T8160, 27.0.1 vs 27.2; 304 changed kexts; SPTM payload 1,261,600→1,327,136 B.
- **Subsystem:** SPTM, TXM, kernelcache, boot firmware.
- **Demonstrated capability:** static analysis only; claims (a) 27.2 adds IOMMU/DART page-table refcount parity (`iommu_read_refcnt`), (b) GMMU TLB-invalidation verification, (c) hibernation handoff page-count bound, (d) “MIE bypass surface is SPTM” on A20 Pro. No exploit code; encrypted cryptex DMGs not decrypted.
- **Relevance:** **Low for direct target** because it analyzes A20 Pro/T8160 and MIE (absent on A17 Pro), but its (a)/(b) observations align with our T8122 static findings and T8110/T8150 reports; treat its “MIE bypass surface” framing as inapplicable to A17 Pro unless proven.
- **Confidence:** static diff framing **MEDIUM**; A17 applicability **LOW**.
- **Open questions:** which listed SPTM changes exist in 27.2 T8122 vs only 27.2.1/T8160; whether “hibernation handoff bound” is T8160-specific.

### S-07 — `AzozzALFiras/iOS-Research` SPTM/TXM/Exclaves notes

- **Project/vuln:** Single-author corpus with SPTM/Exclaves notes, “SmartIO firmware plain arm64”, “SPTM bypass tag statistics 0/27232”, kread/SmartIO claims. `[REPOSITORY]`
- **Author:** AzozzALFiras.
- **URL:** https://github.com/AzozzALFiras/iOS-Research
- **Dates:** latest commit `476c91a`, 2026-12-08.
- **Affected versions/SoCs:** claims iPhone17,2 (A18 Pro class per root README) / documents inconsistently say A17 Pro/D94AP. Not iPhone16,2.
- **Demonstrated capability:** unverified; internal kread claims contradicted by flyingsquirrel’s 112477 analysis and inconsistent device identity; SmartIO/SPTM-bypass claims are static speculation with no device proof.
- **Relevance:** **Low**; use only as a reading list, not evidence. Note the term “SPTM bypass” here is not backed by any panic/counter anomaly.
- **Confidence:** **LOW** throughout.

### S-08 — `KexProofV4/V5` SPTM boundary notes

- **Project:** `Neural-type/kexproofv4`, `Neural-type/kexproofv5` (iPhone16,1/A17 Pro/T8122, 27.0.1). `[REPOSITORY]`
- **Relevance:** surfaces reachable inside container sandbox (IOSurface, IOMFB, GPU, AVE, Mscaler) mapped; **no** SPTM bypass or KRW; mentions hibernate/SPTM observations in reports only as reachability/entitlement context. Useful baseline for what an app can touch before any kernel/monitor bug.
- **Confidence:** telemetry **MEDIUM**, exploitability **LOW**.

## 3. 27.3 SPTM/Exclaves-relevant CVEs (Apple advisory 150141, released 2026-12-14)

These are **post-kernel** or post-KRW enablement issues; none provides a sandbox→kernel primitive by itself.

| CVE | Component | Apple impact wording | Credit | Meaning for 0x1Break |
|---|---|---|---|---|
| **CVE-2026-145396** | Secure Exclaves | “An attacker that has already achieved kernel code execution may be able to bypass kernel memory protections” (integer overflow) | Stefan Esser (Calif) | Post-KRW SPTM/Exclaves memory-protection bypass; would matter after a KRW primitive; fixed 27.3, plausible on 27.0.1. |
| **CVE-2026-145402** | Secure Exclaves | same post-kernel memory-protection bypass class (memory corruption) | Apple | Same; no public detail/PoC. |
| **CVE-2026-145421** | Secure Exclaves | privilege elevation (permissions issue) | Apple | Post-KRW enablement. |
| **CVE-2026-113926** | Kernel | “An app with arbitrary kernel read and write capability may be able to bypass Pointer Authentication” | Team PAC/BoB 15th, Adrien Sacco, xia0o0o0o (Nebula Security), et al. | PAC bypass requiring KRW first; relevant to post-exploitation chain; fixed 27.3. |
| **CVE-2026-145426** | AVEVideoEncoder | OOB write; “unexpected system termination or write kernel memory” | Anna Groza (@pwnlambda) of Calif.io, Franco Belman (Blackwing Intelligence) | Not SPTM but AVE entry candidate; see `VULNERABILITIES.md` V-10. |
| **CVE-2026-132409** | Kernel | UAF; app may gain root privileges | Paweł Płatek (Trail of Bits) | Entry/privilege primitive lead, no PoC. |
| **CVE-2026-132508** | Logging | race; unexpected termination or read kernel memory | Stefan Esser (Calif) | Kernel read lead, no PoC. |

**Assessment:** The 27.3 advisory confirms that even after 27.2, Apple’s Secure Exclaves/SPTM layer still needed fixes against a **post-KRW** attacker (Calif/Esser). This is consistent with the view that the modern chain requires (1) app-reachable kernel R/W, then (2) an SPTM/Exclaves/PAC bypass for persistence. **No public PoC or technical detail exists for any of these as of 2026-12-19** (GitHub API search for `CVE-2026-145426` returned 0 repos). Whether these bugs are reachable on 27.0.1/A17 Pro is unknown but version timing strongly suggests they are present (no backport evidence).

## 4. SPTM version matrix (summary; see `IOS_VERSION_PATCH_MATRIX.md` for full build table)

| SoC / device class | Source | 27.0.1 | 27.2 | 27.2.1 | 27.3 |
|---|---|---|---|---|---|
| **T8122 A17 Pro (target)** | our SHA-verified D84AP inputs | `820.0.22` | (not extracted locally; kernel `24B119`) | `820.40.24\|2026-10-03` (verified SHA, from 24B156) | not extracted |
| T8110 A15 | reyyanbereka | `820.0.22` | `820.40.23` (beta `24B5099f`) | — | — |
| T8150 A16 | IvanIVGrozny | `820.40.18` | `820.40.18` (b1, byte-identical) → `820.40.23` (b3) | — | — |
| T8160 A20 Pro | Cinder27 / Arch087146 | `820.0.22` (1,261,600 B) | `820.40.24` (1,327,136 B, +65,536) | — | beta `820.60.12` (Cinder27 per summary) |

Interpretation: **SPTM changed in 27.2 across all observed modern SoCs**, with different deltas/timings, adding DART/IOMMU/TLBI/GAPF hardening (class 6 index 40 on T8122). **T8122 is at `820.40.24` in 27.2.1** (same version string seen for T8160 in 27.2), reflecting SoC-specific build numbers; do not assume identical internals across T8122 and T8160 from the version string alone.

## 5. Bottom line for SPTM/PPL research

1. **No public SPTM/PPL bypass for A17 Pro/iOS 27.0.1 exists** as of 2026-12-19. Terminus/Revealer provides a KRW component (unreleased) while stating A14+ has no public SPTM bypass (Slopamine/Momentarius is A12/A13 only). Calif’s demo was on A20 Pro and its 27.3 SPTM/Exclaves CVEs are post-KRW.
2. **SPTM hardening in 27.2 (and 27.2.1 for T8122) is real and multi-vendor-corroborated**: per-entry locking + violation checks for the T8110-family DART GAPF accounting (our T8122 analysis, reyyanbereka T8110, lqvp/Arch087146 T8160), and TLBI verification on T8150 (IvanIVGrozny). These are not named in Apple’s public 27.2 advisory CVEs (no matching CVE text in our parsed advisories); they are hardening changes discovered by binary diff.
3. **Our local `sptm/` project remains static/host-only.** It has a verified trigger contract, host model, device skeleton and FILL list, but no live trigger, no KASLR, no bypass. Its main value is readiness if a DMA/kernel foothold ever exists, plus the falsifiable TBP-1 hypothesis (shared-map cross-state contention). It is **not** a path from a plain app to kernel R/W.
4. **The most promising SPTM-adjacent future work** is diffing 27.2.1 → 27.3 T8122 SPTM (and TXM/exclavecore) against CVE-2026-145396/145421/113926 to identify what Calif/Apple fixed, and determining whether T8122 27.0.1 truly has the `reyyanbereka`-described generic-refcount/TLBI weakness or only the GAPF accounting race we found.
5. **A17 Pro advantage/disadvantage:** MIE/EMTE absent means one fewer hardware protection layer after KRW than A19/A20 (possibly why Calif’s “applies to any 27.0.1” comment might help A17 Pro), but SPTM + TXM + PAC + Exclaves still stand; and the public 27.3 Exclaves bypass bugs may or may not be T8122-reachable.
