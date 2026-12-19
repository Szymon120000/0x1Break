> [!WARNING]
> **THIS PROJECT DOES NOT WORK.** There is no working exploit, kernel read/write (KRW), KASLR leak, SPTM bypass, jailbreak, or usable payload in this repository. Everything here is unfinished security research, diagnostic code, and static/live evidence. Crashes and panics are not exploitation. Check `STATUS.md` for details.

# Documentation index

These documents describe the D84AP SPTM research project in plain English.
They are organized so a reader can start with the scope and conclusions, then
inspect the static evidence, runtime unknowns, and validation procedure.

| Document | Read this for |
| --- | --- |
| [../README.md](../README.md) | Project overview, directory map, quick commands, status, and non-claims |
| [exploit-model.md](exploit-model.md) | Plain-English explanation of the per-state vs per-entry GAPF locking change, what the host model simulates, and what remains unproven |
| [theoretical-bypass.md](theoretical-bypass.md) | Falsifiable bypass hypothesis, static/model/hypothesis labels, non-executed live validation protocol, and full runtime `FILL:` residue |
| [static-analysis.md](static-analysis.md) | Verified inputs, SPTM GAPF anchors and patchdiffs, violation resolver/tables, DeviceTree facts, SmartIO firmware semantic diff, and static queue/bootstrap/map-init/class-init findings |
| [smartio-dma-path.md](smartio-dma-path.md) | Static SmartIO kernel driver call trace, T8110 DART setup calls, DeviceTree mapper link, and firmware-vs-driver distinction |
| [fill.md](fill.md) | Every runtime-unknown `FILL:` field (including the six exploit-only fields), exact derivation procedure, known offsets, fail-closed policy, and unresolved bytes |
| [validation.md](validation.md) | Exact validation commands, check counts, determinism/path checks, sanitizer results, exploit-driver test coverage, and test limits |
| [../host/README.md](../host/README.md) | Host model APIs, hook phases, build/test commands, and modeled behaviors |
| [../device/README.md](../device/README.md) | Device-side skeleton layout, read-only probe plan, controlled 27.0.1 exploit driver and trigger contract, adapter contract, FILL table, and tests |

## Reading paths

- **If you have five minutes:** read the root README status section, then
  [exploit-model.md](exploit-model.md) "Bottom line first" and "What remains to
  be proven", and skim [theoretical-bypass.md](theoretical-bypass.md) status
  and falsifiers.
- **If you want to test or falsify the bypass idea:** read
  [theoretical-bypass.md](theoretical-bypass.md) criteria TBP-1/F1–F7 and its
  runtime `FILL:` residue before designing any live validation.
- **If you want to check the evidence:** read
  [static-analysis.md](static-analysis.md), then run `make validate` from
  `sptm/` and inspect `evidence/manifest.json`.
- **If you plan device-side integration:** read [fill.md](fill.md) and
  [../device/README.md](../device/README.md) before using any address or
  constant. The controlled exploit driver is host-tested only and requires a
  future validated trigger boundary; raw `kcall` into SPTM internal VAs is not
  assumed. The project has no live primitive or KASLR leak.
- **If you want to understand the SmartIO connection:** read
  [smartio-dma-path.md](smartio-dma-path.md); it separates the standalone
  SmartIO RTKit firmware from the kernelcache SmartIO/DART driver code.

## Scope reminder

Everything here is static analysis or host-side simulation. No live device was
used, no kernel read/write or KASLR leak exists in the project, and no
exploitability or protection-bypass claim is made. The controlled exploit
driver performs no direct writes and has only been exercised against a fake
trigger; no live trigger or counter anomaly is demonstrated. Queue/controller,
state lifecycle, map-init, bootstrap-instance, big bootstrap init, and
class-init findings are static-only and are not modeled by the host tests.
