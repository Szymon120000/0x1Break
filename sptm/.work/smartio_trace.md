> [!WARNING]
> **THIS PROJECT DOES NOT WORK.** There is no working exploit, kernel read/write (KRW), KASLR leak, SPTM bypass, jailbreak, or usable payload in this repository. Everything here is unfinished security research, diagnostic code, and static/live evidence. Crashes and panics are not exploitation. Check `STATUS.md` for details.

# SmartIO DMA path static trace (D84AP / iPhone16,2 / iOS 27.0.1 vs 27.2.1)

Static-only evidence generated from the verified D84AP firmware images and parent kernelcaches.
No device trace, kernel R/W, KASLR slide, or runtime address is present.

## Inputs

| Version | Kernelcache path | SHA-256 | UUID | Symbols JSON |
| --- | --- | --- | --- | --- |
| 27.0.1 | `../inputs/27.0.1_24A446.kernelcache.decoded` | `71d3232aff357cf0e26d7252230cbcbc366b1f48d902de3d7fa5c13feea6f243` | `4060C064-49CF-CA7A-653B-8AE3B2524400` | `../inputs/27.0.1_24A446.kernelcache.decoded.symbols.json` (`528c5033e32a5da68220a8e7968e8950deaf48f4fdccbe7b1181d99491a27f51`) |
| 27.2.1 | `../inputs/27.2_24B119.kernelcache.decoded` | `81d0d980adc3d05bbcfb013f2d2e676ef0ceea1974f664dc4f9d59c6dc01a254` | `527E5CB5-555D-8E6C-5355-296208968DE6` | `../inputs/27.2_24B119.kernelcache.decoded.symbols.json` (`33080df8c65d5381c434e989b5b5153e677ddfbec79614db3553143d80147fb5`) |

## Static DeviceTree topology

- Source: `inputs/d84ap/v2701/DeviceTree.d84ap.bin`
- `/device-tree/arm-io/sio`: compatible `iop,ascwrap-v6`, `iommu-parent` phandle `0x6b` resolves to `/device-tree/arm-io/dart-sio/mapper-sio`.
- `/device-tree/arm-io/dart-sio`: compatible `dart,t8110`, `instance` `TRAD`, `dart-options` `0x25`, `page-size` `0x4000`.
- `/device-tree/arm-io/sio/iop-sio-nub` has `no-firmware-service` property: `true`; `/device-tree/arm-io/sio/iop-sio-nub/sio-dma` compatible `sio-dma-controller`.
- `/device-tree/arm-io/admac-sio`: `iommu-parent` phandle `0x6d` resolves to `/device-tree/arm-io/dart-sio/mapper-admac`.

This is static firmware topology only; runtime driver binding and DMA registration are unproven.

## Static kernel call trace

### 27.0.1

