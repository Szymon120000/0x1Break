> [!WARNING]
> **Experimental — may fail, panic, or reboot the device.** The current Demo
> runs KASLR recovery and initializes kernel read/write on its exact supported
> targets. A historical 1.0.4 build completed on `iPhone16,2` / `24A446` with
> a SpringBoard overlay; build 1.0.11 no longer makes SpringBoard RemoteCalls.
> There is no jailbreak; failures, panics, or reboots remain possible and are
> not success. Use at your own risk, keep a backup, and do not use on a
> daily-driver device.

# Terminus

Terminus is an Apple Neural Engine kernel read/write primitive supporting iOS
27.0 through 27.2.1. It uses exact machine/build profiles to resolve KASLR,
prepare the required ANE models and expose serialized kernel buffer I/O, and
has been tested on the device/build pairs listed below. iOS 26.x and iOS 18.x
are not susceptible to this bug.

The repository also includes a demo that initializes Terminus's kernel
read/write primitive and reports its status. The demo does not interact with
SpringBoard.

## ANE parser bug

ANE models describe their inputs and outputs as numbered planes. As of iOS
27.2.1, the HWX parser trusted the plane ID supplied by each `PlanarMap`
through property `0x581`, even though only values 0 through 3 were valid. It
then used that number as an index into temporary stack and heap tables. A much
larger ID could therefore make the parser read or overwrite 32-bit values
outside those tables.

Terminus arranges otherwise valid HWX graphs so those misplaced writes become
useful zero and unsigned-max kernel stores. It combines them with a normal
kernel copyout path to provide the read/write primitive below.

Apple fixed the issue in iOS 27.3 beta 1 (`24C5037i`) by rejecting plane IDs
above 3 before they reach the vulnerable code.

## Primitive

Terminus uses ANE operations to redirect a `host_statistics64` cache for
kernel reads and to compose kernel writes. It restores the affected cache
state before returning to the caller. H12 targets can keep an acknowledged
bulk session open for repeated operations. The public API is in
[krw.h](sources/krw/krw.h).

On iPad mini (A17 Pro), `iPad16,1`, and iPhone SE (2nd generation),
`iPhone12,8`, with build `24B156`, `krw_init` uses ANE to set up one Unix
socket. The kernel manages its receive queue. Terminus then waits for ANE
work to finish. Later `krw_kreadbuf` and `krw_kwritebuf`
calls use the socket without loading an ANE model. Each socket call accesses
at most eight bytes within one 16 KiB kernel page. Writes check the copied
bytes. If a step fails, they try to restore the original bytes. One public
write is limited to 1 MiB. The caller must supply a mapped kernel address.

For these targets, build with `ARCHS=arm64e`. `RUN TESTS` or `--auto` checks
a kernel read and an eight-byte write and restore, makes 128 more reads after
ANE stops, and calls `krw_deinit`. Deinitialization restores the socket queue
and releases both file descriptors and the locked app page. Five earlier
physical-device runs passed 50,000 reads and 2,500 write-and-restore cycles
in total, with no reported operation or cleanup failure. These five runs do
not measure long-term reliability. The iPhone SE socket route uses addresses
verified in its exact kernelcache.

### How the stable carrier works

During `krw_init`, ANE finds the app's socket and the kernel address that
maps the same physical memory as one locked 16 KiB app page. The app puts a
synthetic `mbuf` header, the metadata for a socket message, on that page.
One ANE write points the kernel-owned receive queue's tail at this header.
Terminus then stops ANE.

For each chunk, the app sets the header's data address to a mapped kernel
address supplied by the caller. `recv(MSG_PEEK)` copies up to eight bytes
from that address; `send` copies up to eight bytes to it. Writes are read
back, with a restore attempt on failure. `krw_deinit` restores the queue,
closes the sockets, and unlocks and unmaps the page.

## Demo

`Demo` initializes KASLR recovery and Terminus kernel read/write, then remains
open and reports the result. It does not make a SpringBoard RemoteCall or
change the Home Screen.

### 0x1Break demo (iPhone16,2 / 24A446)

This fork turns `Demo` into a single-button **0x1Break** app:

- The app icon uses the 0x1Break logo at `demo/app/Assets.xcassets/AppIcon.appiconset/app-icon-1024.png`.
- Tapping **run 0x1Break** runs KASLR recovery and initializes the Terminus
  kernel read/write primitive. The app stays open and reports success or the
  last failure.
- Version 1.0.13 (build 14) adds a host-side client for connecting to the
  foreground app by device IP and pulling `Demo.log`. It retains the 1.0.12
  removal of Home Screen gravity, CoreMotion sampling, the DVD-logo overlay,
  and SpringBoard RemoteCall code from the Demo target.
