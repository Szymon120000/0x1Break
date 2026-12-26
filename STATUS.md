# PROJECT STATUS: **THIS DOES NOT WORK**

> [!CAUTION]
> **This repository contains unfinished security research only. It does NOT
> contain a working exploit, kernel read/write (KRW) primitive, KASLR leak,
> SPTM bypass, jailbreak, or usable payload.**

- Every claimed exploit path in this workspace either failed, was falsified, or
  remains an unverified hypothesis.
- Device crashes/panics are crash receipts, **not** proof of controllable memory
  corruption or exploitation.
- Static disassembly observations are not live exploitation results.
- No AppleAVE2 → KRW, IOSurface race exploit, or SPTM bypass is demonstrated.
- Original CVE-2026-112705 discovery credit belongs to **Calif / Chollima**.
- Per owner request, **Makefiles, IPAs, and compiled build outputs are not
  tracked in this repository**. Private credentials (`login.txt`) and multi-GB
  dyld shared-cache extracts are also excluded.

If you are looking for a working iOS 27.0.1 jailbreak or exploit, this
repository is **not** one.

> Exception: the `terminus-ipa/` directory (and this repository's Releases)
> contains an experimental unsigned Terminus-based IPA that reaches KASLR and
> kernel read/write on iOS 27.0.1 `24A446`; its RemoteCall overlay is still
> experimental. The statements above apply to the IOSurfaceRoot/AppleAVE2
> research app.

## Current local state (2026-12-19)

- **Installed test build:** locally rebuilt **0x1Break v0.3.1** (build 7),
  `build/0x1Break-0.3.1.ipa`, 135,235 bytes, SHA-256
  `54ac00b39bc61ed88e96e7f23d52fedbe14efa9f30144dac5ff7f551efcbbf9e`,
  installed with `tools/0x1break-install.py --singlethread` and running on the
  physical iPhone 15 Pro Max (pid 1381 at last check). The IPA remains local
  and untracked.
- **Latest live evidence:** under malformed `EncoderUsage=0` +
  `DPBRequirements(NumberOfFrames=0x80000000, AllocateRVRABuffers=true)` +
  `Quality=float:0.5`, two encodes returned `status=0` with callbacks carrying
  `status=0, sb=1` and output sizes `476` and `166` bytes (`complete ...
  ok=2 fail=0`). Follow-up `NumberOfFrames=2`/`20` runs (with
  `AllocateRVRABuffers` false or true) were cleanly rejected with callback
  `status=-17691` and kernel `AVE_CheckExternalInSurfaces:452 ... surface is
  not enough`; no panic occurred. See `all.md` §36.
- **What that means:** the malformed state is accepted and can produce real
  output in a controlled test, and the `-17691` path rejects ordinary DPB
  counts without a crash. It does **not** demonstrate controlled kernel
  read/write, a KASLR leak, an SPTM bypass, or a jailbreak. Remaining
  `client+9204` consumers and allocation/firmware-copy behavior are still
  being audited.
- **Subagents:** background research subagents are currently blocked by the
  provider free-usage limit and have returned no findings; ongoing work is
  local static/live analysis.