| Role | Symbol | Address |
| --- | --- | --- |
| `OUTLINED_FUNCTION_0` | `_OUTLINED_FUNCTION_0` | `0xfffffff009653ecc` |
| `OUTLINED_FUNCTION_0_3_primary` | `_OUTLINED_FUNCTION_0_3` | `0xfffffff0096575a8` |
| `shared_mapping_helper` | `(no symbol)` | `0xfffffff0096576b0` |
| `setupMapRanges` | `__ZN19AppleSmartIOControl14setupMapRangesEv` | `0xfffffff00965785c` |
| `setupMapRanges_helper` | `(no symbol)` | `0xfffffff009657b2c` |
| `sendTunables` | `__ZN19AppleSmartIOControl12sendTunablesEv` | `0xfffffff009657be8` |
| `populateShimPowerGateProperties` | `__ZN19AppleSmartIOControl31populateShimPowerGatePropertiesEv` | `0xfffffff009657f1c` |
| `setupShims` | `__ZN19AppleSmartIOControl10setupShimsEv` | `0xfffffff009658118` |
| `setupDevices` | `__ZN19AppleSmartIOControl12setupDevicesEv` | `0xfffffff009658424` |
| `sendPSRegisters` | `__ZN19AppleSmartIOControl15sendPSRegistersEv` | `0xfffffff0096586a0` |
| `sendSIORegisters` | `__ZN19AppleSmartIOControl16sendSIORegistersEv` | `0xfffffff0096588f0` |
| `sendPowerConfig` | `__ZN19AppleSmartIOControl15sendPowerConfigEv` | `0xfffffff009658bdc` |
| `getDARTMapping_cold1` | `__ZN19AppleSmartIOControl15_getDARTMappingEyyRP12IODMACommand.cold.1` | `0xfffffff00965d93c` |
| `T8110DART_start` | `__ZN14AppleT8110DART5startEP9IOService` | `0xfffffff009693818` |
| `T8110DART_setup` | `__ZN14AppleT8110DART6_setupER19t8110dart_init_data` | `0xfffffff009694270` |
| `T8110DART_dartSetup` | `__ZN14AppleT8110DART10_dartSetupER19t8110dart_init_data` | `0xfffffff009695388` |
| `T8110DART_dartSetupInstance` | `__ZN14AppleT8110DART18_dartSetupInstanceEjjPKNS_10instance_tER19t8110dart_init_data` | `0xfffffff009696a4c` |
| `T8110DART_apfSetupInstance` | `__ZN14AppleT8110DART17_apfSetupInstanceEjjPKNS_10instance_tER19t8110dart_init_data` | `0xfffffff009696ed8` |
| `T8110DART_gapfSetup` | `__ZN14AppleT8110DART10_gapfSetupEv` | `0xfffffff0096978bc` |
| `T8110DART_registerMapper` | `__ZN14AppleT8110DART14registerMapperEP12IODARTMapperj` | `0xfffffff009698bc0` |
| `T8110DART_setTranslation` | `__ZN14AppleT8110DART14setTranslationEjjjj` | `0xfffffff009699b30` |
| `T8110DART_validatePersistentTTBRs` | `__ZNK14AppleT8110DART24_validatePersistentTTBRsEv` | `0xfffffff0096a236c` |

Direct BL call sites (raw bytes, verified target):

