> [!WARNING]
> **THIS PROJECT DOES NOT WORK.** There is no working exploit, kernel read/write (KRW), KASLR leak, SPTM bypass, jailbreak, or usable payload in this repository. Everything here is unfinished security research, diagnostic code, and static/live evidence. Crashes and panics are not exploitation. Check `STATUS.md` for details.

# SmartIO DMA path: static kernel trace and DART topology

## Two different artifacts

Do not conflate these binaries:

- `SmartIOFirmware_ASCv6.bin` is the standalone RTKit SmartIO firmware
  Mach-O under `inputs/d84ap/`. It has a low virtual-address layout
  (`__TEXT` at `vmaddr 0`) and contains the `_RTK_thread_create` insertion at
  VA `0xc918`.
- The parent kernelcache contains the driver code
  `AppleSmartIOControl` and `AppleT8110DART`. Its code lives at high canonical
  static VAs such as `0xfffffff00965785c` and `0xfffffff009693818`.

The static SmartIO firmware comparison is described in
[static-analysis.md](static-analysis.md). This document describes the
kernelcache driver call chain that could link SmartIO DMA setup to a T8110
DART object.

## Static DeviceTree link

From `inputs/d84ap/v2701/DeviceTree.d84ap.bin` (and verified identical in the
selected topology for 27.2.1):

- `/device-tree/arm-io/sio` is compatible `iop,ascwrap-v6` and has
  `iommu-parent` phandle `0x6b`, which resolves to
  `/device-tree/arm-io/dart-sio/mapper-sio`.
- `/device-tree/arm-io/dart-sio` is compatible `dart,t8110`, with
  `instance = TRAD`, `page-size = 0x4000`, `dart-options = 0x25`,
  `sid-count = 0x10`, `vm-base = 0x10000000000`, and
  `vm-size = 0x30000000000`.
- Mapper children under `dart-sio` have phandles `0x6b` (`mapper-sio`),
  `0x6c` (`mapper-aes`), and `0x6d` (`mapper-admac`).
- `/device-tree/arm-io/sio/iop-sio-nub` has phandle `0x68` and contains an
  empty `no-firmware-service` property. Its child
  `/device-tree/arm-io/sio/iop-sio-nub/sio-dma` has phandle `0x69` and is
  compatible `sio-dma-controller`.
- `/device-tree/arm-io/admac-sio` (phandle `0xef`) has `iommu-parent = 0x6d`,
  resolving to `/device-tree/arm-io/dart-sio/mapper-admac`.

This is static firmware topology. It does not prove which nodes bind at
runtime, which mapper DART uses, or that SmartIO DMA operations reach SPTM
validation or violation handling.

## Kernelcache direct-call trace

`tools/gen_evidence.py` verifies these direct BL sites from raw kernelcache
text bytes and resolves symbols from the supplied flat JSON symbol maps. The
trace is mirrored in `.work/smartio_trace.md` and `.work/smartio_trace.json`
and embedded in `evidence/smartio_dma.json`.

### `AppleSmartIOControl` setup path

`_OUTLINED_FUNCTION_0` (27.0.1 `0xfffffff009653ecc`, 27.2.1
`0xfffffff00969a31c`) directly calls, in order:

1. the primary local `_getDARTMapping` implementation (27.0.1
   `0xfffffff0096575a8`, 27.2.1 `0xfffffff00969d9f8`) via a BL at
   27.0.1 `0xfffffff009654254` / 27.2.1 `0xfffffff00969a6a4`;
2. `setupMapRanges` (27.0.1 `0xfffffff00965785c`, 27.2.1
   `0xfffffff00969dcac`);
3. `sendTunables` (27.0.1 `0xfffffff009657be8`, 27.2.1
   `0xfffffff00969e038`);
4. `sendPSRegisters` (27.0.1 `0xfffffff0096586a0`, 27.2.1
   `0xfffffff00969eaf0`);
5. `sendSIORegisters` (27.0.1 `0xfffffff0096588f0`, 27.2.1
   `0xfffffff00969ed40`);
6. `sendPowerConfig` (27.0.1 `0xfffffff009658bdc`, 27.2.1
   `0xfffffff00969f02c`);
7. `setupShims` (27.0.1 `0xfffffff009658118`, 27.2.1
   `0xfffffff00969e568`);
8. `setupDevices` (27.0.1 `0xfffffff009658424`, 27.2.1
   `0xfffffff00969e874`).

Nested direct calls verified in both builds:

- `setupMapRanges` calls a local helper (27.0.1 `0xfffffff009657b2c`,
  27.2.1 `0xfffffff00969df7c`) and a shared mapping helper (27.0.1
  `0xfffffff0096576b0`, 27.2.1 `0xfffffff00969db00`).
- `setupShims` calls `populateShimPowerGateProperties` (27.0.1
  `0xfffffff009657f1c`, 27.2.1 `0xfffffff00969e36c`), the local helper, and
  the shared mapping helper.
