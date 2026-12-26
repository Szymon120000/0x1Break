> [!WARNING]
> **Experimental — may fail, panic, or reboot the device.** This fork's
> 0x1Break demo targets only `iPhone16,2` on iOS 27.0.1 (`24A446`). It runs a
> kernel exploit; 1.0.4 completed end-to-end on a physical device on
> 2026-12-26 (KASLR, kernel R/W, SpringBoard lookup at `allproc` index 524 /
> PID 37, RemoteCall `overlay=PASS` with the bouncing logo visible).
> There is no jailbreak; failures, panics, or reboots remain possible and are
> not success. Use at your own risk, keep a backup, and do not use on a
> daily-driver device.

# Terminus

Terminus is an Apple Neural Engine kernel read/write primitive supporting iOS
27.0 through 27.2.1. It uses exact machine/build profiles to resolve KASLR,
prepare the required ANE models and expose serialized kernel buffer I/O, and
has been tested on the device/build pairs listed below. iOS 26.x and iOS 18.x
are not susceptible to this bug.

The repository also includes a demo that uses Terminus to demonstrate
RemoteCall access to and interaction with SpringBoard.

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

`Demo` contains a SpringBoard remote-call demonstration built on
Terminus. It installs an animated overlay that remains active after Demo exits.
Reboot before retrying if `Documents/bulk_session.open` survives a run.

### 0x1Break demo (iPhone16,2 / 24A446)

This fork turns `Demo` into a single-button **0x1Break** app for
`iPhone16,2` / `24A446`:

- The app icon and the SpringBoard overlay use the 0x1Break logo
  (`demo/app/Assets.xcassets/AppIcon.appiconset/appicon-1024.png` and
  `demo/app/revealer_squircle.png`).
- Tapping **run 0x1Break** runs KASLR recovery, the Terminus kernel R/W setup,
  then the Duo RemoteCall into SpringBoard. On success the app exits and the
  logo bounces edge-to-edge in a full-screen SpringBoard overlay.
- Version 1.0.10 (build 11) keeps bounded copies of SpringBoard's window and
  subview arrays alive during gravity scans, preallocates their keeper, logs
  each scanned view, and times out a stalled RemoteCall instead of waiting
  forever. It retains the 1.0.8 reboot-required marker, which blocks another
  Duo RemoteCall on the same boot after cleanup requests a reboot. It also
  keeps nil-subview handling, the optional DVD logo overlay, periodic run-loop
  check-ins, and connected-scene fallback. Gravity samples device tilt while
  Demo is open, then installs a looping Core Animation on SpringBoard's icon
  views; motion is not tracked after Demo exits. Turn gravity off and run again
  to remove the animation.
- The standard iPhone 16 (`iPhone17,3`) on build `24B119` is not supported.
  Its exact ANE profile and RemoteCall layout remain unvalidated, and support
  is deferred because no test device is available.
- The exact-build kernelcache is bundled as
  `resources/kernelcache.iphone16,2-24A446` (sha256
  `71d3232aff357cf0e26d7252230cbcbc366b1f48d902de3d7fa5c13feea6f243`), so no
  network download is needed at runtime.
- SpringBoard is resolved by walking the exact-build `allproc` list
  (`0xfffffff00b364580` on `24A446`), reading `p_pid` at `proc+0x60` and
  `p_comm` at `proc+0x55c`. A sandboxed app cannot enumerate other processes
  through `sysctl(KERN_PROC_ALL)`, so that path only acts as an optional fast
  path; the PID hash table remains a fallback.
- **Releases and CI moved:** the unsigned IPA is now built and published from
  [`Szymon120000/0x1Break`](https://github.com/Szymon120000/0x1Break) at
  https://github.com/Szymon120000/0x1Break/releases (previous repository
  `Szymon120000/0x1break-terminus-ipa` is archived).
- If a run fails or reaches a RemoteCall milestone, the app shows the last
  failure line on-screen and uploads the tail of `Documents/Demo.log` over
  HTTPS to a private `ntfy.sh` topic (with `ntfy.adminforge.de` as fallback and
  retries) so the log can be read over the air without a cable. The full log
  is also available in the app's Documents directory (`UIFileSharingEnabled`).

#### Building the unsigned IPA

The repository-root `.github/workflows/build-unsigned-ipa.yml` builds `Demo`
from `terminus-ipa/` unsigned on a GitHub-hosted macOS runner and packages
`Payload/Demo.app` with the bundled exact kernelcache as
`0x1Break-Terminus-unsigned-<version>.ipa`. The app is not signed; sign/sideload
it with your own certificate. Local builds require an Xcode
installation with a compatible iOS SDK (Xcode 27 requires Apple silicon and
macOS Tahoe 26.6 or later).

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