| Caller entry | Caller role | Site VA | Raw bytes | Target role | Target VA |
| --- | --- | --- | --- | --- | --- |
| `0xfffffff009653ecc` | `OUTLINED_FUNCTION_0` | `0xfffffff009654254` | `d50c0094` | `OUTLINED_FUNCTION_0_3_primary` | `0xfffffff0096575a8` |
| `0xfffffff009653ecc` | `OUTLINED_FUNCTION_0` | `0xfffffff00965425c` | `800d0094` | `setupMapRanges` | `0xfffffff00965785c` |
| `0xfffffff009653ecc` | `OUTLINED_FUNCTION_0` | `0xfffffff009654264` | `610e0094` | `sendTunables` | `0xfffffff009657be8` |
| `0xfffffff009653ecc` | `OUTLINED_FUNCTION_0` | `0xfffffff00965426c` | `0d110094` | `sendPSRegisters` | `0xfffffff0096586a0` |
| `0xfffffff009653ecc` | `OUTLINED_FUNCTION_0` | `0xfffffff009654274` | `9f110094` | `sendSIORegisters` | `0xfffffff0096588f0` |
| `0xfffffff009653ecc` | `OUTLINED_FUNCTION_0` | `0xfffffff00965427c` | `58120094` | `sendPowerConfig` | `0xfffffff009658bdc` |
| `0xfffffff009653ecc` | `OUTLINED_FUNCTION_0` | `0xfffffff009654284` | `a50f0094` | `setupShims` | `0xfffffff009658118` |
| `0xfffffff009653ecc` | `OUTLINED_FUNCTION_0` | `0xfffffff00965428c` | `66100094` | `setupDevices` | `0xfffffff009658424` |
| `0xfffffff00965785c` | `setupMapRanges` | `0xfffffff00965788c` | `a8000094` | `setupMapRanges_helper` | `0xfffffff009657b2c` |
| `0xfffffff00965785c` | `setupMapRanges` | `0xfffffff009657a84` | `0bffff97` | `shared_mapping_helper` | `0xfffffff0096576b0` |
| `0xfffffff009658118` | `setupShims` | `0xfffffff00965814c` | `74ffff97` | `populateShimPowerGateProperties` | `0xfffffff009657f1c` |
| `0xfffffff009658118` | `setupShims` | `0xfffffff009658154` | `76feff97` | `setupMapRanges_helper` | `0xfffffff009657b2c` |
| `0xfffffff009658118` | `setupShims` | `0xfffffff009658354` | `d7fcff97` | `shared_mapping_helper` | `0xfffffff0096576b0` |
| `0xfffffff009658424` | `setupDevices` | `0xfffffff00965844c` | `b8fdff97` | `setupMapRanges_helper` | `0xfffffff009657b2c` |
| `0xfffffff009657f1c` | `populateShimPowerGateProperties` | `0xfffffff009657f70` | `effeff97` | `setupMapRanges_helper` | `0xfffffff009657b2c` |
| `0xfffffff009657f1c` | `populateShimPowerGateProperties` | `0xfffffff009657fb8` | `ddfeff97` | `setupMapRanges_helper` | `0xfffffff009657b2c` |
| `0xfffffff009693818` | `T8110DART_start` | `0xfffffff009693d78` | `3e010094` | `T8110DART_setup` | `0xfffffff009694270` |
| `0xfffffff009693818` | `T8110DART_start` | `0xfffffff009693d84` | `81050094` | `T8110DART_dartSetup` | `0xfffffff009695388` |
| `0xfffffff009693818` | `T8110DART_start` | `0xfffffff009693dc0` | `230b0094` | `T8110DART_dartSetupInstance` | `0xfffffff009696a4c` |
| `0xfffffff009693818` | `T8110DART_start` | `0xfffffff009693e64` | `1d0c0094` | `T8110DART_apfSetupInstance` | `0xfffffff009696ed8` |
| `0xfffffff009693818` | `T8110DART_start` | `0xfffffff009693e7c` | `900e0094` | `T8110DART_gapfSetup` | `0xfffffff0096978bc` |

Static strings:

| String | VA |
| --- | --- |
| `device-type` | `0xfffffff0077a483f` |
| `dmashim` | `0xfffffff0077a4792` |
| `enable-shim-power-gating` | `0xfffffff0077a46e7` |
| `map-range` | `0xfffffff0077a4527` |
| `shim-power-gate` | `0xfffffff0077a4700` |

Global data table sample: `0xfffffff0080904d8` = `98d7d80000001000b846360400001000` (raw bytes; runtime semantics unresolved).

### 27.2.1