- Version 1.0.14 (build 15) extends the same token listener into a command
  channel the host drives while the app is foregrounded: `STATUS` reports
  version/machine/KRW state, `KRW_INIT` runs the one-button init remotely,
  and `SPTM_OBSERVE` / `SPTM_WRITE_TEST` run the backend-neutral SPTM
  discovery layer (`sptm/device/src/sptm_discover.c`) over Terminus KRW.
  Observe derives and binds every read-derivable FILL (map pointer, both
  indexes, gates) from validated reads and returns a JSON observation;
  write-test additionally writes the shared entry's active counter +1
  through KRW, reads it back, and restores it — only after a valid
  preflight snapshot, and never with `kcall`.  Slide and state VAs remain
  required caller-supplied inputs and fail closed when absent.  Host
  driver: `terminus-ipa/demo/tools/demo_cmd.py`; falsifier check:
  `sptm/tools/check_observations.py`.  No GAPF race trigger or protection
  effect is claimed.
- Version 1.1.0 (build 16) is the DVD-logo build: the home screen is just
  the full-screen bouncing 0x1Break logo (tap it to run; small status and
  token footer for the command channel).  Every validated Terminus KRW
  profile is whitelisted in Demo — iPhone12,1/12,3/12,8, iPhone16,2,
  iPhone19,2, iPhone19,4, iPad12,1/12,2, and iPad16,1 on their exact
  builds — and the resolver downloads the exact kernelcache for the
  running device on first use (iPhone16,2/24A446 remains bundled for
  offline use).  GitHub Releases are published only for 1.1.x versions;
  other versions ship as workflow artifacts only.
- Version 1.1.1 (build 17) bundles nine exact-build kernelcaches in the
  app (compressed IMG4 members from the matching restore IPSWs; the
  resolver also accepts the raw decompressed form): iphone12,1-24B156,
  iphone12,3-24B156, iphone12,8-24B156, iphone12,8-24A446,
  iphone16,2-24A446, iphone19,2-24A446, iphone19,4-24A94425,
  ipad12,1-24A446, and ipad16,1-24B156.  Each was verified host-side by
  decompressing it and re-deriving the profile's `__TEXT_EXEC` base with
  `tools/target_profile.py`.  Community devices in this set need no
  network download on first run; the IPA is correspondingly large
  (~230 MB uncompressed resources).
- The theoretical SPTM research is not integrated into Demo. Its device
  adapter has no validated live trigger or required runtime values, so this
  build does not attempt or claim an SPTM bypass.
- The standard iPhone 16 (`iPhone17,3`) on build `24B119` is not supported.
  Its exact ANE profile remains unvalidated, and support is deferred because
  no test device is available.
- The exact-build kernelcache is bundled as
  `resources/kernelcache.iphone16,2-24A446` (sha256
  `71d3232aff357cf0e26d7252230cbcbc366b1f48d902de3d7fa5c13feea6f243`), so no
  network download is needed at runtime.
- **Releases and CI moved:** the unsigned IPA is now built and published from
  [`Szymon120000/0x1Break`](https://github.com/Szymon120000/0x1Break) at
  https://github.com/Szymon120000/0x1Break/releases (previous repository
  `Szymon120000/0x1break-terminus-ipa` is archived).
- The app serves `Documents/Demo.log` over a direct TCP listener on port 8765
  only while it is in the foreground. Approve the iOS Local Network prompt.
  From a trusted machine on the same LAN, run
  `python3 terminus-ipa/demo/tools/pull_demo_log.py DEVICE_IP --token 'PULL TOKEN_FROM_APP' --output Demo.log`.
  The tool validates the byte-count response and writes the log locally; it
  sends only the read-only `PULL` request and exposes no remote write commands.
  The token is regenerated each launch. The connection is unencrypted, so use
  a trusted private LAN. No external logging service is used.

#### Building the unsigned IPA

The repository-root `.github/workflows/build-unsigned-ipa.yml` builds `Demo`
from `terminus-ipa/` unsigned on a GitHub-hosted macOS 26 Intel runner using
Xcode 26.6. It packages `Payload/Demo.app` with the bundled exact kernelcache as
`0x1Break-Terminus-unsigned-<version>.ipa`. The app is not signed; sign/sideload
it with your own certificate. Local builds require an Xcode installation with
a compatible iOS SDK. Xcode 27 is also supported, but requires Apple silicon
and macOS Tahoe 26.6 or later.

## KASLR slide recovery

Terminus now recovers the slide from freed kernel-stack pages. A truncated
LZFSE `bvxn` stream makes a sandboxed compressed-file read return pages that
the decompressor did not initialize. The resolver grooms freed kernel stacks,
recognizes frame chains, and votes their saved return addresses against the
exact kernelcache. It publishes a slide only when the leading vote has at
least 12 distinct return addresses and twice the runner-up's support.