- `setupDevices` calls the local helper.
- `populateShimPowerGateProperties` calls the local helper twice.

Static strings recorded at both builds include `map-range`, `dmashim`,
`device-type`, `enable-shim-power-gating`, and `shim-power-gate`. For example,
27.0.1 addresses are `0xfffffff0077a4527`, `0xfffffff0077a4792`,
`0xfffffff0077a483f`, `0xfffffff0077a46e7`, and `0xfffffff0077a4700`;
27.2.1 addresses are `0xfffffff0077b0f37`, `0xfffffff0077b11a2`,
`0xfffffff0077b124f`, `0xfffffff0077b10f7`, and `0xfffffff0077b1110`.

A 16-byte global data table sample is also recorded: 27.0.1 at
`0xfffffff0080904d8` (`98d7d80000001000b846360400001000`) and 27.2.1 at
`0xfffffff0080a2ac8` (`e0d8d9000000100098073b0400001000`). These are raw
file bytes; the runtime meaning of the table remains
`FILL: SmartIO global data table semantics` (see [fill.md](fill.md) for the
derivation procedure).

### `AppleT8110DART::start` setup calls

`AppleT8110DART::start` (27.0.1 `0xfffffff009693818`, 27.2.1
`0xfffffff0096d9c78`) directly calls the following methods in order:

| Callee | 27.0.1 VA | 27.2.1 VA |
| --- | --- | --- |
| `_setup` | `0xfffffff009694270` | `0xfffffff0096da6d8` |
| `_dartSetup` | `0xfffffff009695388` | `0xfffffff0096db7f0` |
| `_dartSetupInstance` | `0xfffffff009696a4c` | `0xfffffff0096dceb4` |
| `_apfSetupInstance` | `0xfffffff009696ed8` | `0xfffffff0096dd340` |
| `_gapfSetup` | `0xfffffff0096978bc` | `0xfffffff0096ddd24` |

Other verified DART symbols in the trace include `registerMapper`,
`setTranslation`, and `_validatePersistentTTBRs`; their addresses are recorded
in `evidence/smartio_dma.json`. There are 21 verified direct call sites in
each build.

## Symbol-identity caveat

For both kernelcaches, the primary implementation at `0xfffffff0096575a8`
(27.0.1) / `0xfffffff00969d9f8` (27.2.1) is labeled only by the synthetic
symbol `_OUTLINED_FUNCTION_0_3` in the supplied symbol map. The matching
`.cold.1` symbols at `0xfffffff00965d93c` / `0xfffffff0096a3d8c` carry the C++
name `AppleSmartIOControl::_getDARTMapping(...).cold.1`. Call context and the
matching cold path support the `_getDARTMapping` identity, but the primary
entry point does not have a directly exported name in the symbol JSON.

## Relationship to the 27.2.1 SPTM evidence

The static evidence shows:

- a D84AP DeviceTree T8110 DART node and mapper phandles behind SmartIO and
  ADMAC SmartIO;
- kernel `AppleSmartIOControl` methods that call a local get-DART path,
  `setupMapRanges`, shim setup, and DART setup methods whose call chain includes
  `_gapfSetup`;
- 27.2.1 SPTM strings and resolver/table mapping for
  `VIOLATION_T8110_DART_UNGANG_GAPF_RACE`.

It does **not** show a captured runtime call trace from SmartIO DMA through a
specific DART mapper into the SPTM GAPF instruction path. Indirect calls,
vtable/PAC-dispatched targets, probe ordering, device matching results, and
SPTM entry/exit behavior are not resolved by direct-call disassembly. In
particular, the presence of a `dart,t8110` node does not by itself prove that
SPTM enforcement is active for SmartIO DMA traffic on this device.

## SmartIO firmware insertion at `0xc918`

Separately, the layout-aware SmartIO firmware semantic diff finds exactly one
instruction insertion between the 27.0.1 and 27.2.1 firmware images: a 4-byte
BL at VA `0xc918` inside `_RTK_thread_create` targeting helper `0x91a0`. The
helper's 28-byte body is byte-identical in both images, while the first 4
bytes after it differ (`9e420014` vs `9f420014`). The helper has 9 direct call
sites in 27.0.1 and 10 in 27.2.1; the extra call is `0xc918`.

That is a static firmware delta only. Its runtime purpose and security effect
remain `FILL: SmartIO runtime reachability`; no live observation or exploit
claim is made.

## Validation limits and non-claims

- No live device trace was captured.
- No kernel R/W primitive or KASLR slide exists in this project.
- No runtime driver binding, DMA registration, SPTM validation path, or
  firmware-insertion effect is demonstrated; all such values remain `FILL:`
  items with derivation procedures in [fill.md](fill.md) and
  [theoretical-bypass.md](theoretical-bypass.md).
- No claim about exploitability, panic behavior, or protection bypass is made.
- SmartIO firmware is not the kernel driver; kernel direct-call evidence and
  firmware code deltas are kept separate.