| Role | Symbol | Address |
| --- | --- | --- |
| `OUTLINED_FUNCTION_0` | `_OUTLINED_FUNCTION_0` | `0xfffffff00969a31c` |
| `OUTLINED_FUNCTION_0_3_primary` | `_OUTLINED_FUNCTION_0_3` | `0xfffffff00969d9f8` |
| `shared_mapping_helper` | `(no symbol)` | `0xfffffff00969db00` |
| `setupMapRanges` | `__ZN19AppleSmartIOControl14setupMapRangesEv` | `0xfffffff00969dcac` |
| `setupMapRanges_helper` | `(no symbol)` | `0xfffffff00969df7c` |
| `sendTunables` | `__ZN19AppleSmartIOControl12sendTunablesEv` | `0xfffffff00969e038` |
| `populateShimPowerGateProperties` | `__ZN19AppleSmartIOControl31populateShimPowerGatePropertiesEv` | `0xfffffff00969e36c` |
| `setupShims` | `__ZN19AppleSmartIOControl10setupShimsEv` | `0xfffffff00969e568` |
| `setupDevices` | `__ZN19AppleSmartIOControl12setupDevicesEv` | `0xfffffff00969e874` |
| `sendPSRegisters` | `__ZN19AppleSmartIOControl15sendPSRegistersEv` | `0xfffffff00969eaf0` |
| `sendSIORegisters` | `__ZN19AppleSmartIOControl16sendSIORegistersEv` | `0xfffffff00969ed40` |
| `sendPowerConfig` | `__ZN19AppleSmartIOControl15sendPowerConfigEv` | `0xfffffff00969f02c` |
| `getDARTMapping_cold1` | `__ZN19AppleSmartIOControl15_getDARTMappingEyyRP12IODMACommand.cold.1` | `0xfffffff0096a3d8c` |
| `T8110DART_start` | `__ZN14AppleT8110DART5startEP9IOService` | `0xfffffff0096d9c78` |
| `T8110DART_setup` | `__ZN14AppleT8110DART6_setupER19t8110dart_init_data` | `0xfffffff0096da6d8` |
| `T8110DART_dartSetup` | `__ZN14AppleT8110DART10_dartSetupER19t8110dart_init_data` | `0xfffffff0096db7f0` |
| `T8110DART_dartSetupInstance` | `__ZN14AppleT8110DART18_dartSetupInstanceEjjPKNS_10instance_tER19t8110dart_init_data` | `0xfffffff0096dceb4` |
| `T8110DART_apfSetupInstance` | `__ZN14AppleT8110DART17_apfSetupInstanceEjjPKNS_10instance_tER19t8110dart_init_data` | `0xfffffff0096dd340` |
| `T8110DART_gapfSetup` | `__ZN14AppleT8110DART10_gapfSetupEv` | `0xfffffff0096ddd24` |
| `T8110DART_registerMapper` | `__ZN14AppleT8110DART14registerMapperEP12IODARTMapperj` | `0xfffffff0096df248` |
| `T8110DART_setTranslation` | `__ZN14AppleT8110DART14setTranslationEjjjj` | `0xfffffff0096e01b8` |
| `T8110DART_validatePersistentTTBRs` | `__ZNK14AppleT8110DART24_validatePersistentTTBRsEv` | `0xfffffff0096e8aac` |

Direct BL call sites (raw bytes, verified target):