This is the repository's sole KASLR resolver. On a cold run, Terminus uses the
vendored `libgrabkernel2` path to download the current machine/build
kernelcache from Apple's firmware CDN and caches it under the app's Caches
directory. A bundled `kernelcache.<profile>` or `kernelcache` resource can be
used for offline runs. In either case the resolver checks the kernel UUID (or
the running `kern.version` when UUID access is restricted) and then checks the
static kernel base against the exact Terminus target profile.

The LZFSE disclosure is fixed in iOS 27.3. Terminus's supported 27.0 through
27.2.1 builds remain in range; a fixed build fails closed after the trigger
stops returning pages.

## Device support

Support is tied to an exact device and OS build, not an iOS version alone.
Terminus has been tested on these device/build pairs:

| Device | iOS version | Build |
| --- | --- | --- |
| iPad mini (A17 Pro, `iPad16,1`) | 27.2.1 | `24B156` |
| iPhone 15 Pro Max (`iPhone16,2`) | 27.0.1 | `24A446` |
| iPhone 11 (`iPhone12,1`) | 27.2.1 | `24B156` |
| iPhone 11 Pro (`iPhone12,3`) | 27.2.1 | `24B156` |
| iPhone SE (2nd generation, `iPhone12,8`) | 27.0.1 | `24A446` |
| iPhone SE (2nd generation, `iPhone12,8`) | 27.2.1 | `24B156` |
| iPhone 18 Pro (`iPhone19,2`) | 27.0.1 | `24A446` |
| iPhone Duo (`iPhone19,4`) | 27.1 | `24A94425` |

Bringing up a target means deriving its kernel addresses, scratch and copyout
layout, ANE subtype and plane geometry, then adapting native HWX carriers and
validating their reads, writes and cleanup on hardware. Derivation records are
kept in [device_profiles](device_profiles/), with the supporting profile and
model-building helpers in [tools](tools/).

Those details can differ between devices on the same release and between
builds for the same device. Model admission varies as well: some targets load
precompiled carriers directly, while others require a compiler-created clone.
Profiles and models are never assumed portable, and unknown combinations fail
before ANE initialization.

The `iPhone19,2` / `24A446` profile is runtime-validated on iPhone 18 Pro. Its
`arm64e.x1` kernel layout, H18 carrier planes, scratch window, standard kernel
I/O proof and acknowledged bulk session were all verified on the exact build.

The `iPhone16,2` / `24A446` profile keeps the older 39-bit `0xfffffff...`
kernel VA layout. KASLR recovery, kernel R/W, and the Duo RemoteCall overlay
have been runtime-validated on iPhone 15 Pro Max with the exact kernelcache
(1.0.4, 2026-12-26: `allproc` index 524, PID 37, `comm=SpringBoard`,
`RC DUO CALL overlay=PASS window=0x00000079a451fc00
image_view=0x00000079a9a41400 restore=outer-run-loop`). The Duo RemoteCall
path uses the x1 24A446 thread offsets shifted by -0x10. Earlier 1.0.x builds
failed because the profile's `allproc` and `proc_name` values were wrong
(`allproc` read zero and `proc_name` pointed at `p_name` instead of `p_comm`);
both were corrected from the exact kernelcache disassembly.

## Credits

- [0xjohnny](https://x.com/0xjohnny) for developing the ANE kernel exploit.
- [@ecc521](https://x.com/ecc521) for the freed-page KASLR slide resolver.
- [forcequit](https://x.com/forcequitOS) for the RemoteCall work.
- [htrowii](https://x.com/htrowii) for ANE research that helped exploit the
  bug.
- [weezerOSINT](https://x.com/weezerOSINT) for facilitating the team effort
  and creating [Zword](https://github.com/sai2fast/zword), used for high-speed
  reverse engineering.

### Additional credits

- [libgrabkernel2](https://github.com/alfiecg24/libgrabkernel2) by
  [Alfie CG](https://github.com/alfiecg24) for exact-build kernelcache
  downloading.
- [XPF](https://github.com/opa334/XPF) by opa334.
- [darksword-kexploit-fun](https://github.com/wh1te4ever/darksword-kexploit-fun)
  by wh1te4ever.
- [Dopamine](https://github.com/opa334/Dopamine) by opa334.
- [libkrw](https://github.com/Siguza/libkrw) by Siguza.

## License

Terminus is licensed under the GNU General Public License 3.0, with exceptions to [Dopamine](https://github.com/opa334/Dopamine) and any **open-source, MIT licensed** forks derived from Dopamine.
