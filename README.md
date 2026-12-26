<p align="center">
  <img src="assets/0x1break-logo.png" width="240" alt="0x1Break logo">
</p>

> [!WARNING]
> **THE IOSURFACEROOT / APPLEAVE2 RESEARCH APP DOES NOT WORK.** There is no working IOSurfaceRoot race exploit, AppleAVE2 controlled write, SPTM bypass, or jailbreak in the research app described below. Crashes and panics are not exploitation. Check `STATUS.md` for details.
>
> **Exception — experimental Terminus IPA:** the `terminus-ipa/` directory and this repository's Releases contain an unsigned `0x1Break` IPA built on Terminus's ANE HWX parser bug. It achieves KASLR recovery, kernel read/write, and the SpringBoard RemoteCall bouncing-logo overlay on iPhone 15 Pro Max (`iPhone16,2`, iOS 27.0.1 `24A446`). End-to-end overlay success was confirmed on device with **1.0.4** on 2026-12-26 (`overlay=PASS`); it remains experimental and may fail, panic, or reboot the device. Use at your own risk.

# 0x1Break — iOS 27.0.1 security research (CVE-2026-112477 & CVE-2026-112705)

## Terminus unsigned IPA — moved back into this repository

The unsigned `0x1Break` Terminus IPA was previously developed and released from the separate `Szymon120000/0x1break-terminus-ipa` repository. **It has been moved back into `Szymon120000/0x1Break`** (under [`terminus-ipa/`](terminus-ipa/)) because existing links still point to this older repository. All new CI builds, tags, and IPA releases now live here:

- **Releases / IPA downloads:** https://github.com/Szymon120000/0x1Break/releases
- **CI workflow:** [`.github/workflows/build-unsigned-ipa.yml`](.github/workflows/build-unsigned-ipa.yml) (builds on `macos-26`, unsigned, `arm64e`, bundles the exact 24A446 kernelcache)
- **Source and docs:** [`terminus-ipa/readme.md`](terminus-ipa/readme.md), [`terminus-ipa/demo/`](terminus-ipa/demo/)
- **Verified end-to-end (1.0.4, 2026-12-26):** on iPhone 15 Pro Max (`iPhone16,2` / `24A446`), KASLR + kernel R/W + SpringBoard lookup (`allproc` index 524, PID 37, `p_comm=SpringBoard`) + RemoteCall overlay completed with `RC DUO CALL overlay=PASS window=0x00000079a451fc00 image_view=0x00000079a9a41400 restore=outer-run-loop` and the bouncing 0x1Break logo visible on screen.
- The former `0x1break-terminus-ipa` repository is archived; its releases remain online for old links, but new builds are published here.

0x1Break is a research and diagnostic iOS app targeting the **IOSurfaceRootUserClient
registry lifecycle race** on **iOS 27.0.1 (24A446)**, primarily aimed at
**iPhone 15 Pro Max (iPhone16,2 / A17 Pro)**. The bug class was fixed in **iOS 27.2
(24B119)** by setting a sticky per-owner flag (`owner+0xf1`) in `remove_by_owner`
and rejecting later `register` calls for that owner under the same root lock.

> **Status: 0x1Break v0.3.1 (build 7) — no kernel read/write yet.**
> 0x1Break (pronounced *oxibreak*) is the new project identity. The app version
> history is **v0.1** (build 1, rebrand), **v0.2** (build 2, app icon),
> **v0.2.1** (build 4, AVE probe opt-in), **v0.2.2** (build 5, single-button
> AVE UI), **v0.3** (build 6, remote VT/AVE lab harness) and **v0.3.1** (build 7,
> lab callback status/byte counters and `float:`/`int:` scalar syntax). Bundle
> id `com.nottelling.israce` is kept for in-place upgrades. Earlier research-app
> GitHub Releases/tags were removed; earlier research builds remain in the git
> history and local-only ignored `build/` directory. (The Terminus IPA releases
> below are separate and are published from this repository.) The top-right app label is now `0x1Break v0.3.1`.
>
> The IOSurfaceRootUserClient line of work (CVE-2026-112477) proved the
> notification/walker pipeline end to end and measured teardown timing, but produced
> no stale node: target calls frozen across teardown were already past `__ipc++`, so
> finalize deferred and the sentinel survived until they drained. The remaining
> uncounted pre-`__ipc++` window (`filterForTask` → optional sandbox filter applier
> → `callExternalMethod`) has no identified attacker-tunable stall yet.
>
> **Confirmed kernel bug — CVE-2026-112705 (AppleAVE2).** Setting HEVC
> `NumberOfTemporalLayers` drives an unchecked `AVE_PSGen::Init` fill loop that
> writes `N` dwords of the small computed value `w24` starting at `client+0x4678`.
> `w24` depends on profile/DPB settings: the initial trigger profile produced
> `w24 = 1`, and `HEVC_MainStill_4_0` produces `w24 = 0`. With `w24 = 1`,
> `N = 16463` overwrites `client+0x147b0` (surface-pool slot 0) with `1`;
> encode-path cleanup then calls `AVE_SurfacePool::Uninit(0x1)` and panics on a
> write to `0x59` (reproduced twice with identical static fault sites at two
> different KASLR slides; extracted panic strings are in `notes/ave_panics/`).
> A second 2-entry fill loop writes `w24` into the 7284-byte SPS entries, and
> `N = 20067` faults at the mapped limit `client+0x18000`. Original
> discovery/reporting credit belongs to **Calif / Chollima**; this repository only
> reproduces and independently analyzes the bug. The primitive is a
> **fixed-start, small-constant fill** — not arbitrary read/write, with no
> controlled pointer/value write, no KASLR leak and no SPTM bypass yet.
>
> This repository does **not** yet contain a working kernel read/write primitive,
> KASLR leak, or jailbreak payload. It documents both what worked and every
> hypothesis that failed, so the next step does not repeat dead ends.

The app was built for a personal device on iOS 27.0.1 and tested in a local
`vphone-linux` VM reporting iPhone16,1 / D83AP / iOS 27.0.1 (`vresearch101`)
as well as by sideloading onto the physical iPhone 15 Pro Max. Prebuilt signed
diagnostic IPAs were produced locally during development, but they (and
Makefiles/build outputs) are no longer tracked in this repository; GitHub
Releases and tags are not published either. **This project still does not
work: there is no exploit, KRW, KASLR leak, SPTM bypass, or jailbreak.**

---

## Table of contents