| Caller entry | Caller role | Site VA | Raw bytes | Target role | Target VA |
| --- | --- | --- | --- | --- | --- |
| `0xfffffff00969a31c` | `OUTLINED_FUNCTION_0` | `0xfffffff00969a6a4` | `d50c0094` | `OUTLINED_FUNCTION_0_3_primary` | `0xfffffff00969d9f8` |
| `0xfffffff00969a31c` | `OUTLINED_FUNCTION_0` | `0xfffffff00969a6ac` | `800d0094` | `setupMapRanges` | `0xfffffff00969dcac` |
| `0xfffffff00969a31c` | `OUTLINED_FUNCTION_0` | `0xfffffff00969a6b4` | `610e0094` | `sendTunables` | `0xfffffff00969e038` |
| `0xfffffff00969a31c` | `OUTLINED_FUNCTION_0` | `0xfffffff00969a6bc` | `0d110094` | `sendPSRegisters` | `0xfffffff00969eaf0` |
| `0xfffffff00969a31c` | `OUTLINED_FUNCTION_0` | `0xfffffff00969a6c4` | `9f110094` | `sendSIORegisters` | `0xfffffff00969ed40` |
| `0xfffffff00969a31c` | `OUTLINED_FUNCTION_0` | `0xfffffff00969a6cc` | `58120094` | `sendPowerConfig` | `0xfffffff00969f02c` |
| `0xfffffff00969a31c` | `OUTLINED_FUNCTION_0` | `0xfffffff00969a6d4` | `a50f0094` | `setupShims` | `0xfffffff00969e568` |
| `0xfffffff00969a31c` | `OUTLINED_FUNCTION_0` | `0xfffffff00969a6dc` | `66100094` | `setupDevices` | `0xfffffff00969e874` |
| `0xfffffff00969dcac` | `setupMapRanges` | `0xfffffff00969dcdc` | `a8000094` | `setupMapRanges_helper` | `0xfffffff00969df7c` |
| `0xfffffff00969dcac` | `setupMapRanges` | `0xfffffff00969ded4` | `0bffff97` | `shared_mapping_helper` | `0xfffffff00969db00` |
| `0xfffffff00969e568` | `setupShims` | `0xfffffff00969e59c` | `74ffff97` | `populateShimPowerGateProperties` | `0xfffffff00969e36c` |
| `0xfffffff00969e568` | `setupShims` | `0xfffffff00969e5a4` | `76feff97` | `setupMapRanges_helper` | `0xfffffff00969df7c` |
| `0xfffffff00969e568` | `setupShims` | `0xfffffff00969e7a4` | `d7fcff97` | `shared_mapping_helper` | `0xfffffff00969db00` |
| `0xfffffff00969e874` | `setupDevices` | `0xfffffff00969e89c` | `b8fdff97` | `setupMapRanges_helper` | `0xfffffff00969df7c` |
| `0xfffffff00969e36c` | `populateShimPowerGateProperties` | `0xfffffff00969e3c0` | `effeff97` | `setupMapRanges_helper` | `0xfffffff00969df7c` |
| `0xfffffff00969e36c` | `populateShimPowerGateProperties` | `0xfffffff00969e408` | `ddfeff97` | `setupMapRanges_helper` | `0xfffffff00969df7c` |
| `0xfffffff0096d9c78` | `T8110DART_start` | `0xfffffff0096da1d8` | `40010094` | `T8110DART_setup` | `0xfffffff0096da6d8` |
| `0xfffffff0096d9c78` | `T8110DART_start` | `0xfffffff0096da1e4` | `83050094` | `T8110DART_dartSetup` | `0xfffffff0096db7f0` |
| `0xfffffff0096d9c78` | `T8110DART_start` | `0xfffffff0096da220` | `250b0094` | `T8110DART_dartSetupInstance` | `0xfffffff0096dceb4` |
| `0xfffffff0096d9c78` | `T8110DART_start` | `0xfffffff0096da2c4` | `1f0c0094` | `T8110DART_apfSetupInstance` | `0xfffffff0096dd340` |
| `0xfffffff0096d9c78` | `T8110DART_start` | `0xfffffff0096da2dc` | `920e0094` | `T8110DART_gapfSetup` | `0xfffffff0096ddd24` |

Static strings:

| String | VA |
| --- | --- |
| `device-type` | `0xfffffff0077b124f` |
| `dmashim` | `0xfffffff0077b11a2` |
| `enable-shim-power-gating` | `0xfffffff0077b10f7` |
| `map-range` | `0xfffffff0077b0f37` |
| `shim-power-gate` | `0xfffffff0077b1110` |

Global data table sample: `0xfffffff0080a2ac8` = `e0d8d9000000100098073b0400001000` (raw bytes; runtime semantics unresolved).

## Limits and unproven points

- No live device trace was captured; runtime registration of D84AP AppleSmartIOControl/SmartIO DMA through AppleT8110DART or SPTM validation is unproven.
- Direct BL call sites and symbols are static facts; indirect calls, vtable/PAC-dispatched targets, and runtime call paths are not resolved.
- The primary function at A 0xfffffff0096575a8 / B 0xfffffff00969d9f8 has only the synthetic symbol _OUTLINED_FUNCTION_0_3; the _getDARTMapping name is inferred from the matching .cold.1 symbol and call context, not directly exported.
- The D84AP DeviceTree node dart-sio declares dart,t8110 and mapper phandles; this is static firmware topology, not proof of runtime driver binding or SPTM awareness.
- SPTM violation metadata/table and GMMU/TLBI string evidence in evidence/sptm_violation.json is static; runtime descriptor flag initialization and gating are unresolved.
- No claim about exploitability, security outcome, or reachable runtime race is made.

## Non-claims

- No kernel R/W primitive is used or demonstrated.
- No KASLR slide or runtime kernel address is derived.
- SmartIOFirmware_ASCv6.bin is not the kernel driver; this trace concerns the kernelcache driver code.
