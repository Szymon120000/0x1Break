# ISRace — iOS 27.0.1 IOSurfaceRootUserClient registry UAF research

Research and diagnostic app for **CVE-2026-112477** on **iOS 27.0.1 (24A446)**,
targeting iPhone 15 Pro Max (iPhone16,2 / A17 Pro), with VM diagnostics on
`vresearch101`.

> **Status:** work in progress. ISRace is currently a diagnostic/instrumentation
> harness for the registry-node lifecycle race. It does **not** yet provide
> kernel read/write or a complete jailbreak.

## Repository layout

- `exploit/israce/` — Theos app source (`main.m`, `Makefile`, `Resources/Info.plist`)
- `tools/` — kernel disassembly helpers and host-side VM RAM/registry inspection tools
- `notes/iosurface_112477_patchdiff.md` — kernel patch diff, reverse-engineering offsets,
  lifecycle analysis, and experiment results
- `inputs/public/` — public reference material
- `build/` — signed diagnostic IPA builds

Apple kernelcaches, decoded kernel images, symbol maps, logs, and local build
artifacts are intentionally excluded from the repository.

## Current focus

The app tests whether a selector-17 registry registration can land after
`IOSurfaceRoot::remove_by_owner` runs during userclient teardown, leaving a
registry node owned by an inactive/freed `IOSurfaceRootUserClient`. See
`notes/iosurface_112477_patchdiff.md` for the full analysis and test log.

## Build

The app is built with Theos:

```sh
cd exploit/israce
make
```