1. [Quick start / building](#quick-start--building)
2. [The vulnerability](#the-vulnerability)
3. [Target, environment, and constraints](#target-environment-and-constraints)
4. [Kernel internals](#kernel-internals)
5. [Exploit strategy and why it is hard](#exploit-strategy-and-why-it-is-hard)
6. [CVE-2026-112705 — AppleAVE2 temporal-layer OOB (confirmed)](#cve-2026-112705--appleave2-temporal-layer-oob-confirmed)
7. [The 0x1Break app](#the-0x1break-app)
8. [Experiment history (ISRace v0.1 → v3.6)](#experiment-history-israce-v01--v36)
9. [VM testing and host-side tooling](#vm-testing-and-host-side-tooling)
10. [Repository layout](#repository-layout)
11. [Current blockers and next steps](#current-blockers-and-next-steps)
12. [Build hashes and artifacts](#build-hashes-and-artifacts)
13. [Scope / responsible use](#scope--responsible-use)

---

## Quick start / building

Prebuilt signed diagnostic builds and Makefiles for the research app are
intentionally **not** tracked in this repository. Earlier research-app GitHub
Releases and tags were removed; the source tree and git history are the
reference for earlier ISRace and 0x1Break research builds. The Terminus IPA in
`terminus-ipa/` is separate and is built and released from this repository. The last locally produced and installed diagnostic artifact was the
rebuilt **0x1Break v0.3.1** (`build/0x1Break-0.3.1.ipa`, 135,235 bytes, SHA-256
`54ac00b39bc61ed88e96e7f23d52fedbe14efa9f30144dac5ff7f551efcbbf9e`, locally
only). The project still does not work.
To build from source, the app is a plain Theos
application (`arm64`, iOS 15.0 deployment target) linking `UIKit`,
`Foundation`, `IOKit`, `IOSurface`, `CoreFoundation`, `VideoToolbox`,
`CoreMedia`, and `CoreVideo`.

```sh
cd exploit/0x1break
make
```

To package the debug build as an IPA:

```sh
cd ../..
rm -rf build/ipa_stage
mkdir -p build/ipa_stage/Payload
cp -R exploit/0x1break/.theos/obj/debug/0x1Break.app build/ipa_stage/Payload/0x1Break.app
cd build/ipa_stage
zip -qry ../0x1Break-X.Y.ipa Payload
```

The app version shown in the top-right corner is read from
`exploit/0x1break/Resources/Info.plist` (`CFBundleShortVersionString`) and rendered as
`0x1Break vX.Y`. When changing versions, bump both `CFBundleShortVersionString` and
`CFBundleVersion`.

### Sideloading over Wi-Fi with local signing

On Linux, `tools/0x1break-install.py` signs an IPA locally and installs it over
Wi-Fi by wrapping pinned Splice CLI `v1.0.0` and netmuxd `v0.4.4`. It requires a
paired/trusted iPhone with Wi-Fi sync enabled (pairing record in
`/var/lib/lockdown` by default), `libimobiledevice`/`libusbmuxd`/`libplist`, a
system CA bundle, and a C compiler once (to build a no-op libsecret shim that
stops Splice from persisting the Apple ID/password/session token in the
desktop keyring).

Put the Apple ID email on line 1 and password on line 2 of an untracked,
private file:

```sh
cd ~/27.0.1-jb
read -rp 'Apple ID: ' APPLE_ID
read -rsp 'Password: ' APPLE_PASS; echo
umask 077
printf '%s\n%s\n' "$APPLE_ID" "$APPLE_PASS" > login.txt
chmod 600 login.txt
```

Then run the installer (with no IPA argument it picks the newest
`build/0x1Break-*.ipa`):

```sh
./tools/0x1break-install.py build/0x1Break-0.2.2.ipa
```

The installer verifies/downloads the pinned helper binaries by SHA-256, builds
the libsecret no-op shim, starts or reuses netmuxd in shim mode, confirms the
device is visible over Wi-Fi, creates a CA bundle containing the system roots
plus the verified Apple Root CA, and drives

```text
splice-cli install -i --wifi --udid <udid> <ipa>
```

The Apple ID and password are fed over a pseudo-terminal and never printed;
when Apple asks for 2FA the installer prompts for the 6-digit code with echo
disabled and redacts the password, Apple ID, and code from all output. Use
`--team <TEAMID>` to skip the team picker. The default anisette server is
`https://ani.iloader.app`; if it has a transient failure, retry with
`--anisette-server https://ani.stikstore.app` or
`https://ani.jkcoxson.com`. Splice state lives under
`~/.local/state/0x1break-installer/sideloader` (mode `700`; `defaultAccount` is
scrubbed from `state.json` after each run). Existing pre-rebrand cache/state
directories under `israce-installer` and legacy `ISRACE_*` environment variables
are reused automatically when present. Never commit `login.txt` (it is in
`.gitignore`).

Verified on 2026-12-18: `ISRace-3.3.ipa`, `ISRace-3.4.ipa`,
`ISRace-3.5.ipa`, `ISRace-3.6.ipa`, `0x1Break-0.1.ipa`, `0x1Break-0.2.ipa`,
`0x1Break-0.2.1.ipa`, and `0x1Break-0.2.2.ipa` were each signed and installed
over Wi-Fi on the physical iPhone 15 Pro Max (iOS 27.0.1); Splice reports the
app healthy with a 7-day development profile. `0x1Break-0.1.ipa` introduced the
rebrand, `0x1Break-0.2.ipa` added the app icon, `0x1Break-0.2.1.ipa` added the
opt-in AVE launch behaviour, and `0x1Break-0.2.2.ipa` trims the UI to a single
`Run AVE (N=16463)` button. All keep bundle identifier
`com.nottelling.israce` for an in-place upgrade and target the same
Splice-renamed bundle `com.nottelling.israce.<TEAM_ID>`. After the in-place
v0.1 and v0.2 installs, the app was relaunched without reboot and passed Sanity,
Live Oracle, and Stale Oracle (no hit) in that order over the remote control
server. The v0.2.1 and v0.2.2 installs were also verified in place without a
reboot: v0.2.2 launched cleanly and the control server reported
`version=0.2.2`, `busy=0`, `running=-`. Apple did not prompt for 2FA on the
2026-12-18 installs, so the automated install path completed without manual
input; the installer still supports interactive 2FA or `--twofa-fifo` when
Apple requests it.

### Autonomous update, relaunch, and checks (v3.5+)

`tools/0x1break-deploy.py` chains build, Wi-Fi install, automatic app relaunch,
and remote checks without rebooting the phone or manually reopening 0x1Break:

```sh
./tools/0x1break-deploy.py --build --host <iphone-ip> \
    --checks sanity,live,stale,v33
./tools/0x1break-deploy.py --skip-install --host <iphone-ip> --checks v33=64
./tools/0x1break-deploy.py --skip-install --skip-launch --checks sanity
```

What it does:

- `--build` runs Theos `make` in `exploit/0x1break`, packages
  `build/0x1Break-<CFBundleShortVersionString>.ipa`, and prints its size/SHA-256.
  Without `--build`, `--ipa` selects an IPA or the newest `build/0x1Break-*.ipa`
  is used.
- Installation is delegated to `tools/0x1break-install.py`, so credentials stay
  in the private `login.txt` file and are redacted by the installer. The
  wrapper never reads or prints credentials.
- After install it discovers the signed app's installed bundle ID (Splice
  renames it to `com.nottelling.israce.<TEAMID>`, e.g.
  `com.nottelling.israce.<TEAM_ID>`) through InstallationProxy, then
  relaunches it with pymobiledevice3 `developer dvt launch --userspace` over an
  in-process, no-root userspace RSD tunnel. This needs Developer Mode enabled
  and the Wi-Fi-paired device visible through netmuxd (the installer starts or
  reuses netmuxd); no Developer Disk Image mount is needed for DVT on iOS 17+.
- If pymobiledevice3 is unavailable, the wrapper bootstraps pinned
  `pymobiledevice3==11.78.1` into
  `~/.cache/0x1break-installer/pymobiledevice3-venv` (reusing an existing
  `israce-installer` cache when present) using `uv` when present (falling back
  to `venv`/`pip`). Override with `--pymobiledevice3`,
  `OX1BREAK_PYMOBILEDEVICE3`, or legacy `ISRACE_PYMOBILEDEVICE3`.
- It waits for `tools/0x1break-ctl.py`'s `PING` to report the installed version,
  then runs each requested check sequentially through `0x1break-ctl.py`
  (`name` or `name=arg`, e.g. `v33=64`) and returns nonzero if any fails.
- Installer stdio is inherited, so interactive 2FA remains available when
  needed and `--twofa-fifo` is passed through for non-TTY automation.

Verified on 2026-12-18 with v3.5, v3.6, 0x1Break v0.1, and 0x1Break v0.2: the wrapper installed
the IPA over Wi-Fi, relaunched the renamed bundle via DVT, observed the expected
`OK PONG version=...` from the control server, and ran `sanity,live,stale` (plus
`v33` for the ISRace builds) remotely, with no reboot or manual app open.

On the VM the helper is:

```sh
/mnt/vphone/vphone-linux/tools/install-ipa.py build/0x1Break-X.Y.ipa \
    --launch com.nottelling.israce --cid 3
```

The app writes a full log to its Documents directory, e.g. on the VM:

```text
/var/mobile/Containers/Data/Application/<UUID>/Documents/0x1break.log
```

`UIFileSharingEnabled` is set so the log/IPA can also be retrieved through the
Files app. In **0x1Break v0.2.2** the UI exposes only the red
`Run AVE (N=16463)` button; a normal launch never triggers the AVE bug. The
older IOSurface race routines are still compiled into the source and remain
reachable through the control server (`run sanity`, `run live`, `run stale`,
`run v33 ...`, etc.), but their buttons are hidden. On a fresh session using the
control server, the historical order is Sanity → Live Oracle → Stale Oracle;
for the normal-close window test use Sanity → Live Oracle → Stale Oracle →
`v33 32`. Reboot the phone before fresh race tests when practical to clear old
registry nodes. AVE tests are separate: `run ave <n> [profile]` (or the UI
button) explicitly starts the AppleAVE2 trigger and can panic the kernel.
Updates/relaunches through `tools/0x1break-deploy.py` do not require a reboot or
manual reopen. On a fresh VM boot with the older builds, `run hold` populates
the persistent helper before starting host-side monitoring so the registry root
and page tables can be located.

---

## The vulnerability

> **Bug discovery / credit:** The 27.0.1→27.2 kernelcache diff, the
> `IOSurfaceRoot` registry race mapping, and the exploit experiments in this repo
> are this project's own independent work unless noted otherwise. We do **not**
> claim to be the original reporter of CVE-2026-112477. The CVE ID is used as the
> public tracking label; if an external iOS researcher or team is credited for
> CVE-2026-112477, that credit belongs to them. We found no public attribution
> tying the CVE to this specific function, so this note will be updated if
> better public information confirms either an external discoverer or that this
> independent analysis was first.

**CVE-2026-112477** is a race in `IOSurfaceRoot`'s registry of async-method/notifier
nodes (`IOSurfaceRoot::register` and `IOSurfaceRoot::remove_by_owner`).

Each `IOSurfaceRootUserClient` (UC) can register nodes in a root-owned linked list
through selector **17** (async-only). Each node records `owner = <calling UC>` at
`node+0x58`. When the UC is torn down — via normal `IOServiceClose` or after its
last user send right is dropped (`mach_port_deallocate`) —
`IOSurfaceRootUserClient::stop` calls `remove_by_owner(root, self)` to unlink
every node owned by that UC.

The race is:

1. A selector-17 call is in flight while the UC is being closed.
2. The call registers its node **after** `remove_by_owner` has already swept the
   list for that owner.
3. The UC eventually finalizes and is freed, but the registry node survives with a
   dangling `owner` pointer.

Later, `IOSurfaceRoot::walker` iterates the registry and calls
`_sendAsyncResult64` using fields from the surviving node and the dangling owner.
If the owner address is reclaimed by a live UC (or a controlled same-bucket object),
the walker can deliver a notification containing stale-node data. This is the path
toward a stale notification and possibly an information leak via uninitialized node
fields.

### Patch diff: iOS 27.0.1 → 27.2

Kernelcache comparison (`27.0.1 24A446`, xnu-13432.2.10~2 vs `27.2 24B119`,
xnu-13432.42.3~28):

- `IOSurfaceRoot::register` (`0xa0253c0` in 27.0.1):
  - 27.2 adds, under the root node-list lock, a check of a sticky byte at
    `owner+0xf1` (the owner UC argument, not the root object); if set it returns
    `kIOReturnNotAttached` (`0xe00002d8`).
  - 27.0.1 has no `+0xf1` access/check in either function.
- `IOSurfaceRoot::remove_by_owner` (`0xa025634` in 27.0.1):
  - 27.2 sets `owner+0xf1 = 1` under the same lock, before unlinking the owner's nodes.
- `IOSurfaceRootUserClient::stop` (`0xa02a5ac` in 27.0.1):
  - 27.0.1 order: clear `+0xf0` started flag → `client_stopped(root,self,task)`
    (`0xa027be0`) → root task-cleanup (`0xa024380`) → `remove_by_owner(root,self)`
    (`0xa02a65c`) → `super::stop`.
  - 27.2 reorders `remove_by_owner` to the **start** of `stop`, so the sticky flag
    is set before other teardown actions.

The intended fix is a one-way “registry closed for this client” flag: once removal
has happened, no later `register` is allowed to insert a node for that UC.

---

## Target, environment, and constraints

- **Physical target:** iPhone 15 Pro Max, `iPhone16,2`, `D84AP`, A17 Pro
  (`H15.h`), iOS 27.0.1 build `24A446`.
- **No MTE:** A17 Pro does not define `HAS_MTE` (and the local VM target also
  appears to lack MTE). A freed `owner` pointer is therefore not deterministically
  caught by a tag mismatch; memory can be read as long as it is mapped. MTE-based
  traps used in some public notes are not a reliable signal here.
- **XNU typed allocator:** `IOSurfaceRootUserClient` uses a typed kalloc view
  (`0xfffffff0081f1370`, size `0x148`, bucket 368 in the 27.0.1 kernelcache).
  Registry nodes use a separate typed view (`0xfffffff0081f0ff0`, size `0x60`,
  bucket 96).
- **Same-type reclaim:** opening replacement `IOSurfaceRootUserClient`s is the
  natural reclaim of a freed victim UC. Cross-type reclaim would need an object in
  the same bucket-368 zone with useful fields at `+0xd8`, `+0x108`, `+0x110`, and
  `+0x118`; none is confirmed.
- **Owner lookup after reclaim:** to make the walker dispatch a wake, the
  replacement UC must have a valid handle table containing the surface ID used by
  the walker (`[surface+0x10]`), so selector 4 is used to bind the trigger surface
  ID to every replacement UC.
- **KASLR:** no kernel base/pointer leak has been obtained yet. Uninitialized node
  qwords (`ref3..ref7`) are a candidate leak if a stale node can be made to fire.

---

## Kernel internals

### Selector dispatch

Root UC dispatch table entry `T1` at `0xfffffff0081ee890`, stride `0x28`. Raw
function pointer low32 + fileset base `0xfffffff007004000`.

| sel | thunk / fn | scalar in | struct in | scalar out | struct out | async |
|----|----|----|----|----|----|----|
| 0  | `0xa0283e4` `s_create_surface` | 1 | variable (`0xffffffff`) | 0 | `0xc68` | 0 |
| 4  | `0xa0285fc` → `0xa02b180` | 1 | 0 | 0 | `0xc68` | 0 |
| 14 | `0xa028b24` → `0xa02c6cc` | 2 | 0 | 0 | 0 | 0 |
| 15 | `0xa028b38` → `0xa02c7e0` | 2 | 0 | 0 | 0 | 0 |
| 17 | `0xa028bc4` → `0xa0253c0` | 0 | 24 | 0 | 0 | 1 |
| 18 | `0xa028bec` → `0xa0254c4` | 0 | 24 | 0 | 0 | 0 |

#### Selector 17 — register

- Requires `args->asyncReference != NULL` (async only), else `kIOReturnBadArgument`.
- Input `structureInput[3] = {in0, in1, in2}` (24 bytes).
- Takes root registry lock `root+0x150` (`0xa03910c` → `0xa7e5fe0`).
- Scans list head `root+0x188` (tail `root+0x190`). Duplicate if
  `node+0x20 == in1 && node+0x58 == self`, returning `0xe00002bd`.
- Allocates a `0x60` node from the typed kalloc view and inserts it.
- In 27.2, checks sticky `owner+0xf1` under the same lock and refuses.

#### Selector 18 — unlink

- Takes the same root lock, matches `node+0x20 == structureInput[1] &&
  node+0x58 == self`, unlinks and frees the node. It cannot unlink another owner's
  node.

#### Selectors 14/15 — lock/unlock surface

- `scalarInput` is `uint64_t[2]`: `in[0] = surfaceID`, `in[1] = category` (0 or 1).
- Calls `getSurfaceClient(self, handle, &client)`, then
  `IOSurface::increment_use_count_for_category` (`0xa012a50`) /
  `decrement_use_count_for_category` (`0xa012b9c`).
- Unlock to zero triggers the registry walker inline.

#### Selector 4 — bind a surface ID into a UC

- `scalarInput[0] = surfaceID`; `structureOutput` must be `0xc68` bytes.
- For a fresh UC, `count=0` so the surface is not yet bound. Calls
  `IOSurfaceRoot::find_surface(root, id, task, uc)`, creates an
  `IOSurfaceClient`, sets the handle, adds the client buffer, and fills the output.
  - `output+0x18` (u32) = surface ID (`client+0x38`, copied from `IOSurface+0x10`).
- `find_surface` checks the surface's owning task (`surface+0x170`) against the
  current task and rejects mismatches unless the caller already has the handle
  bound.

### Registry node layout (`0x60` bytes, bucket 96)

| offset | contents |
|----|----|
| `+0x00` | next |
| `+0x08` | prev |
| `+0x10` | reference[0], overwritten by kernel with `wake_port \| 1` (`kIOUCAsync64Flag`) |
| `+0x18` | `in0` |
| `+0x20` | `in1` (key) |
| `+0x28..+0x48` | **uninitialized kernel heap** (5 qwords, exposed as `ref3..ref7`) |
| `+0x50` | `in2` |
| `+0x58` | owner `IOSurfaceRootUserClient *` |

### Object layouts

`IOSurfaceRoot`:

- `+0x140` surface-ID lock, `+0x150` registry-list lock
- `+0x188` registry head, `+0x190` registry tail
- `+0xd0` surface array, `+0xd8` count, `+0xe0` cached free index
- `+0xe8` free bitmap, `+0xf0` bitmap qwords

`IOSurfaceRootUserClient` (size `0x148`, bucket 368, typed view `0xfffffff0081f1370`):

- `+0xd8` lock used by walker dispatcher
- `+0xe0` second lock, `+0xe8` root, `+0xf0` started flag
- `+0xf8` PAC-signed task pointer
- `+0x108` handle array base, `+0x110` handle count, `+0x118` token OSObject
- `+0x138` object

`IOSurface` / `IOSurfaceClient`:

- `IOSurface`: surface ID at `+0x10`; owner task at `+0x170`.
- `IOSurfaceClient`: surface ID at `+0x38`, PAC-signed `IOSurface*` at `+0x40`.

### Walker and async notification

`IOSurface::decrement_use_count_for_category` (`0xa012b9c`) invokes
`IOSurfaceRoot::walker(root, 0, surface)` (`0xa012cb0` → `0xa0255c0`) when a
per-category use count reaches zero.

1. `walker` locks `root+0x150`, iterates all nodes from `root+0x188`, and for each
   node calls dispatcher `0xa02f218(owner=[node+0x58], node, 0, handle=[surface+0x10])`.
   The walker does **not** verify that `owner` is still alive.
2. Dispatcher locks `owner+0xd8`, calls `getSurfaceClient(owner, handle, &client)`
   (`0xa02eb9c`), then unlocks.
3. `getSurfaceClient` rejects `handle==0` or `handle >= owner->count` (`+0x110`);
   indexes `base + handle*8`; authenticates the slot using `owner+0x118` as the
   token; returns the `IOSurfaceClient*`.
4. On success, dispatcher calls `_sendAsyncResult64` (`0xaf6592c`) with
   `msgh_id = 53` and two args (`0`, `handle`).

Notification body layout for a 64-bit task (`ref[0]` carries the async flag bit):

| user offset | field |
|----|----|
| `+0x00` | `msgh_bits` (u32) |
| `+0x04` | `msgh_size` (u32; 120 for 2 args) |
| `+0x08` | remote port |
| `+0x0c` | local port |
| `+0x10` | voucher |
| `+0x14` | `msgh_id = 53` |
| `+0x18` | body size = `4 + numArgs*8` (20) |
| `+0x1c` | notification type = 150 |
| `+0x20` | reference[0] = 0 |
| `+0x28` | reference[1] = `node+0x18` = `in0` |
| `+0x30` | reference[2] = `node+0x20` = `in1` |
| `+0x38..+0x58` | reference[3..7] = `node+0x28..+0x48` (5 uninitialized qwords) |
| `+0x60` | result (u32) = 0 |
| `+0x64` | arg0 (u64, unaligned) = 0 |
| `+0x6c` | arg1 (u64) = surface handle/ID |
| `+0x74` | 4 bytes trailing padding |

The oracle uses `in0 = 0x4F5241434C450001` (`"ORACLE\x00\x01"`) as a marker,
`in1` as a per-call key carrying a 16-bit tag, and `in2 = 0xEF01`. A valid wake
shows `id=53`, `type=150`, `ref1=MARKER`, `ref2=key`, `arg1=surface ID`.

### Teardown lifecycle (critical)

- `IOSurfaceRootUserClient::start` (`0xa02a458`) sets
  `IOUserClientDefaultLocking`, `IOUserClientDefaultLockingSetProperties`, and
  `IOUserClientDefaultLockingSingleThreadExternalMethod` properties on the UC.
  **Corrected (v3.0 analysis):** `is_io_service_open_extended`
  (`0xaf6a308`) reads them and sets flags byte `+0x9b` by comparing against
  `kOSBooleanFalse`. `start` hardcodes `DefaultLocking=false`,
  `SingleThread=false`, `SetProperties=true`, yielding `+0x9b=0x32`:
  `uc2022=1`, `defaultLocking=0`, `singleThread=0`, `setProperties=1`,
  `opened=1`. Therefore external method calls and close take **no** UC IPC
  lock (`callExternalMethod` selects `kIPCLockNone`) and every in-flight
  caller increments `__ipc` immediately.
- **Normal close path** (`is_io_service_close`): CASes `closed` 0→1, calls
  `ipcEnter(kIPCLockWrite)` — with `defaultLocking=0` this takes no UC lock but
  still increments `__ipc` for the closer — calls `clientClose()` (which
  dispatches to `terminate(0)`), then `ipcExit(kIPCLockWrite)`.
- **No-more-senders path — structurally dead for this race** (last send right
  dropped with `mach_port_deallocate`): `ipc_notify_no_senders_prepare/emit` →
  `iokit_connect_no_senders` → `clientDied` → `clientClose(0)`. This path does
  **not** call `ipcEnter`, so the teardown thread itself is not counted in
  `__ipc`. However, every in-flight Mach call to the connection port increments
  `ip_srights` in `ipc_kobject_copyin` via `ipc_port_copy_send_any_locked` and
  only releases that destination send right after the MIG handler returns
  (`ipc_kobject_server`). Therefore the last send right cannot be released —
  and no-senders teardown cannot fire — until every in-flight selector-17 call
  has already finished. v3.0–v3.2 targeted a window that cannot exist.
- `terminate(0)` marks the service inactive and queues the async terminate worker;
  the worker later executes `IOSurfaceRootUserClient::stop` (`0xa02a5ac`).
- `terminatePhase1` writes `+0x48` state: `(byte&0xe0)|0x01` (sets inactive bit 0,
  clears bits 1–4). `IOService::getState()` (vtable `+0x298`, `0xaee315c`)
  reads the word at `+0x48`; the inline `isInactive()` tests bit 0.
- `ipcExit` decrements `__ipc` (`+0x9c`); when it reaches zero with the service
  inactive and `__ipcFinal` (`+0x9a`) pending, finalize is scheduled.
- `finalizeUserReferences` under `gIOObjectPortLock` sets
  `uc->__ipcFinal = (uc->__ipc != 0)` and queues finalize immediately when
  `__ipc == 0`.
- **Result on normal close:** phase 2 sees at least the closer's counted
  `__ipc`, sets `__ipcFinal=1`, and waits for all counted selector-17 callers to
  drain before `stop`/`remove_by_owner` runs. In v2.9 every hammer caller was
  counted before phase 2 ran, so `remove_by_owner` swept all nodes after drain.
- **Real remaining window on normal close:** `IOServiceClose` calls `ipcEnter`
  and returns after `terminatePhase1`/phase-1 bookkeeping (port disabled,
  callers cannot enter through the name any more), while finalize waits for
  counted calls. A caller that has already passed the outer port lookup/retain
  (`0xa90e268` → helper `0xa90b25c`) and the MIG size/`CHECK()` stage, but has
  not yet executed `callExternalMethod()`'s `__ipc++` (`0xaf6c398`), is not
  seen by phase 2's `__ipc == 0` check. If it is preempted long enough for
  finalize/`stop`/`remove_by_owner` to run, its later `register` can insert a
  node after the sweep. 27.2's sticky `owner+0xf1` flag closes exactly this
  window. The window includes inner async method setup, optional OOL descriptor
  creation, `filterForTask`, and optional filter applier; it is small and not
  yet known to be attacker-widenable.
- In addition, `terminatePhase1` synchronously destroys user references/port
  rights, so after `IOServiceClose` or the final `mach_port_deallocate` the
  connection name is dead; no new selector call can enter through that port. Only
  calls already in flight in the kernel can still reach `register`.

This ordering was the central finding that invalidated several earlier race
designs (v0.2–v2.4): late calls existed, but cleanup ran after them.

### Pre-`__ipc++` async path (post-v3.6 static analysis)

XNU 12377.121.6 and the 27.0.1 kernelcache give this order for the uncounted
part of a selector-17 call:

1. `CHECK(IOUserClient, connection, client)` — outer port lookup/retain.
2. `reference[0] = wake_port | kIOUCAsync64Flag`; OOL descriptor setup
   (`withAddressRange`; cannot be slow for selector 17 — see §16 of the notes).
3. `IOStatisticsClientCall()`.
4. `client->filterForTask(current_task(), 0)` — fast path is a `casa` on the
   per-UC `filterLock` owner word at `UC+0xc8` (200 decimal; lock struct at
   `UC+0xc0`, slow path `0xa7e600c`); it walks
   `reserved->filterPolicies` (`[UC+0x88]->[+8]`) comparing each entry's task.
5. Optional `io_filter_applier(type=2, selector=17)` for async external
   methods, called after `filterLock` is released.
6. `client->callExternalMethod()` (`0xaf6c324`): flags byte `UC+0x9b` is `0x32`
   (`uc2022=1`, `defaultLocking=0`, `singleThread=0`), so selector 17 uses
   `kIPCLockNone` and does not take the UC rwlock; `ldadd w20,w8,[UC+0x9c]`
   (`0xaf6c398`) is the `__ipc++`, async dispatch is at `0xaf6c3d4`, and
   `ipcExit` is at `0xaf6c414`.

`is_io_service_close` uses `ipcEnter(kIPCLockWrite)` and `clientClose()`, which
is why the closer is counted in `__ipc` and why a selector-17 caller must be
stuck between steps 1 and 6 for phase 2 to observe zero.

Static decode of the filter callbacks:

- `iofilter_resolver` (`0xa531bec`) resolves the task's sandbox state through a
  helper chain (`0xa56ad24`→`0xa85af78`, `0xa56ac84`→`0xaca7e74`,
  `0xa56acb4`→`0xa81fe8c`→`0xa85b9c0`, `0xa534048`), returns
  `kIOReturnUnsupported` (`0xe00002c7`) when no state/policy exists, and
  otherwise calls `sb_evaluate_internal(state, 68, ...)`. A successful result
  fills an `IOUCFilterPolicy` with three fields (`+0`, `+8`, `+16` for types
  1/2/3).
- `iofilter_applier` (`0xa5319f8`) maps type 1/2/3 to sandbox operations
  206/205/207 (type 2 uses policy field `+8`), resolves state through the same
  helper chain, and calls `sb_evaluate_internal` via wrapper `0xa554100` /
  context invoke `0xa5541a0`. Errors log `%s: evaluate returned error %d`
  (`0xfffffff007a70cd4`).
- `sb_evaluate_internal` (`0xa54c370`) starts with helpers `0xa54bc48` and
  `0xa54af60` and dispatches the sandbox operation; op 68/205/206/207 handlers
  and the runtime values of global slots `0xfffffff00828a800`,
  `0xfffffff00828ab08`, and `0xfffffff00828ab48` (raw zero in the decoded
  cache) still need to be resolved.

No attacker-tunable slow point in `filterForTask`/`io_filter_applier` has been
identified yet. The open questions are whether an ordinary sandboxed app's
`IOSurfaceRootUserClient` gets a nonzero policy at runtime and whether the
type-2/applier path contains shared locks, allocations, or policy work that can
be held or contended to stretch the pre-`__ipc++` window.

---

## Exploit strategy and why it is hard

The intended primitive is a surviving registry node with a dangling `owner`
pointer:

1. Race selector 17 against victim teardown. Normal `IOServiceClose` counts the
   closer in `__ipc` and returns after phase 1 (disabling the port) while
   finalize waits for already-counted callers. The only window is a caller that
   passed the outer lookup/`CHECK()` but has not yet bumped `__ipc` when phase 2
   observes zero; the goal is for that caller's `register` to run after
   `remove_by_owner` swept the list. The no-more-senders path cannot provide
   this window because in-flight calls hold send rights across the handler.
2. Reclaim the freed `victim` slot with a live replacement `IOSurfaceRootUserClient`
   and bind a known surface ID to it via selector 4.
3. Trigger the walker via selector 14/15. The walker visits the stale node, uses
   the reclaimed owner address, finds the bound handle, and sends a level-triggered
   notification (`id=53`) whose `ref2` is the old node key and whose `ref3..ref7`
   leak node-heap bytes.

What has been proven:

- Selector 4 binding, selector 17 registration, selector 14/15 walker dispatch,
  and correctly parsed `id=53`/`type=150` notifications all work on VM and device.
- Opening 16,384 helper nodes, hammering selector 17, closing, spraying, binding,
  and walking can all be done without panics on the physical device and VM.
- Host-side RAM monitoring confirms registry nodes are inserted during the storm
  and removed in one batch at the end of teardown.
- Dropping the last victim send right via `mach_port_deallocate` reaches
  no-more-senders teardown, returns `0x0`, and disables the port synchronously
  (v3.0 baseline, VM).

What has **not** been achieved:

- Making `register` run after `remove_by_owner` while the UC still has a live
  registry entry. All normal-close designs have every in-flight selector-17
  caller counted in `__ipc` before cleanup's zero check, except for the small
  uncounted lookup/`CHECK()` → `__ipc++` window; the v3.0–v3.2 no-more-senders
  race was disproved structurally and produced no stale node on device.
- Keeping a connection name usable after teardown: an extra SEND right only lasts
  until close, `mach_port_extract_right(COPY_SEND)` returns the same port name,
  and all post-close selector calls return `0x10000003`
  (`MACH_SEND_INVALID_DEST`).
- Confirming a stale node surviving cleanup, reclaiming its owner with a bound
  replacement UC, and receiving a stale notification.
- Any kernel pointer/KASLR leak or kernel read/write primitive.

---

---

## CVE-2026-112705 — AppleAVE2 temporal-layer OOB (confirmed)

**Credit.** Original discovery and reporting of CVE-2026-112705 belongs to
**Calif / Chollima**. This section is 0x1Break's independent reproduction,
static analysis, and panic documentation on a personally owned device. 27.2
(24B119) fixes the bug; Apple's security notes describe the impact as
"unexpected system termination".

**Target.** iPhone 15 Pro Max (`iPhone16,2`, A17 Pro), iOS 27.0.1 (24A446),
kernel `xnu-13432.2.10~2`, AppleAVE2 `913.43.1`, SPTM `820.0.22`. Triggered
from the app via VideoToolbox using `EncoderUsage=1`, `RCMode=20`,
`NumberOfTemporalLayers=N`, a 1280×720 HEVC encode, and an optional profile
(`HEVC_MainStill_4_0` in the current safe sweeps). The operation is lab-only:
normal app launch never runs it; it requires the UI button, `RUN ave`, or
explicit `--ave-autorun`/`OX1BREAK_AVE_AUTORUN=1`.

**Current status.** A deterministic kernel panic and a controlled
small-constant overwrite inside the AVE client object are confirmed. There is
still **no arbitrary kernel read/write, no controlled pointer/value write, no
KASLR leak, and no SPTM bypass**.

### Client settings copy and 27.0.1 fill loops

`AVE_HEVC_CheckInfo` on 27.0.1 has no bounds check for the HEVC VPS
temporal-layer count before the encoder consumes it. `AVE_Client_Verify` copies
the user session-settings blob (`pInfo`) into the AVE client object. The 27.0.1
layout relevant to the overwrite is:

| Source `pInfo` | Destination `client` | Size / meaning |
|---|---|---|
| `+0..1471` | `+6976..8447` | 1,472-byte region |
| `+1472..5279` | `+3160..6967` | 3,808-byte region |
| `+5280..5555` | `+8448..8723` | 276-byte region |
| `+5556..6263` | `+8724..9431` | 708-byte region |
| `+6264..17223` | `+14168..25127` | 10,960-byte VPS-like blob |
| `+17224..31791` | `+25128..39695` | two 7,284-byte HEVC SPS entries (stride 7,284) |
| `+31792..48943` | `+39696..56847` | two 8,576-byte blobs (stride 8,576) |
| `+48944..51959` | `+56848..59863` | 3,016-byte blob |
| `+51960..75983` | `+59864..83887` | 24,024-byte blob |
| — | `+83888..83911` (`+0x147b0..0x147c7`) | three 8-byte surface-pool slots (end of client at `+0x147c8`) |

`AVE_PSGen::Init` (`0xfffffff0086877f4`) computes `w25` from
`AVE_Work_Enc_CalcRefNum(...)` (16-capped) and then

```text
w24 = min(w25, max(HEVC_CalcMaxDpbSize(profile, level, ...), 1) - 1)
```

with `HEVC_CalcMaxDpbSize` at `0xfffffff0087325ac`. The initial crashing run
produced `w24 = 1`; `HEVC_MainStill_4_0` produces `w24 = 0`. The fill value is
therefore a small profile/DPB-dependent constant (bounded 0..15), not an
arbitrary value and not always `1`.

Two fill loops then write `w24`:

1. **Loop 1** (`0xfffffff008687a2c..0xfffffff008687a4c`) starts at
   `client+0x4678` (18,040) and is a **do-while**. It loads
   `w11 = [client+14176]` (`client+0x3760`, VPS+8), which is `N-1` in the
   observed path, and stores `w24` at consecutive dwords while `x12 <u w11`.
   Thus it writes exactly `w11+1 = N` dwords. In the initial trigger profile
   (`w24=1`), `N=16463` writes indices `0..16462`, the last landing at
   `18040 + 4*16462 = 83888 = 0x147b0`, the low dword of surface-pool slot 0.
2. **Loop 2** (`0xfffffff008687a54..0xfffffff008687a98`) is an unrolled
   **two-entry sequence**, each entry with stride 7,284:
   - Entry 0 at `client+25128` (`0x6228`): count `[entry0+8] = client+0x6230`;
     destination `entry0+508 = client+0x6424`.
   - Entry 1 at `client+32412` (`0x7e9c`): count `[entry1+8] = client+0x7ea4`;
     destination `entry1+508 = client+0x8098`.
   - Each entry writes `count+1` dwords of `w24`. Entry 1 executes only when
     the loop-1 count `w11 = N` is odd (`tbnz w11, #0`); the second iteration
     clears the entry index so it runs once.

Key overwrite thresholds on the loop-1 path (all writes start at `client+0x4678`):

| `N` | First new field reached |
|---|---|
| 1,775 | `entry0+8` (`client+0x6230`, entry-0 loop-2 count) |
| 3,596 | `entry1+8` (`client+0x7ea4`, entry-1 loop-2 count) |
| 5,415 | first 8,576-byte blob start (`client+0x9b10`) |
| 7,559 | second 8,576-byte blob start (`client+0xbc90`) |
| 9,703 | 3,016-byte blob start (`client+0xde10`) |
| 10,457 | 24,024-byte blob start (`client+0xe9d8`) |
| 16,463 | surface-pool slot 0 low dword (`client+0x147b0`) |
| 20,066 | last dword inside the mapped client region (`client+0x17ffc`) |
| 20,067 | first dword past the mapped region (`client+0x18000`) — panic |

Loop 2 entry 0's `count+1` dwords reach `entry1+8` when the entry-0 count is
at least 1,696. The 27.2 checks on the SPS and 8,576-byte entries (below) are
the validation that those counts/fields never received in 27.0.1.

### Panic receipts

Runtime addresses equal static AppleAVE2 addresses plus the kernelcache slide.
The initial profile (`w24=1`) produced two identical panics at `N=16463`; a
later run at `N=20067` hit the mapped boundary.

| | Panic 1 | Panic 2 | Panic 3 |
|---|---|---|---|
| Report timestamp (local) | 2026-12-18 17:54:08 | 2026-12-18 18:41:41 | 2026-12-18 20:57:33 |
| Boot session UUID | `<BOOT_SESSION_UUID>` | `<BOOT_SESSION_UUID>` | `<BOOT_SESSION_UUID>` |
| KASLR slide | `0x3c800000` | `0x37034000` | `0x318bc000` |
| CPU / process | CPU 5 / pid 492 `videocodecd` | CPU 4 / pid 489 `videocodecd` | CPU 3 / pid 527 `videocodecd` |
| Trigger | `N=16463`, `w24=1` | `N=16463`, `w24=1` | `N=20067` |
| Fault PC (runtime) | `0xfffffff044d79428` | `0xfffffff03f5ad428` | `0xfffffff039f43a3c` |
| Fault PC (static) | `0xfffffff008579428` | `0xfffffff008579428` | `0xfffffff008687a3c` |
| ESR / FAR | `0x96000046` / `0x59` | `0x96000046` / `0x59` | `0x96000047` / `0xffffffea97978000` |
| Fingerprint | `x0=0x59, x19=1, x21=1, x23=…47b0` | same static fingerprint | `x8=x27=0xffffffea97960000, x9=x11=0x4e62, x10=0xffffffea97964678, x12=0x4e61` |

Panic 1 and 2 static backtrace:

1. `0xfffffff008579428` — helper at `0xfffffff008579420`
   (`_AVE_ComposePosStr+0xb4` in the symbol table) executes
   `cbz x0; stp x0,x0,[x0]; str x0,[x0,#16]; str wzr,[x0,#24]`. With `x0=0x59`
   the `stp` writes to `0x59` and takes a level-2 translation write fault.
2. Fault LR `0xfffffff00868f364` — `AVE_SurfacePool::Uninit+0xd8` (base
   `0xfffffff00868f28c`) received `x0=1`, adds `0x58` and calls the helper at
   `0xfffffff008579420` with `0x59`.
3. `0xfffffff00868f4a8` — wrapper at `0xfffffff00868f48c` calls `Uninit` and
   returns into the cleanup loop.
4. `0xfffffff0085df730` — `AVE_Client_ConfigSurfacePool+0x7a4` (base
   `0xfffffff0085def8c`). It computes `x23 = client+0x147b0`, loops over the
   three surface-pool slots, loads `x21 = [x23] = 1`, and calls
   `AVE_SurfacePool::Uninit(x21)` at `0xfffffff0085df72c`.
5. Caller chain: `AVE_Client_Uninit+0x404` (`0xfffffff0085e29cc`, base
   `0xfffffff0085e25c8`) ← `AVE_Client_Destroy+0xa0` (`0xfffffff0085e36d0`,
   base `0xfffffff0085e3630`) ← `AppleAVE2UserClient::Destroy+0x190`
   (`0xfffffff008728dd8`, base `0xfffffff008728c48`) ←
   `AppleAVE2UserClient::IO_Close+0x654/0x138` (base `0xfffffff00872129c`) ←
   `externalMethod+0x60` (`0xfffffff0087205cc`, base `0xfffffff00872056c`).

Panic 3: static `0xfffffff008687a3c` is the loop-1 store
`str w24, [x10, x9, lsl #2]`; `x10 = client+0x4678`, `x27 = x8 = client base =
0xffffffea97960000`, `x9 = w11 = 0x4e62` (20,066), `x12 = 0x4e61`, and FAR is
`client+0x18000`. With `N=20067`, loop 1 tried to write index 20,066 at the
first unmapped address. The extracted receipts are:

- `notes/ave_panics/panic1-2026-12-18-175408.panicString.txt` — 7,390 bytes,
  SHA-256 `7cedd9b34a661e278bba7377c5c70b383482e031ef0eb9bf64704e74363ecc5b`
  (full IPS SHA-256 `6b52c51c5bc9d23c74a6d8eafb77cf52375a18cbd6902ddafcd31f554372945c`).
- `notes/ave_panics/panic2-2026-12-18-184141.panicString.txt` — 7,370 bytes,
  SHA-256 `64726016a9ad51069b480c2fd6a786abf1c20f9f67d6bb8dcafad91063945dfe`
  (full IPS SHA-256 `ef24118b5f303873c542d57501a6b3a453283322d619a78156aca6e3163eb20b`).
- `notes/ave_panics/panic3-2026-12-18-205733.panicString.txt` — 7,246 bytes,
  SHA-256 `8cea686b2bd780095aab7d77a24c9b0c40c1112c59d80614d28faa31edd86405`.

### Why it crashes and what it is not

With `w24=1`, the low dword of surface-pool slot 0 becomes `1` while the high
dword stays zero, so cleanup treats the slot as the pointer `0x1`.
`AVE_SurfacePool::Uninit(0x1)` adds `0x58` and calls the list/queue helper with
`0x59`, which panics on the write. With `w24=0`, loop 1 zeroes instead of
setting `1`; the surface-pool slots are already NULL at `PSGen::Init` time, so
that part of the write is idempotent. `N=16463` with `w24=0` has not been run
yet and should not be assumed harmless without a test.

This is a **fixed-start, small-constant overwrite** into the client object
(start fixed at `client+0x4678`, length controlled by `NumberOfTemporalLayers`,
value `w24` in 0..15). It is not an arbitrary write, has no attacker-selected
pointer or address, leaks no kernel pointer or KASLR slide, and does not bypass
SPTM. The open research question is whether zeroing or setting `w24` in the
copied VPS/SPS/8,576-byte blob fields, or in the loop-2 counts, reaches a
consumer that turns the corruption into an out-of-bounds access or disclosure.
On iOS 27.2 the property is rejected/checked and the same `N` does not panic.

### Live device receipts and safe commands

Device: iPhone 15 Pro Max, iOS 27.0.1, bundle id `com.nottelling.israce`
(installed signed suffix `.<TEAM_ID>`), control port `23230`.

- Initial profile (`w24=1`): `N=16384`, `16460`, `16461`, `16462` survived
  with encode status 0 and complete status 0; `N=16463` panicked twice
  (panic 1 and panic 2).
- `HEVC_MainStill_4_0` (`w24=0`): `N=8`, `9`, `1775`, `3595`, `3596` all
  survived with encode status 0 and no panic.
- `N=20067` panicked at loop 1, `client+0x18000` (panic 3).
- v0.2.2 live control check: `version=0.2.2`, `busy=0`, `running=-`,
  `elapsed_ms=0`, `log_size=332` after a clean launch with no autorun.
- **v0.3.1 live install and VT receipts (2026-12-19, rebuilt local IPA):**
  installed with `tools/0x1break-install.py --singlethread` (pid 1381, version
  0.3.1). The `usage0_floatq` run set `EncoderUsage=0`, `DPBRequirements`
  (`NumberOfFrames=0x80000000`, `AllocateRVRABuffers=true`,
  `DPBPixelFormat=0x34323076`) and `Quality=float:0.5`; two encodes returned
  `status=0` with callbacks `status=0 sb=1 bytes=476` and `bytes=166`
  (`complete ... ok=2 fail=0`), and `vt.get DPBRequirements` returned empty.
  Follow-up `NumberOfFrames=2`/`20` runs (with `AllocateRVRABuffers` false or
  true) were cleanly rejected with callback `status=-17691` and kernel
  `AVE_CheckExternalInSurfaces:452 ... surface is not enough`, no panic. These
  receipts show acceptance and real output frames only; no KRW/corruption is
  demonstrated. See `all.md` §36.

WARNING: `RUN ave 16463` remained panic-capable with the initial profile, and
`N >= 20067` faults at the mapped boundary. Treat the AVE command as
panic-capable unless the profile/`w24` and `N` have been validated for that run:

```sh
# Safe sweeps observed with HEVC_MainStill_4_0 (no panic)
python3 tools/0x1break-ctl.py -H <DEVICE_IP> run ave 1775 HEVC_MainStill_4_0

# Initial-profile panic receipt (w24=1) — do not run casually
python3 tools/0x1break-ctl.py -H <DEVICE_IP> run ave 16463
```

### 27.0.1 → 27.2 fix diff (static analysis)

`AVE_HEVC_CheckInfo` (27.0.1 `0xfffffff0085dc4c0`; 27.2
`0xfffffff00860e114`) added checks on the user settings block before the VPS is
consumed. 27.2 `pInfo` offsets at and after the copied VPS blob (`>= 6264`)
shift by +8 from 27.0.1 for the same fields (for example 27.0.1 `pInfo+6272` /
`client+14176` is 27.2 `pInfo+6280`; 27.0.1 `pInfo+17224` SPS entries are 27.2
`pInfo+17232`). `pInfo+104` / `client+7080` is the SPS-allocation loop count in
both layouts:

- `[pInfo+100]` in 1..2 and `[pInfo+104]` in 1..2 (SPS-entry count / loop
  count; 27.0.1 used the unvalidated `client+7080` count to allocate 8,576-byte
  objects);
- `[pInfo+1272] == 1`; `[pInfo+1296]` in 1..7; `[pInfo+1896] < 8`;
  `[pInfo+5244] < 3`;
- `[pInfo+6280] <= 6` (the VPS temporal-layer count that drives loop 1 on
  27.0.1);
- `[pInfo+10232] <= 15`; `[pInfo+11280] <= 16`; `[pInfo+10228] < 63`;
  byte `[pInfo+12992] < 65`; byte `[pInfo+17095] <= 1`;
- `[pInfo+73728] <= 64`; sum of the words at `pInfo+75564` `< 17`;
- 7,284-byte SPS entries (27.2 base `pInfo+17232`; 27.0.1 base
  `pInfo+17224`): `[entry+8] <= 6`, helper check on `[entry+448]`,
  `[entry+452] == 0`, `[entry+500] < 13`, `[entry+6956] <= 16`;
- 8,576-byte entries (27.2 base `pInfo+31800`; 27.0.1 base `pInfo+31792`):
  `[entry+12] == 0`, `[entry+104] <= 256`, `[entry+108] <= 256`,
  `[entry+8508] <= 5`.

27.2 also adds `AVE_HEVC_CheckVPSExtBounds` (called at 27.2
`0xfffffff00860ef08`; VPS base `pInfo+6272`), with `[VPS+4] < 64`, layer
extent checks (`VPS+3960+byte[VPS+6720]+1` and helpers `< 65`),
`byte[VPS+10821]` sums `<= 64`, entries at `VPS+6139` `< 64`, and nonzero rows
of `byte[VPS+6720]` summing `< 65`; it adds separate
`AVE_Client_CheckGGMInfo`, `AVE_Client_CheckMCTFInfo`, and
`AVE_Client_CheckLRMEInfo` helpers and expands `AVE_Client_CheckDMVInfo` and
`AVE_HEVC_CheckInfo`. 27.2 `AVE_PSGen::Init` (`0xfffffff0086bc838`) uses
`[client+14184]` and destination `client+18048` (shift +8 from 27.0.1). On
27.2 the same `N` is rejected or fails validation and produces no panic.

Known open questions for 27.0.1: which kernel consumers read the corrupted
`client+0x4678..+0x147af` VPS/SPS/8,576-byte/3,016-byte/24,024-byte fields
(especially the fields listed in the 27.2 checks); whether
`pSettings+24516` (entry-1 SPS id/count) or the entry fields are reachable from
user-space VideoToolbox properties; and whether a profile/DPB choice can
produce a larger or more useful `w24`. The 27.0.1 `VideoEncoder` user-space
binary is not available locally, so property reachability is being traced from
the 27.2.1 binary and live readbacks.

## The 0x1Break app

`exploit/0x1break/main.m` is a single-file UIKit app with a dark
terminal-inspired theme. It keeps the original bundle identifier
`com.nottelling.israce` so new builds upgrade the installed app in place. Test
code runs on a background queue and the log is streamed to the text view and
written to `Documents/0x1break.log`.

Version label: top-right `0x1Break vX.Y` from `Info.plist`
(`CFBundleShortVersionString`; v0.3.1/build 7 is current). The app icon set is
generated from `assets/0x1break-logo.png` into
`exploit/0x1break/Resources/Icon-*.png` and declared via
`CFBundleIcons`/`CFBundleIcons~ipad`.

**v0.2.2+ UI (current in v0.3.1).** The screen remains deliberately minimal:
the version label, one red `Run AVE (N=16463)` button, and a large log view.
v0.3/v0.3.1 add remote-only `vt.*` lab commands over the same control server
(session/property/encode/callback testing, including `float:` and `int:`
scalar values and callback status/byte counters) without adding new UI buttons. All obsolete race
buttons and dead tap handlers were removed. A normal launch never triggers the
AVE bug. The AVE trigger is intentionally limited to the button, the control
server `run ave <n> [profile]` command, or an explicit opt-in
`--ave-autorun` launch argument / `OX1BREAK_AVE_AUTORUN=1` environment
variable.

| Control | Handler | What it does |
|---|---|---|
| `Run AVE (N=16463)` | `tapAve → runAvePanicSequence → runAveTrigger(16463, nil)` | Creates a 1280×720 HEVC `VTCompressionSession`, sets `EncoderUsage=1`, `RCMode=20`, `RealTime=false`, `NumberOfTemporalLayers=16463`, submits four frames and completes. This is the lab-only CVE-2026-112705 trigger; with the initial profile (`w24=1`) it panics the kernel. `runAveTrigger` is also the path for the optional `--ave-autorun` launch mode. |
| Control `RUN ave <n> [profile]` | `ctlStartRun("ave", n, profile)` → `runAveTrigger(n, profile)` | Same probe with an explicit `N` and optional `ProfileLevel` string (for example `HEVC_MainStill_4_0`, which yields `w24=0`). Used for the bounded live sweeps documented above. |

The following historical IOSurface test routines remain compiled in `main.m`
and are reachable from the control server for reproducibility, but v0.2.2 no
longer displays buttons for them:

| # | Title | Handler | What it does |
|---|----|----|----|
| 1 | `1. Sanity` | `runSanity` | Opens `IOSurfaceRoot`, opens a UC, calls selectors 17, 18 async/sync, creates an `IOSurface`, closes. Basic API smoke test. |
| 2 | `2. Live Oracle` | `runLiveOracle` | Creates a surface, opens a UC, binds via selector 4, registers selector 17 with marker/key, locks+unlocks via 14/15, drains the wake port and prints the parsed notification + raw hex, then unlinks selector 18 and closes. Proves the pipeline works. |
| 3 | `3. Stale Oracle x10 (vX.Y)` | `tapStale → runStaleOracle(1)` | The main race attempt. Current button label says `x10` but the source passes `1` attempt. Per attempt: prefill victim with 16,384 selector-17 nodes, spawn up to 64 detached hammer threads, close victim mid-flight, wait for drain, spray 512 replacement UCs (32 threads × 16), create a fresh surface **after** close, bind its SID to all replacements, trigger lock/unlock walker, drain notifications looking for marked hits. |
| 4 | `4. NoSenders race` | `runNoSenders(1)` | v3.0–v3.2 no-more-senders experiment: open a victim UC, launch 64 selector-17 hammer threads, drop the last send right with `mach_port_deallocate` mid-flight, wait for drain, spray 512 replacement UCs, bind a fresh surface, trigger the walker, report hits. v3.2 logs per-stage and per-call microsecond timings. |
| 5 | `5. NoSenders base` | `runNoSenders(0)` | Baseline for the no-more-senders path: register 8 tagged nodes (`e5f0`), drop the last send right, verify `dealloc=0x0`, verify a post-drop selector-17 call returns `0x10000003` (`MACH_SEND_INVALID_DEST`); v3.2 adds open/register/dealloc/post/settle timings. |
| 6 | `6. Teardown timing` | `runTeardownTiming` | Measures selector-17 scan latency as a probe for how long the registry list is and when `remove_by_owner` shortens it after close. |
| 7 | `7. Hold helpers` | `runHoldHelpers` | v3.1: opens one persistent helper UC and registers 256 sequential-key nodes (tag `0x7777`) so host tools can locate the VM registry root/page tables on a fresh boot. The older `runSweep` source remains compiled but this button no longer calls it. |
| 8 | `8. Storm timeline` | `runEarlyWalker` | The main timeline instrument. Prefills a helper UC with 16,384 nodes, opens a victim, hammers selector 17 from 64 threads, closes victim, starts an 896-UC reclaim storm at the end of waiter drain, creates a fresh surface before the storm, binds all 896 replacements, triggers walker, and reports drain/reclaim/bind/walker timings and any marked hits. Intentionally leaks UCs; relaunching the app clears them. |
| 9 | `9. V33 Close Window` | `runV33Race(32)` | `filterLock`-orchestrated normal-close lookup/`CHECK()` → `__ipc++` window race with v3.6 live sentinel-walker diagnostics. Per attempt (32, cycling 4 pressure/target/hog variants): pre-create gated threads; run `USER_INITIATED` pressure hammers (cheap invalid-selector calls in v3.6) alone for `warm` µs, release low-QoS targets for `lead` µs, release mid-QoS hogs and close the victim at `USER_INTERACTIVE`, keep targets starved for `settle` µs while pressure calls drain and the kernel finalize/`stop`/`remove_by_owner` sweep runs; probe a fresh per-attempt surface bound to victim+helper with a victim sentinel node and helper control node during settle and after drain; stop hogs, record cross/prime/warm/lead timings and top-call roles; after the loop spray 512 replacement UCs, create a fresh surface, bind it, trigger the selector-14/15 walker, and drain notifications for this run's `0x66xx` tag range looking for a stale hit. |

### Remote control and live log access (v3.4+)

While 0x1Break is open in the foreground it listens on TCP port **23230**
(`0.0.0.0`) and advertises `_0x1break._tcp` over Bonjour. The control protocol is
newline-delimited plain text; every connection runs in its own thread and no
authentication is used, so treat the port as lab-LAN-only (do not expose it to
an untrusted network). On first launch iOS may ask for Local Network permission;
allow it so both Bonjour and the listener are reachable.

From the workstation use `tools/0x1break-ctl.py` (auto-discovers the Bonjour
service, or pass `--host <iphone-ip>` / set `OX1BREAK_HOST`):

```sh
./tools/0x1break-ctl.py --host <iphone-ip> info
./tools/0x1break-ctl.py --host <iphone-ip> run ave 1775 HEVC_MainStill_4_0
./tools/0x1break-ctl.py --host <iphone-ip> run sanity
./tools/0x1break-ctl.py --host <iphone-ip> run live
./tools/0x1break-ctl.py --host <iphone-ip> run stale
./tools/0x1break-ctl.py --host <iphone-ip> run v33 32
./tools/0x1break-ctl.py --host <iphone-ip> log --tail 4000
./tools/0x1break-ctl.py --host <iphone-ip> watch
```

`run` starts the named check (`sanity`, `live`, `stale`, `nosenders`,
`nosenders-base`, `timing`, `sweep`, `hold`, `early`, `v33`/`v34`, `ave`,
`race`, `retain`, `preempt`; optional integer argument overrides
attempts/iterations), rejects a second run while one is active, and streams the
new log bytes to stdout until the app reports idle again. In v0.2.2 these are
control-server-only except for `ave`, which also has the single UI button.
`run ave <n> [profile]` drives the lab-only AppleAVE2 trigger with optional
`ProfileLevel` (for example `HEVC_MainStill_4_0`); it is **always
panic-capable**: the initial profile (`w24=1`) panicked at `n=16463`, and
`n=20067` faults at the mapped boundary. The profile-dependent `w24=0` MainStill
sweeps survived at `n=8/9/1775/3595/3596`. v3.5 fixed the `RUN <name> [arg]`
parser: two-field commands return 2 from `sscanf`, so the server now accepts
any nonzero field count instead of requiring exactly 1; v0.2.2 adds the
optional third `profile` token for `ave`.

Verified remotely over Wi-Fi on the physical device with v3.4, v3.5, and v3.6:
`PING`, `INFO`, `STATUS`, `RUN sanity`, `RUN live`, `RUN stale`, `RUN v33`,
`LOG`, and Bonjour discovery all worked. Each v3.4/v3.5 session passed Sanity
and Live Oracle and produced no Stale Oracle hit and no v33 stale hit
(see the experiment history for counts). The v0.2.2 install was verified with
`info`/`status`/`log` after a clean launch and with `run ave` profile sweeps
(see the CVE receipts above).

Raw TCP commands (usable with `nc`): `PING`, `INFO`, `STATUS`,
`RUN <name> [arg] [profile]`, `LOG <offset> [maxbytes]`, `HELP`, `QUIT`. `LOG` replies
with a header line `OK LOG offset=<off> total=<total> len=<len>` followed by
the exact requested bytes. The app writes every line to
`Documents/0x1break.log` and fsyncs it, so the remote log and on-device log stay
identical. Commands are queued onto the main thread and executed through the
same busy-guarded path as button presses; the log file is truncated on each app
launch.

### Reading output

- AVE probe: `ave(N): start profile=...`, `set ProfileLevel=... status=...`,
  `readback ProfileLevel=...`, `usage=... rc=... realtime=... ntl=...`,
  `readback ntl=...`, `encode[i] status=... flags=...`,
  `complete status=...`, `survived encode path`, `complete`. A kernel panic
  interrupts the log before the later lines.
- `helperpre=16384/16384 (...us)` — helper registry filled; each selector-17
  registration performs an O(N) duplicate scan.
- `close=...us` — `IOServiceClose` duration.
- `drain ... go=... zero=... reg=ok/attempts aft=after-close-ok` — in-flight
  selector-17 calls (counted in `__ipc`) and how long they took to exit after close.
- `storm` / `repl=...` — replacement UCs opened by the 32×28 storm.
- `bind=.../... sid=0x...` — selector 4 bind count for the fresh surface.
- `walker: lk=... uk=... marked=... hits=...` — selector 14/15 return codes,
  count of marked nodes the walker dispatched, and `hits` matching the current
  test's expected tag.
- `*** MARKER@... key=... tag=... seq=... ***` — parsed live notification;
  `*** STALE HIT refs: ... ***` would indicate five leaked qwords, never observed
  yet.
- `0x10000003` on a selector call = `MACH_SEND_INVALID_DEST` (dead port name).
- `nosender base: victim=... pre=8/8 tag=e5f0`,
  `nosender base: dealloc=0x0 dur=...`, and
  `post-dealloc selector17 -> 0x10000003` — v3.0 no-more-senders baseline.
- `nosender race: ...` — no-more-senders race counters (`reg=ok/attempts`,
  `durOk`, `aft`, `spray repl`, `bind`, `walker`) plus v3.2 timing fields:
  - `dur=...` (this is the `mach_port_deallocate` call duration),
    `initdrain`, `open_dur`, `spawn_dur`, `warm`, `dealloc_rel`.
  - `drain=<us> ... drain_from_dealloc=<us>` — wait for hammer threads to exit
    after the drop and the time from `mach_port_deallocate` return to zero
    active callers.
  - `call_stats ok=... avg=... min=... max=... last_ok_rel=...` — latency of
    every successful selector-17 register call in the hammer run.
  - `post_dealloc_ok n=... start=... end=... last=...` — successful registers
    that completed after phase switched to 2 (relative to dealloc start), which
    is the key post-teardown registration window.
  - `call_log n=... ok=... ph1=... ph2=...` — shape of the first 512 captured
    calls (phase 1 = completion while dealloc in progress, phase 2 = after).
  - `settle=<us>` and `spray repl=<n> dur=<us>` — wait before reclaim and the
    512-UC spray duration.
  - `surface_dur=<us>` and `bind=<n>/<n> bind_dur=<us>` — fresh trigger surface
    creation and selector-4 binding loop.
  - `walker_timing lk=<us> uk=<us> wake_drain=<us> total_at_walker=<us>` —
    selector-14/15 walker trigger and notification drain.
  - `cleanup=<us> total=<us>` — closing replacement UCs and whole-run duration.
- v3.0 baseline timing example: `dealloc=0x0 dur=432us`; v3.2 adds
  `open_dur`/`pre_dur`/`post ... dur`/`settle`/`total` around it.
- `*** STALE HIT ***` in the `walker ... wake=N *** STALE HIT ***` line and
  one or more `*** MARKER@... key=... tag=e600 ... ***` notifications with
  `wake > 0` is the race-stage success signal (a node registered for the
  victim survived teardown and was reclaimed by a replacement UC bound to the
  trigger surface).
- `hold: uc=... reg=256/256 tag=7777 open_dur=... reg_dur=... total=...` —
  v3.1 persistent helper setup with v3.2 timings.
- `v33 #n/32 cfg=<idx>(t<targets> q<targetQoS> p<pressure> h<hogs> hq<hogQoS>
  warm=<us>us lead=<us>us settle=<us>us) open=... spawn=... warm=... lead=...
  close=<us>(0x<kr>) calls=... ok=... avg=... max=... cross=... ok=...
  fail=... prime=... aftSetOk=... stuck=... drain=...` — per-attempt summary.
  `spawn` is thread creation/gate setup time; `warm` and `lead` are the
  measured pressure-only warmup and target head-start intervals (v3.5+).
  `cross` counts hammer calls overlapping `IOServiceClose` (`start <
  closeStart && end > closeEnd`); `crossOk` are successful cross calls;
  `prime` are successful calls that also completed after the settle timestamp
  (late registrations); `aftSetOk` counts any successful call completing after
  the settle timestamp; `stuck` means the 200 ms drain timeout expired. Top-3
  longest final calls are logged as `v33 topN: role=<p|t> idx=... dur=...
  kr=... start=...us end=...us` (`p` = pressure hammer, `t` = target hammer)
  when `prime>0`, `crossFail>0`, or a final call exceeded 1 ms.
- `v33 diag #n: bound=... reg=... init=... probes=... settle=... sentSeen=...
  ... sGone#...@...us ctlSeen=... ... head=[...] tail=[...] post=[...]` —
  v3.6 per-attempt sentinel-walker diagnostic. `sGone` is the probe index/time
  at which the victim-owned sentinel node stopped producing walker
  notifications; `post` shows the first six post-drain probe results (allowed
  to outlive drain only if no counted target call deferred finalize).
- `v33 loop: done=... calls=... cross=... crossOk=... prime=... stuck=...
  maxFinal=... elapsed=...` — aggregate across attempts; `v33 spray:`,
  `v33 bind:`, `v33 walker: lk=... uk=... tagged=... other=...` follow.
- `*** V33 STALE HIT tag=0x... seq=0x... attempt=#n ***` plus
  `*** STALE HIT refs: <5 qwords> ***` is the v3.3 race-stage success signal
  (a tag in this run's `0x66xx` range returned by the post-cleanup walker,
  proving a node registered after the sweep and its owner was reclaimed by a
  bound replacement UC).

---

## Experiment history (ISRace v0.1 → v3.6)

Builds `ISRace-0.1.ipa` through `ISRace-3.6.ipa` (and `0x1Break-0.1.ipa`,
`0.2`, `0.2.1`, `0.2.2`, `0.3`, and `0.3.1`) were produced locally during
development but are **not tracked in this repository** per owner request.
Earlier research-app GitHub Releases and tags referenced in historical notes
below have been deleted; use the source tree and git history. The Terminus IPA
releases now published from this repository are separate from those research
builds. The milestones below are the documented iterations. None of
them is a working exploit, KRW primitive, KASLR leak, SPTM bypass, or jailbreak.

### v0.1–v0.2 — harness and oracle

- Initial IOKit harness, device info, log file/view.
- `2. Live Oracle` implemented: create surface, selector 4 bind, selector 17 async
  register, selector 14/15 walker trigger, parse notification `id=53 size=120
  type=150`, showing `ref1=MARKER`, `ref2=key`, `arg1=surface ID`.
- `3. Stale Oracle`: open victim, hammer selector 17 with tagged keys, close
  victim, open replacement UCs, bind current surface SID, trigger walker, drain.
- `Race++` and public-recipe buttons retained for comparison.

### v0.3–v0.4 — fresh surface after close

- Found that `IOSurfaceRootUserClient::stop` calls root task cleanup
  (`0xa024380`) before `remove_by_owner`; it clears the owning task pointer on
  surfaces created before the close. After close, selector 4 could no longer bind
  such a surface into replacement UCs (`bind=0` on all 112 replacements in v0.2).
- v0.4 creates the trigger surface **after** close and after replacements are
  opened, then binds that fresh SID to every replacement. Device result:
  10/10 attempts `bind=112`, `lk=0x0`, `uk=0x0`, but `wake=0`.

### v0.5–v0.9 — prefill, queue depth, and teardown ordering

- v0.5 raised hammer threads and added a `dur=` counter; stopped opening
  replacements inside hammer threads because finalization is deferred to the IOKit
  terminate worker.
- v0.7 prefilled 2,048 nodes and raised hammer to 128 threads to keep selector-17
  callers busy behind close. It **froze on device**. The original explanation
  (threads blocked on the UC's embedded lock) was later disproved: with
  `defaultLocking=0` those calls are counted and take no UC lock. The observed
  freeze is better explained by the huge in-flight count/long root-lock scans
  combined with `pthread_join` on detached/leaked argument state; the exact
  cause was not captured in a panic log.
- v0.8 moved to detached hammer threads with a leaked shared argument block,
  bounded drain timeout, stage logging, 64 threads, 32×16 reclaim spray. It ran
  cleanly (no freeze) but 0 hits:
  `pre=2048/2048`, `close=26..73us`, `reg=84..269`, `dur=3..26us`,
  `aft=4..30`, `drain=630..1343us`, `stuck=0`, `wake=0`.
- Key observation: `terminatePhase1` disables user references/port rights
  synchronously, so no new selector calls enter after close returns; only the
  in-flight waiters execute after close. With 2,048 nodes their whole queue drained
  before the terminate worker reached `remove_by_owner`.
- v0.9 increased prefill to 16,384 nodes so duplicate scans take ~80 µs and the
  64-thread queue drains over milliseconds, long enough for `remove_by_owner` to
  walk/free 16,384 nodes under the root lock.

### v1.6–v2.0 — early walker and extra send-right test

- v1.6–v1.8 “early walker”: bound a victim and a separate trigger UC to a surface
  before close so selector 14/15 walker notifications could be observed for late
  victim nodes. Proved walker + owner/handle lookup + async notification works for
  nodes registered around close.
- v1.9 timeline (16,384 helper nodes, victim zero prefill, 64 hammer threads):
  - close ~716 µs; walkers at ~2.1, 8.3, 15.6, 21.1 ms saw 125, 140, 156, 166
    marked nodes while active threads were 56, 41, 24, 15.
  - at ~30.3 ms active=0 and the walker saw **0** marked nodes: `remove_by_owner`
    ran only after the last selector-17 call finished and swept all late nodes.
- v2.0 tested whether an extra send right keeps the port usable:
  `mach_port_mod_refs(victim, SEND, +1)` then `IOServiceClose(victim)`.
  - VM: sentinels gone at 3,256 µs, post-close selector 17 → `0x10000003`
    (`MACH_SEND_INVALID_DEST`), after dropping extra uref → `0x11`; spray 512,
    bind 512/512, post-reclaim walker wake=0 at 294,207 µs.
  - Physical iPhone 15 Pro Max: sanity + live oracle passed; sentinels gone at
    1,637 µs; post-close selector 17 → `0x10000003` in 9 µs; drop uref → `0x11`;
    spray 512, bind 512/512, walker wake=0 at 43,112 µs.
  - Device matches VM semantics and is roughly 2–10× faster on most stages; the
    race window is tighter on real hardware.

### v2.1–v2.4 — storm timeline and host-side RAM monitoring

- v2.1’s fine timeline was flawed. v2.2/v2.3 storm attempts stalled on the VM
  `IOSurfaceRoot` child limit (`kIOServiceBusyMax = 1023`): opening >~1,000 UCs
  concurrently makes `IOService::attach` spin on “stalling for detach from
  IOCoreSurfaceRoot”.
- v2.4 fixed this by creating the fresh trigger surface **before** the 896-UC
  storm.
- VM v2.4 result: `helperpre=16384/16384`, `close=456us`,
  `drain go=15738us zero=26314us reg=202/203 aft=63`,
  `storm 896/896 ~292ms`, `bind=896/896 63498us`, walker `marked=0 hits=0`.
- Built host-side `tools/guestmem.py` (VA translation through VM page tables via
  the QEMU guest-RAM memfd) and `tools/monitor.c` (~1.2 ms polling of the full root
  registry list from the host).
- Baseline v2.4 VM timeline with the host monitor:
  - helper nodes reach 16,384 at t≈1984.7 ms;
  - hammer (`0xE422`) nodes start t≈1987.2 ms and rise to 236 by t≈2046.7 ms;
  - **all 236 disappear in one <1.2 ms poll at t≈2049.4 ms**;
  - final list: 16,384 helper + 3 pre-existing system nodes, `ham=0`.
- Physical iPhone 15 Pro Max v2.4:
  - stale oracle: no hit, `repl=512`, `bind=512/512`, `sid=0x92`,
    `lk=0x0 uk=0x0 wake=0`;
  - timeline: `helperpre=16384/16384 (680971us)`, `th=64 close=73us`,
    `drain activeEnd=0 go=5313us zero=5916us reg=109/109 aft=64`,
    fresh surface `sid=0x92` created before storm,
    `storm 896/896 at 31534us`, `repl=896 at 31643us`,
    `bind=896/896 sid=0x92 binddur=2841us`, `pre-walker drain=0`,
    `walker lk=0x0 uk=0x0 dur=189us marked=0 hits=0`.
  - Device is much faster than the TCG VM at every stage (close ~9×, storm ~10×,
    bind ~23×, walker ~7×).

### v2.5–v2.6 — retain-port experiments (VM)

Goal: keep the victim connection alive or duplicate it so selector 17 could reach
the kernel after close.

- **v2.5** (`sha256 6ce7aeb3…`):
  - `open victim=0x4f13`, pre-close register `0x0`, `mach_port_mod_refs(+1)` `0x0`,
    send urefs 2.
  - `IOServiceClose` `0x0` (606 µs).
  - Post-close immediate/+20 ms/+120 ms selector 17 via same name →
    `0x10000003`; selector 14 → `0x10000003`.
  - Host monitor saw node tag `bee0` at t≈640.8 ms, removed by t≈644.1 ms.
- **v2.6** (`sha256 5a06ac4f…`): added `mach_port_extract_right(COPY_SEND)`:
  - returned `dup=0x6023` — the **same** port name as the victim, type 17.
  - pre-close register directly (tag `bee0`) and via dup (tag `bed0`) both `0x0`.
  - close 428 µs; dup send urefs now 0; all post-close calls via dup →
    `0x10000003`.
  - Host monitor showed both `bee0` and `bed0` then both removed together in one
    sweep by t≈636.2 ms.
- Conclusion: `IOServiceClose` destroys the connection name; same-name/coalesced
  send rights do not survive, and no post-close registration lands.

### v2.7–v2.9 — preemption attempts (VM)

Hypothesis at the time: if `IOServiceClose` is preempted between
`scheduleTerminatePhase2()` and `ipcExit()` (or if the terminate worker sets
finalize state at the right moment), `ipcExit` might queue finalize while
selector-17 callers are still in flight, allowing `stop`/`remove_by_owner` to
race ahead. **Correction:** with `defaultLocking=0` there is no UC lock held by
close and every in-flight caller is counted in `__ipc`; the only opening is a
caller whose `__ipc` increment lands after phase2's zero check.

- **v2.7** (`sha256 407a29f7…`): prefill helper 16,384, 64 hammer threads,
  100 attempts, close thread at default QoS. Result:
  `close=343..1562us`, `reg=154..197/...`, `aft=62..64`,
  `drain=15.6..33.9ms`, `stuck=0`, `staleLocal=0` — no hit. Waiters still drain
  before cleanup.
- **v2.8** (`sha256 037757b7…`): added 8 CPU hog threads at
  `QOS_CLASS_USER_INTERACTIVE` and ran the closer at `QOS_CLASS_BACKGROUND`.
  Result: closer was preempted heavily (`close≈260ms` in many attempts), but
  after close the hog threads starved the rest of the process; the 200 ms drain
  wait timed out with `active` never reaching 0 (`stuck=1`, drain ~220–350 ms) and
  `aft` stayed small (1–13). No useful stale result. Hogs were only stopped after
  the timeout.
- **v2.9** (`sha256 285afe4b…`): source changes stop hog threads immediately
  after close returns, use `NTRY=1`, and extend the drain wait to 5 s.
  - VM result: `helperpre=16384/16384 (1316194us)`, then
    `preempt 1/1 tag=e500 th=64 close=264440us(0x0) reg=240/763 aft=61 drain=23041us stuck=0`,
    `after 500ms settle: active=0`, `preempt done staleLocal=0`.
  - Host monitor proof (the decisive ordering observation): tag `e500` nodes
    first seen at t≈1944.254ms, reached 240 by t≈2647.433ms, then **all 240
    disappeared in one poll at t≈2648.776ms** (total dropped 16387→16384+3
    system nodes). No `e500` node survived; cleanup swept them together after
    the waiters drained. Stopping hogs after close did not let the terminate
    worker outrun the waiters.

### v3.0 prep — OOL `withAddressRange` delay analysis (static)

The next attempt targets the ordering directly: a selector-17 call must pass
`CHECK()` in `is_io_connect_async_method`, then block **before**
`callExternalMethod()` increments `__ipc`, so phase 2 can see `__ipc == 0` and
run `remove_by_owner` before the delayed call's `register` executes. The MIG
call order exposes `withAddressRange()` for OOL input/output before the
`__ipc` increment, giving a candidate wait point: pass a 24-byte in-band
selector-17 input (so dispatch passes when `structureInputDescriptor` is NULL)
plus an OOL range > 4096 that makes `withAddressRange()` slow and return NULL.

Static XNU 12377.121.6 analysis shows that combination is not achievable with
the OOL path:
- `vm_map_range_physical_size()` returns immediately on 16 KiB iOS maps;
- `_pages > atop(max_mem)` fails instantly (cheap NULL);
- otherwise the descriptor allocates up to ~8 MiB of zeroed `ioGMDData` via
  `kalloc_large` (≈16 bytes per 16 KiB page), succeeds, and its length > 4096
  makes `dispatchExternalMethod` reject selector 17 (structIn must be 0x18).

A v3.0 probe will still verify the direct `io_connect_async_method` ABI and
measure OOL timings on VM/device; the exploit now needs another post-CHECK
pre-`__ipc` blocking point, another `register` caller, or an alternate
lifecycle ordering. Full detail is in
`notes/iosurface_112477_patchdiff.md` §16.

### v3.0–v3.1 — no-more-senders teardown trigger (VM)

v3.0 switches the teardown trigger from `IOServiceClose` to dropping the last
user send right with `mach_port_deallocate(mach_task_self(), victim)`. That
routes through `ipc_notify_no_senders` → `iokit_connect_no_senders` →
`clientDied` → `clientClose`, which does **not** call `ipcEnter(kIPCLockWrite)`;
unlike the normal close path, phase 2 can therefore observe `__ipc == 0` while
selector-17 MIG callers are between `CHECK` and `callExternalMethod()`'s
`__ipc++`.

> **Later structural correction:** the no-more-senders path does not actually
> expose this window. Every in-flight MIG call holds a send right on the
> connection port until its handler returns, so no-senders teardown fires only
> after all selector-17 callers have finished. The v3.0–v3.2 work remains useful
> as timing/diagnostic evidence, but the real remaining window is the uncounted
> outer-lookup/`CHECK()` → `__ipc++` gap on the normal `IOServiceClose` path.
>
> Verified on a fresh VM boot (v3.0, `ISRace-3.0.ipa`):
- `4. NoSenders race` runs 64 selector-17 hammer threads across the port drop;
- `5. NoSenders base` registers 8 nodes, drops the port, then attempts one more
  selector-17.
- Baseline log:
  `pre=8/8 tag=e5f0`, `dealloc=0x0 dur=432us`,
  `post-dealloc selector17 -> 0x10000003` (`MACH_SEND_INVALID_DEST`), proving
  the no-more-senders path disables the connection port synchronously.

v3.1 adds `7. Hold helpers`: opens one persistent helper UC, registers 256
sequential-key nodes (tag `0x7777`), and leaves it open so host tools can
derive the fresh boot's registry root and page tables for `tools/monitor`.
The helper UC's nodes do not affect selector-17 lifetime semantics.

Historical release (tag now deleted): `v3.0`
(`https://github.com/Szymon120000/0x1Break/releases/tag/v3.0`, `ISRace-3.0.ipa`)
and `v3.1`
(`https://github.com/Szymon120000/0x1Break/releases/tag/v3.1`, `ISRace-3.1.ipa`).
A physical-device run of the no-more-senders race and a monitored VM run of
`4. NoSenders race` are the immediate pending tests.

### v3.2 — timing-instrumented no-more-senders run

v3.2 changes only diagnostics, not the race logic:
- every stage of `4. NoSenders race` and `5. NoSenders base` is timed with
  `mach_absolute_time()` (24 MHz Apple timebase, divided by 24):
  victim open, thread spawn, warm-up, `mach_port_deallocate`, drain-to-zero,
  settle, 512-UC spray, fresh surface creation, selector-4 bind loop,
  selector-14 lock, selector-15 unlock, wake drain, cleanup, and total run;
- hammer threads now accumulate successful selector-17 call count, min/avg/max
  latency, last successful return, and the post-dealloc window
  (`firstAfterStart`/`firstAfterEnd`/`lastAfterEnd` relative to dealloc);
- the first 512 calls are summarized by completion phase; all existing log fields
  (`reg`, `durOk`, `aft`, `bind`, `walker`, `wake`) are preserved;
- `7. Hold helpers` also logs open/register/total durations.

What device success looks like (race stage, not yet a jailbreak):
1. `5. NoSenders base` should show `dealloc=0x0`, a short `dur`, and
   `post-dealloc selector17 -> 0x10000003` (port synchronously disabled).
2. `4. NoSenders race` should complete without panic. Useful observations are
   `aft>0` (some selector-17 call returned success after dealloc) and a small
   `post_dealloc_ok ... start/end` window; normal unsuccessful runs end with
   `wake=0 no-hit`.
3. Race-stage success is `*** STALE HIT ***` with `wake>=1` and one or more
   `*** MARKER@... tag=600 ... ***` messages after the fresh surface walker
   trigger. That proves a registry node survived `remove_by_owner` and its
   freed owner was reclaimed by a bound replacement UC; `ref3..ref7` from such a
   marker are the first leak candidates.
4. Full exploit success would be logged kernel read/write proving access (and
   eventually a KASLR slide/escape) with no panic; 0x1Break does not have that
   payload yet, so a v3.2 "win" is the stale hit/leak stage only.

Historical release (tag now deleted): `v3.2`
(`https://github.com/Szymon120000/0x1Break/releases/tag/v3.2`,
`ISRace-3.2.ipa`).

**Physical-device v3.2 results (iPhone 15 Pro Max, iOS 27.0.1 24A446):**
- Live Oracle and base checks passed; selector 17/18 and marker pipeline behaved
  as expected (`id=53 size=120 type=150`).
- Stale Oracle: `pre=16384/16384 (606441us) th=64 close=163us reg=82/82 dur=2
  aft=64 drain=233585us`; `probe n=3042 max#1225 dt=753us endT=94755us
  afterMaxSlow=0`; `spray repl=512 bind=512/512 lk=0x0 uk=0x0 wake=0`.
  `IOServiceClose` returned after phase 1 in 163 µs while in-flight counted
  calls drained for 233 ms — finalize/`remove_by_owner` ran only after `__ipc`
  reached zero, so no node survived.
- NoSenders baseline: `pre=8/8 open_dur=444us dealloc=0x0 dur=337us
  post-dealloc selector17 -> 0x10000003 dur=4us`.
- NoSenders race: `dealloc dur=1us drain=1161us stuck=0 reg=850/851 durOk=0
  aft=22 drain_from_dealloc=1510us`; `call_stats ok=850 avg=91us min=4us
  max=4637us last_ok_rel=9053us`; `post_dealloc_ok n=22 ... end=17us
  last=1380us`; `spray repl=512 bind=512/512`, walker `lk=0x0 uk=0x0 wake=0`.
  The teardown started only after the last in-flight handler released its send
  right (`dur=1us` for the dealloc call itself when no callers were in flight).
- Fixed `relUsFrom()` to preserve negative relative timestamps instead of
  unsigned-underflowing when a post-close timestamp precedes the base
  (`post_dealloc_ok start` had logged `768614336404560346us`).

**Why the no-more-senders race is dead:** `ipc_kobject_copyin` copies a send
right for every in-flight Mach call and `ipc_kobject_server` releases it only
after the MIG handler returns. Thus `ipc_port_dead`/no-senders cannot be reached
while any selector-17 caller is still between `CHECK()` and `register`. The
v3.0–v3.2 results — teardown timing out until all callers exited, no stale hit —
are exactly what the send-right ordering predicts. v3.3 moves to the normal
`IOServiceClose` lookup/`CHECK()` → `callExternalMethod()` `__ipc++` gap.

### v3.3 — normal-close lookup/`CHECK()` → `__ipc++` window race

v3.3 is the first experiment targeting the genuine remaining normal-close
window. It keeps the victim registry empty (no prefill) so any teardown sweep
completes quickly, and tries to freeze a selector-17 caller after the outer
lookup/`CHECK()` retain and before `callExternalMethod()`'s `__ipc++` ldadd
while `IOServiceClose` drives phase 2/finalize/`stop`/`remove_by_owner`.

- `runV33Race(32)` (button **9. V33 Close Window**) runs 32 attempts cycling 4
  scheduler variants (`nt`, `np`, `nh`, target QoS, hog QoS, settle µs):
  `(1,16,6,BACKGROUND,UTILITY,3000)`, `(1,24,8,BACKGROUND,UTILITY,5000)`,
  `(2,16,6,BACKGROUND,UTILITY,3000)`, `(1,16,6,UTILITY,DEFAULT,3000)`.
- Per attempt: open a fresh victim UC; run low-QoS selector-17 target hammer(s)
  with a unique `0x66xx` tag while quiet for ~600 µs; create `USER_INITIATED`
  pressure selector-17 hammers plus mid-QoS busy-loop hogs so the target can be
  preempted at an arbitrary instruction; call `IOServiceClose` at
  `USER_INTERACTIVE`; set stop; starve the target(s) with the hogs for the
  3–5 ms settle window while pressure hammers drain and the kernel terminate
  worker finalizes/`stop`s and sweeps the registry; stop/join hogs; wait up to
  200 ms for hammer threads to exit.
- Per attempt logs `cfg`, open/warm/spawn/close/drain durations, call/ok counts,
  avg/max selector-17 latency, `cross`/`crossOk`/`crossFail` (calls spanning
  close), `prime` (successful calls finishing after the settle timestamp),
  `aftSetOk`, `stuck`, and top-3 longest final calls with relative start/end
  timestamps when interesting.
- After all attempts: drain wake port, spray 512 replacement UCs, create one
  fresh surface, bind it to every replacement, trigger the selector-14/15
  walker, and drain notifications counting tags in this run's `0x66xx` range.
  Success is `*** V33 STALE HIT tag=0x... seq=... attempt=#n ***` plus five
  leaked qwords from `ref3..ref7`, logged as `*** STALE HIT refs: ... ***`.
- Build: Info.plist 3.3 / build 33; `build/ISRace-3.3.ipa`, SHA-256
  `263c285397f07af1fbcdb5d390ee5ef29bea039e593f4946eeadb9ca45af3855`.
  Historical release (tag now deleted): `v3.3`
  (`https://github.com/Szymon120000/0x1Break/releases/tag/v3.3`).
- Status: built and published; no physical-device or VM hit in the v3.3/v3.4
  runs.

**VM instability notes:** host memory pressure killed one VM instance via the
OOM killer (relaunch now sets `oom_score_adj=-1000` and an 8 GiB host swapfile);
one VM boot also hit an unrelated SEP entropy panic in `seputil`, and a later
boot entered a `Trying to restart GPU (Undefined)` loop when the host was busy.
None of these were panics caused by 0x1Break; each required a fresh VM boot.

**VM reboot note:** `system.reboot` on the TCG VM stops after
`ApplePSCI - system reset` and never returns to vsock. Kill the QEMU process
and relaunch `run-vphone.sh` with the same `GFX=1 WINDOW=1
VPHONE_RAM=memfd-align` environment; re-detect the new RAM memfd and
page-table/root addresses.

### v3.4 — remote control/log server and device runs

- v3.4 kept the v3.3 `runV33Race(32)` experiment unchanged and added the
  on-device TCP control/log server (`:23230`, Bonjour `_israce._tcp`, rebranded
  to `_0x1break._tcp`), the host client `tools/israce-ctl.py` (now
  `tools/0x1break-ctl.py`), and the Wi-Fi local-signing installer
  `tools/israce-install.py` (now `tools/0x1break-install.py`).
- Device verification (physical iPhone 15 Pro Max, iOS 27.0.1, installed over
  Wi-Fi and driven remotely):
  - Both remote sessions passed Sanity and Live Oracle; Live Oracle saw
    selector-4 bind `0x0`, selectors 14/15 `0x0`, and one marked wake. Stale
    Oracle produced no hit in either session.
  - Session 1 v33 (32 attempts): `calls=87649 ok=87570 cross=521 crossOk=520
    prime=29 aftSetOk=29 stuck=0 maxFinal=224504us elapsed=2566006us`;
    walker `tagged=0` -> no stale hit. Attempt 11's longest call was
    `tid=0 dur=86277us kr=0xfffffecc start=-34489us end=51788us`;
    `0xfffffecc` is `MIG_SERVER_DIED` (-308), not a stale-hit signal (no
    `*** V33 STALE HIT ... ***` line was logged).
  - Session 2 (after restart) v33 (32 attempts): `calls=75571 ok=75512
    cross=562 crossOk=562 prime=32 aftSetOk=32 stuck=0 maxFinal=27417us
    elapsed=542828us`; walker `tagged=0` -> no hit.
- Build: Info.plist 3.4 / build 34; `build/ISRace-3.4.ipa`, SHA-256
  `0b724d0593b697cdae1c42cbcdc10c7e083e22771817d676f6fa7a465bf6ccd5`;
  release `v3.4`.

### v3.5 — filterLock-gated target orchestration, RUN arg fix, autonomous deploy

- Hypothesis: the per-UC filter lock (UC `+192`/`+200`, CAS owner word at
  `+200`, slow path `0xa7e600c`) sits between the outer lookup and
  `callExternalMethod()`'s `__ipc++` (`0xaf6c398`). Pre-saturating that lock
  with high-QoS pressure threads, then releasing low-QoS targets, should park
  target selector-17 calls in the uncounted pre-`__ipc` gap. Releasing mid-QoS
  hogs freezes the targets while `IOServiceClose` and teardown proceed; after
  the hogs stop, the targets resume and call `register`.
- Per-attempt orchestration cycles four variants
  `(nt,np,nh,tq,hq,warm,lead,settle)`:
  `(12,8,8,BACKGROUND,UTILITY,1000,600,6000)`,
  `(16,16,10,BACKGROUND,UTILITY,1500,800,8000)`,
  `(24,12,12,BACKGROUND,UTILITY,2000,1000,10000)`,
  `(12,16,10,UTILITY,DEFAULT,1200,500,6000)`.
  Pressure (`USER_INITIATED`), target (low-QoS), and hog (mid-QoS) threads are
  pre-created behind atomic start gates. Pressure runs alone for `warm` µs;
  targets run for `lead` µs; hogs are released and `IOServiceClose(victim)` is
  called at `USER_INTERACTIVE`; targets stay starved for `settle` µs while
  pressure drains and the terminate/finalize/`stop`/`remove_by_owner` path
  runs; hogs stop/join; the same 512-UC reclaim, fresh surface, bind, and
  tag-filtered walker drain are used for hit detection.
- Logging now records configured and measured `warm`/`lead` intervals,
  `spawn`, and top-call roles (`role=p` pressure, `role=t` target). The
  control server's `RUN <name> [arg]` parser was fixed to accept two-field
  commands (`sscanf` returns 2 there).
- First device run (v3.5 installed over Wi-Fi and launched via DVT without a
  reboot; Sanity passed, Live Oracle passed, Stale Oracle no hit):
  - v33 32 attempts: `calls=40498 ok=39708 cross=148 crossOk=147 fail=1
    prime=4 aftSetOk=4 stuck=0 maxFinal=6858us elapsed=366734us`; spray
    `repl=512 dur=8815us`; bind `512/512`; pre-walker drain `0`; walker
    `lk=0x0 uk=0x0 tagged=0 other=0` -> no stale hit.
  - Attempt 8 produced four late successful target calls (`prime=4`) with top
    durations `role=t idx=20 dur=6858us`, `idx=23 dur=6844us`, and
    `idx=19 dur=6834us`, starting about 4–19 µs before close start and
    completing after the 6 ms settle window. This shows the orchestration can
    hold target calls across `IOServiceClose` and the settle interval while
    they still return `KERN_SUCCESS`, yet no stale node was observed.
  - Attempt 20 logged `cross=5 ok=4 fail=1` (one failed cross call) with no
    stale hit.
  - Interpretation / next step: the held target calls may have been
    preempted before passing the outer lookup/`CHECK()` (or parked before
    `filterLock`), or `filterLock` contention does not persist through the
    owner sweep (runtime `gIOUCFilterCallbacks`/filter-policy presence is still
    unverified). VM-side tracing of the actual kernel parking point and sweep
    order, plus narrower close timing, is needed before claiming the window.
- Build: Info.plist 3.5 / build 35; `build/ISRace-3.5.ipa`, SHA-256
  `5454f36beab575ebd42f4fada2867a2c8aca6b6d1d523e9cd16050fb2191e84c`.
- Autonomous tooling: `tools/0x1break-deploy.py` was added and verified end to
  end (build/package option, Wi-Fi install via `0x1break-install.py`, automatic
  DVT relaunch through a no-root pymobiledevice3 userspace RSD tunnel, control
  `PING` version check, and sequential `0x1break-ctl.py` checks). It relaunched
  v3.5 and observed `OK PONG version=3.5` with no reboot or manual reopen.

### v3.6 — real-time sentinel-walker diagnostic (device run, no hit)

- Purpose: settle the v3.5 ambiguity — were the cross-close target calls
  pre-`__ipc++` (uncounted) or post-`__ipc++` (counted, deferring finalize)?
- Changes (`exploit/0x1break/main.m`):
  - pressure hammers now call an invalid selector (`0x7fff`), keeping the same
    pre-`__ipc++` `CHECK`/`filterForTask` path without growing registry nodes
    or taking the root registry lock;
  - per attempt, create a fresh surface and helper UC, bind the surface to both
    victim and helper, register a victim-owned sentinel node and a
    helper-owned control node whose keys include a per-attempt sequence;
  - during the post-close settle window, repeatedly trigger the selector-14/15
    walker on the helper and classify wake notifications. The victim sentinel
    disappears exactly when terminate phase 3 reaches
    `stop`/`remove_by_owner`; the helper control stays alive;
  - take up to six more walker probes after the hogs stop and calls drain.
  - Attempts where the diagnostic could not be initialized are logged as
    `unavailable` because the exact init step was not yet logged.
- First physical-device run (`ISRace-3.6.ipa`, installed over Wi-Fi and
  relaunched via DVT without reboot; Sanity passed, Live Oracle passed, Stale
  Oracle no hit):
  - v33 32 attempts: `calls=67734 ok=6121 cross=97 crossOk=48 prime=11
    aftSetOk=11 stuck=0 maxFinal=6652us elapsed=376868us`; walker
    `lk=0x0 uk=0x0 tagged=0 other=0` -> no stale hit.
  - Attempt 4 (`cfg=3`, 12 targets, 10 hogs): 12 target calls crossed close and
    all 12 returned success; 8 completed after settle (top durations 6652,
    6623, 6600 µs). Sentinel was seen in all 43/43 settle probes (last at
    +6055 µs); post probes `[1/1, 0/1, 0/1, 0/1, 0/1, 0/1]` showed it swept
    only after those calls drained.
  - Attempt 5 (`cfg=0`, 4 targets, 8 hogs): 4 target calls crossed close and
    all returned success; 3 completed after settle (max 6188 µs). Sentinel was
    seen in all 30/30 settle probes; post probes were `[0/1, ...]`, already
    swept immediately after drain.
  - In attempts with no held target call, the sentinel disappeared at probe
    #2–#4, i.e. 86–598 µs after close (typically ~200–300 µs), consistent with
    asynchronous finalize/`stop`/`remove_by_owner` when `__ipc == 0`.
  - Conclusion: the calls held across settle in attempts 4–5 were already
    counted in `__ipc` (post-`__ipc++`) and therefore deferred finalize; v3.5
    did not park a target in the uncounted pre-`__ipc++` gap. No stale node.
- Build: Info.plist 3.6 / build 36; `build/ISRace-3.6.ipa` (56,370 bytes,
  SHA-256 `c7f9dc7039ec15f0fafe22f684270a60fb7f6f0765f41a8ab895d7e3e82cb912`).
- Next: instrument which pre-`__ipc++` step (lookup/`CHECK`, `filterLock`,
  optional `io_filter_applier`, OOL descriptors) a target actually occupies
  when frozen, log the exact sentinel init failure reason, and retune the
  orchestration to park a selector-17 caller strictly before `__ipc++`.

---

## VM testing and host-side tooling

Local VM: `vphone-linux` (`vphone-iPhone17-3-2701`), QEMU `vresearch101`, 8 vCPU
TCG, 8 GiB RAM, iOS 27.0.1 (24A446). It reports `iPhone16,1 D83AP`, so MTE traps
seen on newer devices will not reproduce there, but lifecycle/timing/reclaim
diagnostics match device semantics.

### Tools in this repo

- `tools/kern.py` — read-only view of a decoded Apple fileset kernelcache; maps
  virtual addresses to file offsets via Mach-O segments and fileset entries.
- `tools/disasm.py` — disassemble a VA range using the Theos `llvm-mc`
  (arm64e-apple-darwin).
- `tools/ann.py` — annotated disassembly resolving `bl`/`b` targets to symbols
  from `<kernel>.symbols.json`.
- `tools/ktviews.py` — enumerate `kalloc_type_view` entries from
  `__DATA_CONST,__kalloc_type` / `__kalloc_var` in a decoded kernelcache.
- `tools/0x1break-install.py` — Wi-Fi sideload installer wrapping pinned Splice
  CLI `v1.0.0` and netmuxd `v0.4.4`; reads `login.txt`, prompts for 6-digit
  2FA, redacts secrets, and signs/installs locally. Bundles
  `tools/certs/AppleRootCA.pem` and uses `tools/libsecret_noop.c` (compiled at
  runtime) to prevent keyring credential persistence.
- `tools/guestmem.py` — host-side access to the QEMU guest RAM memfd (8 GiB):
  magic scan, page-table discovery, VA translation (16 KiB pages), list walk,
  dumps. The memfd is found via `/proc/<pid>/fd/*` with target `vphone-ram`.
  `locate_tables` groups candidate mappings by `(L1, L2)` before choosing test
  entries, so nodes spread across different regions no longer break L3 discovery.
- `tools/vmtool.py` — small vsock helper for vphoned RPCs used during VM tests
  (`path`, `log`, `tap X Y`, `read PATH`, `list PATH`, `rpc METHOD JSON`).
- `tools/monitor.c` — compiled with `/usr/bin/clang -O2` (the environment's `gcc`
  shim is broken); polls the registry list every ~1.2 ms from host RAM and logs
  tag counts, tag changes, `ham` (tag `0xE422`), and extra tags (`bee0`, `bed0`,
  …). Optional 6th argument = watch tag (hex, default `0xE422`); for the first
  node with that tag it also tracks the owner UC's lifecycle fields and keeps
  tracking that owner after the node is swept:
  - `wstate` = `+0x48` (`IOService::getState()` word; bit 0 = inactive). The
    earlier `ws0` field read `+0x94`, which is **not** the state field and has
    been removed;
  - `wflags` = `+0x9b` (`IOUserClient` bitfield; idle owner is `0x32`;
    bit2 `defaultLocking`, bit3 `singleThread`, bit4 `setProperties`, bit5
    `opened`);
  - `wf98` = raw qword at `+0x98` (contains `sharedInstance`, `closed` at byte
    1, `__ipcFinal` at byte 2, flags at byte 3, and `__ipc` low half at `+0x9c`);
  - `wipcf`/`wipc` = byte at `+0x9a` (`__ipcFinal`) and word at `+0x9c` (`__ipc`);
  - `wstarted` = byte at `+0xf0` (UC started flag).
  The monitor takes `<memfd> <l1_phys> <root_va> <dur_ms> <interval_us>
  [watch_tag]`; L1/root are per-boot values and must be passed explicitly.
  Validated against idle system UCs (`wstate=0`, `wflags=0x32`,
  `wf98=0x32000000`, `wipcf=0`, `wipc=0`, `wstarted=1`). Verified that
  `terminatePhase1` at `0xaedad18` sets bit 0 of the `+0x48` state byte via
  `(old&0xe0)|1`.

### Typical VM loop

```sh
# fresh boot: unlock, install, launch
python3 tools/vmtool.py rpc screen.unlock '{}'
/mnt/vphone/vphone-linux/tools/install-ipa.py build/0x1Break-X.Y.ipa \
    --launch com.nottelling.israce --cid 3

# tap 7. Hold helpers so tools/guestmem.py can find the registry root/page tables
python3 tools/vmtool.py tap 215 325
sleep 1
python3 tools/guestmem.py scan     # prints ram_base, L1, L2, L3, root_va
python3 tools/guestmem.py save     # writes /tmp/opencode/scan_state.json

# start host monitor, tap 4. NoSenders race, read guest log
./tools/monitor /proc/<qemu-pid>/fd/<memfd-fd> <l1_phys> <root_va> \
    20000 1000 0xe600 > /tmp/opencode/mon.txt 2>&1 &
python3 tools/vmtool.py tap 215 210
python3 tools/vmtool.py read \
    /var/mobile/Containers/Data/Application/<UUID>/Documents/0x1break.log
```

Button centers at the 430×932 logical resolution used by the helper: button 1
y=96, 2=134, 3=171, 4=210, 5=248, 6=287, 7=325, 8=363 (x=215). Fresh-boot
`tools/guestmem.py scan` derives the root from the tag-`7777` helper nodes
inserted by `7. Hold helpers`; no hard-coded boot addresses are assumed.
Kernelcache inputs (`inputs/27.0.1_24A446.kernelcache.decoded*`,
`inputs/27.2_24B119.kernelcache.decoded*`) are intentionally **not** in this repo;
`tools/` expects decoded fileset caches and `.symbols.json` maps supplied locally.

---

## Repository layout

```text
.
├── README.md
├── .gitignore
├── STATUS.md                      # prominent warning: this project does not work
├── assets/0x1break-logo.png       # 0x1Break logo (README + source for app icon)
├── build/                         # local-only build outputs/IPAs (not tracked in git)
├── exploit/0x1break/
│   ├── Makefile                   # local-only Theos build file (not tracked in git)
│   ├── main.m                     # app, historical diagnostics, AVE lab probe
│   └── Resources/                 # Info.plist + Icon-*.png app icon set (version 0.2.2)
├── inputs/public/
│   ├── kimi-research.md           # public recipe summary
│   ├── rust505-poc.c              # public source reference
│   └── rust505-readme.md
├── notes/
│   ├── iosurface_112477_patchdiff.md  # lab notebook: IOSurface + AVE
│   └── ave_panics/                  # extracted 2026-12-18 AVE panic strings (1, 2, 3)
└── tools/
    ├── ann.py, disasm.py, kern.py, ktviews.py
    ├── guestmem.py                # host VM RAM/PT/registry inspection
    ├── vmtool.py                  # vsock RPC helper for VM tests
    ├── monitor.c                  # fast host registry poller
    ├── 0x1break-install.py        # Wi-Fi local-signing sideload installer
    ├── 0x1break-ctl.py            # remote control/log client
    ├── 0x1break-deploy.py         # build/install/relaunch/check driver
    ├── libsecret_noop.c           # no-persistence libsecret shim source
    └── certs/AppleRootCA.pem      # verified Apple Root CA for GSA TLS
```

Excluded by `.gitignore`: `exploit/0x1break/.theos/`, `build/ipa_stage/`,
`tools/__pycache__/`, `tools/monitor` binary, decoded kernelcaches and symbol
maps, and local VM logs.

`notes/iosurface_112477_patchdiff.md` contains the detailed byte-level
reverse-engineering notes through v3.6 and the AppleAVE2 CVE-2026-112705 work
(section 25 and later updates), including the corrected IOSurface patch diff
(sticky flag on the owner UC at `+0xf1`), lifecycle ordering, preemption
experiments, the v3.0–v3.2 no-more-senders work, the v3.3 normal-close window
experiment, the v3.4 remote control/log server and device results, the v3.5
filterLock-gated orchestration and autonomous deploy tool, the v3.6
sentinel-walker diagnosis, and the 27.0.1 AVE loop geometry, loop-2 SPS
overwrites, panic receipts, and 27.2 validation diff; this README summarizes
the same arc.

---

## Current blockers and next steps

1. **Active lead — AppleAVE2 CVE-2026-112705 (no KRW yet).** The 27.0.1
   `AVE_PSGen::Init` fill gives a fixed-start, small-constant (`w24` in 0..15,
   controlled by profile/DPB) overwrite of the client's copied VPS/SPS/8,576 /
   3,016 / 24,024-byte fields and the two SPS-entry loop-2 counts. `w24=1` at
   `N=16463` explains the two surface-pool panics; `HEVC_MainStill_4_0` gives
   `w24=0`, which survived `N=8/9/1775/3595/3596`; `N=20067` faults at the
   mapped limit `client+0x18000`. The 27.2 diff now identifies exactly which
   fields were unvalidated in 27.0.1 (see the CVE section). Next: trace the
   27.0.1 consumers of those fields in `HEVC_SPS::Generate`,
   `Write_seq_parameter_set_rbsp`, PSGen object construction, and the encoder
   pipeline; determine whether the loop-2 SPS counts/`entry+8`, the VPS/SPS
   fields, or the 8,576-byte blob fields at `+12/+104/+108/+8508` feed a length,
   index, count, or pointer without a remaining bounds check; and find whether
   a user-space VideoToolbox property can set them. The 27.0.1 user-space
   `VideoEncoder` binary is not available locally, so the 27.2.1 binary and live
   readbacks are being used as proxies. Bounded `w24=0` sweeps at higher safe
   thresholds can be run once a candidate consumer is identified.
2. **IOSurface dead end confirmed — no-more-senders teardown (v3.0–v3.2).** The
   normal `IOServiceClose` path runs `ipcEnter(kIPCLockWrite)`, so the closer is
   counted in `__ipc` and phase 2 sets `__ipcFinal=1`, draining every counted
   selector-17 caller before `remove_by_owner`. Dropping the last send right does
   not help: in-flight MIG calls hold send rights until their handlers return, so
   `iokit_connect_no_senders`/`clientDied`/`clientClose` cannot run while a
   selector-17 caller is still in flight. Device v3.2 confirmed this.
3. **IOSurface remaining lead — normal-close lookup/`CHECK()` → `__ipc++` gap
   (v3.3–v3.6, no hit yet).** A caller that passed the outer port lookup/retain
   (`0xa90b25c` vtable retain) and MIG size/`CHECK()` checks but has not reached
   `callExternalMethod()`'s `ldadd` (`0xaf6c398`) is invisible to phase 2's zero
   check. If phase 2 runs finalize/`remove_by_owner` before that caller resumes,
   its `register` lands after the sweep. v3.4 ran the v3.3 scheduling/QoS/hog
   race remotely twice with no hit. v3.5 pre-saturates the per-UC `filterLock`
   (UC+192/+200) with pressure threads before releasing low-QoS targets, then
   freezes them across close and a 6–10 ms settle window; its first run held
   four target calls across close+settle (`prime=4`, durations ~6.8 ms) but
   still produced `walker tagged=0`. v3.6 added a per-attempt live
   sentinel-walker diagnostic: in attempts where calls stayed held across
   settle, the victim sentinel survived the entire settle window and vanished
   only after those calls drained, proving the held calls were counted past
   `__ipc++` (post-`__ipc++`) rather than parked in the uncounted gap. With no
   held call, the sentinel was swept ~86–598 µs after close. Next: park a target
   strictly before `__ipc++` (which is only the outer lookup/`CHECK`,
   `filterLock` / optional filter callback, or OOL descriptor setup), log the
   exact sentinel init failure reason in `v33 diag ... unavailable` attempts,
   and retune the close/target/hog schedule. OOL `withAddressRange` is still
   unusable for selector 17 (slow success makes dispatch reject; fast failure
   returns immediately).
4. **Stale node survival confirmation / leak.** Watch the owner lifecycle with
   `tools/monitor` (`wstate`, `wflags`, `wf98`, `wipcf`, `wipc`, `wstarted`) for
   a tag-`e600` node that remains after owner teardown. If one survives, reclaim
   the freed owner slot with same-type UCs bound to the trigger surface and read
   `ref3..ref7` (five uninitialized node qwords) for kernel pointers; otherwise
   look for a controlled same-bucket (`bucket 368`) reclaim object with useful
   fields at `+0xd8`/`+0x108`/`+0x110`/`+0x118`. No kernel read/write exists yet.
5. **Physical-device validation and autonomous loop.** The physical iPhone 15
   Pro Max is available over Wi-Fi. v0.2.2's UI only exposes the AVE button;
   use `tools/0x1break-ctl.py` (`run sanity`, `run live`, `run stale`,
   `run v33 32`, `run ave <n> [profile]`, `log`, `watch`) for everything else.
   Reboot before fresh IOSurface race tests when practical; app
   updates/relaunches through `tools/0x1break-deploy.py` do not require a reboot
   or manual reopen. Example:
   `./tools/0x1break-deploy.py --build --host <iphone-ip> --checks ave=1775` is
   supported for safe AVE sweeps, while `sanity,live,stale,v33` remain the
   historical IOSurface sequence. AVE commands are panic-capable: capture a
   panic receipt before running anything that crosses a known boundary, and do
   not run casual large `N` tests. It reports logs live; no manual
   `0x1break.log` copy is needed while the app is reachable. Do not restore
   historical research-app releases/tags; the only releases published here are
   the Terminus IPA builds under `terminus-ipa/`. Commit meaningful updates to
   the repo and keep `login.txt` ignored/private.

---

## Build hashes and artifacts

Earlier research-app GitHub Releases and tags have been removed; research-app
release/tag links in this repository's history are dead. All retained local
research builds live under `build/`. The Terminus IPA downloads are published
in this repository's Releases and built from `terminus-ipa/`.

| File | SHA-256 | Notes |
|---|---|---|
| `build/0x1Break-0.3.1.ipa` | `54ac00b39bc61ed88e96e7f23d52fedbe14efa9f30144dac5ff7f551efcbbf9e` | **rebuilt 0x1Break v0.3.1** (135,235 bytes, build 7, local-only): adds lab callback status/byte counters and `float:`/`int:` scalar syntax; installed with `--singlethread` and running on device (pid 1381); `usage0_floatq` returned two successful callbacks (476/166 bytes), DPB `-17691` follow-ups rejected cleanly |
| `build/0x1Break-0.3.1.ipa` (earlier committed build, now ignored) | `7583ee810d928a748e9ea5158334ac9bbed995d6bb4db739c1e588a88b112450` | earlier **0x1Break v0.3.1** (133,675 bytes, build 7) from commit history |
| `build/0x1Break-0.3.ipa` (local-only) | not recorded | **0x1Break v0.3** (build 6): remote VT/AVE lab harness |
| `build/0x1Break-0.2.2.ipa` | `ee0dc3f8239302561a5b0d1e51d406f2d8e7607d0badcf9f7a32ffd3d7e7325c` | **0x1Break v0.2.2** (111,899 bytes, build 5): single `Run AVE (N=16463)` button, larger log view, obsolete race buttons and dead tap handlers removed; normal launch never auto-triggers; opt-in `--ave-autorun`/`OX1BREAK_AVE_AUTORUN=1`; installed and verified in place on device |
| `build/0x1Break-0.2.1.ipa` | `dee904eb2e594415f41b4889ed3d8d8f3c18d085c76704a987b45bcb0c3bf218` | **0x1Break v0.2.1** (115,936 bytes, build 4): legacy nine race buttons plus opt-in AVE probe; installed in place on device |
| `build/0x1Break-0.2.ipa` | `a3b00712ffd8593860c47f5d15d2ca680fb35f4cae970b699f54dda7a7b188e2` | **0x1Break v0.2** (113,748 bytes): adds the 0x1Break app icon; top-right `0x1Break v0.2`, same bundle id `com.nottelling.israce`; includes the AVE `RUN ave` lab probe |
| `build/0x1Break-0.1.ipa` | `fc8ab1395cdf972756db1561f071818253fdb4f349b6ef2732d1e3fdee629716` | **0x1Break v0.1** (59,129 bytes): first rebranded dark-theme app, top-right `0x1Break v0.1`, same bundle id `com.nottelling.israce`; includes the AVE `RUN ave` lab probe |
| `build/ISRace-0.1.ipa`–`ISRace-3.6.ipa` | see below | historical ISRace builds (v0.1–v3.6) |
| `build/ISRace-2.0.ipa` | `634aaa4c6cad85ee43922be924e05ba347dcdbe9ada285970b5b22001c92f12d` | physical-device extra-send-right test |
| `build/ISRace-2.4.ipa` | `aa3aff42ce596618fda5a4c90133acf9b5aa46d405a0d7e86e12ac64f87877ed` | storm timeline; VM + physical |
| `build/ISRace-2.5.ipa` | `6ce7aeb3bbc67d59b8a050e86c5c24bb375cb17251b48055a04e06b3bf4cae4c` | VM retain-port `mod_refs` test |
| `build/ISRace-2.6.ipa` | `5a06ac4f957692760f5465959a321551019d60fc9dd6708db5a59589ae74bc79` | VM retain-port `extract_right` test |
| `build/ISRace-2.7.ipa` | `407a29f7bc4a1c9d24b35a163539738fae53e7a652c8ce80a794bdf36bd7dde0` | VM preempt race, 100 attempts |
| `build/ISRace-2.8.ipa` | `037757b7f166065c968d6bcaa32614893ab4ef3f8003340e8d4e052523fd9b1b` | VM preempt race + CPU hogs |
| `build/ISRace-2.9.ipa` | `285afe4b6628e9b7250ca8995b84d966ce586df7321670dd7fa117d646ec6f33` | VM preempt race + hogs released after close; tested |
| `build/ISRace-3.0.ipa` | `fa73f8292f01f8f55a3e34b7f9b6fed670faabe0945a0a90caf19ff0b4db3830` | v3.0 no-more-senders trigger + baseline; VM baseline tested |
| `build/ISRace-3.1.ipa` | `16e0ef7311512af0a685ee5fccd8b1a575fa68dd2ceb2957de792df8abaf66f8` | v3.1 no-more-senders + persistent helper (`Hold helpers`); VM/device race pending |
| `build/ISRace-3.2.ipa` | `5a8639df3e2e199fb190c20ab14c91a619d2a64dc762bc89fe77a53ab5dd3886` | v3.2 no-more-senders race/base with full microsecond timing instrumentation; device run complete (no-more-senders race disproved) |
| `build/ISRace-3.3.ipa` | `263c285397f07af1fbcdb5d390ee5ef29bea039e593f4946eeadb9ca45af3855` | v3.3 normal-close lookup/CHECK → `__ipc++` window race (32 attempts, QoS/hogs, 512-UC reclaim, 0x66xx stale-hit detection); device run no hit |
| `build/ISRace-3.4.ipa` | `0b724d0593b697cdae1c42cbcdc10c7e083e22771817d676f6fa7a465bf6ccd5` | v3.4 = v3.3 race + remote TCP control/log server (`:23230`, Bonjour `_israce._tcp`, now `_0x1break._tcp`) and host client `tools/israce-ctl.py` (now `tools/0x1break-ctl.py`); two remote device runs: Sanity/Live pass, v33 no hit |
| `build/ISRace-3.5.ipa` | `5454f36beab575ebd42f4fada2867a2c8aca6b6d1d523e9cd16050fb2191e84c` | v3.5 filterLock pressure/target/hog orchestration + warm/lead logging + `RUN` arg fix + autonomous `tools/israce-deploy.py` (now `tools/0x1break-deploy.py`); first device run: Sanity/Live pass, v33 `prime=4` but no stale hit |
| `build/ISRace-3.6.ipa` | `c7f9dc7039ec15f0fafe22f684270a60fb7f6f0765f41a8ab895d7e3e82cb912` | v3.6 per-attempt sentinel-walker diagnostic + invalid-selector pressure hammers; device run: Sanity/Live pass, Stale/v33 no hit, held target calls shown counted (post-`__ipc++`) |

Older builds `ISRace-0.1.ipa` through `ISRace-2.3.ipa` are also in the local
ignored `build/` directory for reproducibility of earlier experiments.
Research-app IPAs and build outputs are not tracked, so the source tree and git
history are the reference artifacts. The Terminus IPA in `terminus-ipa/` is
released through GitHub Releases instead.

---

## Scope / responsible use

This repository is security research and a diagnostic harness for a specific
patched iOS version. It does not ship a complete jailbreak or kernel exploit. Use
it only on devices you own or are explicitly authorized to test. The app is
provided as-is with no warranty; race experiments intentionally stress userclient
teardown and can leave stale kernel objects or require a reboot.
