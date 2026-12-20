# CVE-2026-132485 Audit — AppleAVE2 DPB / MCTFOutput Size Arithmetic (iOS 27.0.1)

**Target:** `~/27.0.1-jb`, iOS 27.0.1 build `24A446` (iPhone16,2 / A17 Pro), AppleAVE2 `913.43.1` (`work/appleave2_2701.macho`).
**Canonical evidence:** `work/ave2_text_exec_2701_fixed.asm` (27.0.1 text, base `0xfffffff007004000`) and `inputs/27.0.1_24A446.kernelcache.decoded.symbols.json`. Corrections/comparisons use `inputs/27.2_24B119.kernelcache.decoded` and `work/appleave2_2701.macho`.
**Tags:** `REPOSITORY` = read directly from local target artifacts; `EXTERNAL` = claim from `/tmp/opencode/duper-cves/27_2_24B115_vs_27_3_24C65/FINDINGS_03_surface_and_video_codecs.md`; `INFERENCE` = reasoned from local evidence, not proven by execution.
**Scope limit:** no source modification, no PoC/execution, no 27.3 binary present. No KRW claim is made.

## Executive verdict

- `REPOSITORY`: Both helpers use 32-bit multiply/shift arithmetic and can mathematically wrap 32 bits for large dimensions. `AVE_CalcBufSizeOfDPB` at `0xfffffff0085a8c48`; `AVE_CalcBufSizeOfMCTFOutput` at `0xfffffff0085ab6c4`.
- `REPOSITORY`: On 27.0.1 both helpers already contain an overflow gate after computing four 32-bit sub-results: each sub-result must be non-negative (`bit31 == 0`) and the sign-extended 64-bit sum must be `< 0x80000000`. On failure they log an overflow string and return `0`; callers store that `0` into the total field (`S_AVE_SurfaceInfoSet+268` / `+1708`).
- `EXTERNAL`: Claims 27.2 (`913.64.1`) arithmetic had no overflow gate and 27.3 added new overflow strings/checks. **Contradicted locally.** 27.0.1 (`913.43.1`) already has the `"DPB size overflow"` / `"MCTFOutput size overflow"` strings and both gates, and 27.2's `AVE_CalcBufSizeOfDPB` (`0xfffffff0085da5d0`) / `AVE_CalcBufSizeOfMCTFOutput` (`0xfffffff0085dd04c`) bodies and gates byte-match the 27.0.1 implementations at the probed ranges. The 27.3 side is not locally verifiable.
- `REPOSITORY` + `INFERENCE`: Overflowed totals do reach `AVE_SurfaceMgr::CreateSurface` as its size argument through `AVE_CreateInternalSurfaces`, **but only if the post-arithmetic gate accepts the wrapped value** (or if a path bypasses the wrappers). A normal gate rejection stores `0` as the total, so the allocator receives size `0`, not an oversized value. No KRW/out-of-bounds write is demonstrated by this audit.

## 1. Exact 32-bit arithmetic and overflowable inputs

### 1.1 `AVE_CalcBufSizeOfDPB` (`0xfffffff0085a8c48`)

- `REPOSITORY`: Example main path (`w20 == 1 && (w7 & 1) && w23 >= 29`), lines ~62894–63392:
  - `w9  = (w4 == 8) ? 0x400 : 0x500` (bytes/pixel-style multiplier)
  - `w10 = (w22 + 35) >> 5` (ceil(width/32))
  - `w11 = (w21 + 35) >> 5` (ceil(height/32))
  - `w10 * w11` → `w12` via 32-bit `mul` at `0xfffffff0085a8cc8`
  - `w12 * w9` → `w26` via 32-bit `mul` at `0xfffffff0085a8ccc`
  - Other branches also use 32-bit `mul`/`lsl`/`madd`/`asr`; no 64-bit widening before the sub-field stores.
- `REPOSITORY`: The four 32-bit sub-results (`w26`, `w19`, `w28`, `w27`) are stored to `out+272`, `+276`, `+280`, `+284` via `stp` at `0xfffffff0085a92a0`/`0xfffffff0085a92a4` **before** validation. Return total is stored by the caller at `out+268`.
- `REPOSITORY`: Gate at `0xfffffff0085a92a8..0xfffffff0085a92d4`:
  - `x24 = sext(w19) + sext(w26) + sext(w28) + sext(w27)`
  - `tbnz` bit 31 of each sub-result → error path
  - `cmp x24, 0x80000000; b.lt` → success; otherwise logs and returns `0`.
  - The gate does not bound pre-multiply width/height/multiplier; a 32-bit wrap that lands on non-negative sub-results whose 64-bit sum is `< 2^31` passes.
- `REPOSITORY`: Overflow requires `ceil(w/32) * ceil(h/32) * (0x400|0x500)` (or another branch's product/add) to exceed `0x7fffffff` / wrap 32 bits. `INFERENCE`: Under the normal width/height validation described in §4, both operands are bounded by device-capability resolution entries and the session product check, making this unreachable without a validation bypass or an extreme asymmetric dimension that still passes those checks.

### 1.2 `AVE_CalcBufSizeOfMCTFOutput` (`0xfffffff0085ab6c4`)

- `REPOSITORY`: Main path at `0xfffffff0085ab774`: 32-bit products include `w25 = w8 * w10` at `0xfffffff0085ab798`; other 32-bit products follow through `0xfffffff0085ab7xx`. Alternate path at `0xfffffff0085ab9e8` (`w19 < 29`) also uses 32-bit products and the same gate.
- `REPOSITORY`: Sub-results are written to `out+1712..+1727`; caller stores return total at `out+1708`.
- `REPOSITORY`: Gate at `0xfffffff0085ab8c8..0xfffffff0085ab8f4`: same four non-negative checks (`tbnz` bit31) and signed 64-bit sum `< 0x80000000`; failure logs `"MCTFOutput size overflow"` and returns `0`.

### 1.3 Overflow log/assert evidence

- `REPOSITORY`: 27.0.1 strings include `"DPB size overflow"` and `"MCTFOutput size overflow"`; format strings at `0xfffffff0072e426b` (DPB, 8 ints + total) and `0xfffffff0072e46c8` (MCTF, 7 ints + total); assertion string `0xfffffff0072e42cb` (`iLumaDataSize >= 0 && ... && iTotal <= 2147483647`). Both 27.0.1 and 27.2 kernelcaches contain the strings.

## 2. Callers and input origins

Direct calls to the two helpers occur **only** from two wrapper functions in 27.0.1 text:

| Wrapper | Dispatch / callers | DPB call site | MCTF call site |
|---|---|---|---|
| `0xfffffff0086477b4` (unnamed; nearest symbol label is an artifact) | Called by `AVE_MD_SVE::CalcSurfaceInfo` kind 3 at `0xfffffff0086ea48c` | `0xfffffff008647bf0` | `0xfffffff008648098` |
| `0xfffffff008708a30` (unnamed; nearest symbol label is an artifact) | Called by `AVE_MD_SVE::CalcSurfaceInfo` kind 1 at `0xfffffff0086ea4d4` | `0xfffffff0087090b8` | `0xfffffff008709598` |

- `REPOSITORY`: `AVE_MD_SVE::CalcSurfaceInfo` (`0xfffffff0086ea38c`) dispatches on `[this+16]` kind 1..6 and passes `x0=[this+32]` (client), `x1=[this+48]`, `x2=this+102400+1432` (`S_AVE_SurfaceInfoSet`, 2064 bytes). Output struct is `this+103832`.
- `REPOSITORY`: Both wrappers `memset(out, 0, 2064)` at entry, then load dimensions from `[client+7036]` / `[client+7040]`:
  - `0x8708a30` at `0xfffffff008708a88..0xfffffff008708a90` → `[sp+212]` / `[sp+216]`; passed as `w2`/`w3` to both helpers (`0xfffffff0087090a4`/`a8`, `0xfffffff00870958c`).
  - `0x86477b4` at `0xfffffff0086477fc..0xfffffff008647808` → `[x29-120]` / `[x29-128]`; passed as `w2`/`w3` (`0xfffffff008647bd4`/`bdc`, `0xfffffff008648088`/`8c`).
- `REPOSITORY`: `client+7036`/`+7040` are populated by `AVE_Client_Verify` (`0xfffffff0085de7ec`): after `AVE_Client_CheckInfo`, it copies 1472 bytes from the supplied `S_AVE_SessionSettings_UserKernel_Data` (`x21`) to `client+6976` (`memcpy` call at `0xfffffff0085de8a0`, size 1472). Therefore `client+7036 == SessionSettings+60` (width) and `client+7040 == SessionSettings+64` (height). No other text store to these offsets was found.
- `REPOSITORY`: `AVE_Client_Verify` is called by `AVE_Client_Prepare` (`0xfffffff0085e432c`) and `AVE_Client_Start` (`0xfffffff0085e5248`), both reached from the AppleAVE2 UserClient Prepare/Start external-method path and both taking the user-supplied SessionSettings kernel-data struct pointer. `INFERENCE`: On iOS this corresponds to user-space VideoToolbox session creation/start settings; the precise VT property-to-field mapping is outside the local binary evidence. The HEVC SPS parser/generator is not the source of the dimensions read by these wrappers (`REPOSITORY`: callers read `client+7036/+7040`, not SPS syntax fields).
- `REPOSITORY`: Remaining wrapper arguments:
  - `0x8708a30`: `w1 = [client+624]` (devtype/codec selector); `w0` comes from an `AVE_DevInfo` accessor on `[client+56]`. The integer fields `w4`/`w5` are loaded per `[client+624]`: devtype 1 reads signed bytes `[client+11841]`/`[client+11842]`; devtype 2 reads `[client+25576+44]+8` and `[client+25576+48]+8`; devtype 3 reads `[client+8456]` and signed byte `[client+7044]`; default zeros/`-1`. `w6` (ChromaFmt) is set to `max(w4,w5)` at `0xfffffff008708ea4..0xfffffff008708eb4`; `w7` is a low flag bit from `[client+7044+1429]` (`0xfffffff008709094..0xfffffff008709098`).
  - `0x86477b4`: DPB `w4 = w5 = [client+8460]`, `w6 = [client+8456]`, `w7` = flag bit from wrapper state; MCTF call fixes `w4 = 10`, uses `w5` from client field, `w6` flag bit, and `x7 = out+1712`.
  - Exact struct semantic names for `w4`/`w5`/`w6` are not recoverable from the stripped binary (`INFERENCE`: depth/chroma/aux configuration fields populated from codec/device configuration rather than dimension fields).

## 3. Do overflowed sizes reach allocation / copy / IOMMU / writes?

Output total fields: `S_AVE_SurfaceInfoSet+268` (DPB) and `+1708` (MCTF). Consumer map:

1. **Allocation path (central consumer) — `REPOSITORY`**
   - `AVE_MD_SVE::CreateInternalSurfaces` (`0xfffffff0086eaef0`) calls `AVE_CreateInternalSurfaces` (`0xfffffff0086d564c`) at `0xfffffff0086eafe8`, passing `x2 = this+103832` — the same `S_AVE_SurfaceInfoSet` populated by `CalcSurfaceInfo`.
   - `AVE_CreateInternalSurfaces` loads DPB total `out+268` into `w23` at `0xfffffff0086d57e4`; if an existing surface is too small it destroys it and calls `AVE_SurfaceMgr::CreateSurface` at `0xfffffff0086d58c4` with `x4 = w23` (size).
   - It later loads MCTF total `out+1708` into `w27` at `0xfffffff0086d8148` and calls `CreateSurface` at `0xfffffff0086d8204` with `x4 = w27`.
   - `REPOSITORY`/`INFERENCE`: This is a direct allocation-size flow. However, after a **rejected** gate the helper return is `0` and the caller stores `0` into `out+268`/`out+1708`, so `CreateSurface` receives `0`, not an oversized value. An overflow is exploitable here only if it satisfies the post-multiply gate (non-negative wrapped components and sum `< 2^31`), yielding a potentially undersized allocation, or if a caller path bypasses the wrappers/gate.
2. **Surface size checks — `REPOSITORY`**: `AVE_CheckExternalInSurfaces` (`0xfffffff0086d2068`) reads `out+268` at `0xfffffff0086d20f8`/`0xfffffff0086d21fc` and compares it with external surface data sizes/count fields (`out+256/+260/+264`); failure branches to error/log. Not an allocation/copy length by itself.
3. **Hardware/firmware register programming — `REPOSITORY`/`INFERENCE`**: `AVE_SVECtrl::SetIdle` (`0xfffffff0086ef828`) loads `out+268` at `0xfffffff0086ef85c` and passes it as the register index `w2` to `AVE_Reg::Init+0x41c` (`0xfffffff0086adb54`), which stores a `w3` value into `[dev+48][2]` at offset `w2` in the register shadow/MMIO structure. This is register/command programming, not a host heap allocation or copy length.
4. **Logging/printing — `REPOSITORY`**: `AVE_MD_SVE::PrintRCStats` (`0xfffffff0086e8bb0`) and `AVE_PrintSurfaceInfoSet` (`0xfffffff0086cf490`) read `out+268..+283` and `out+1708..+1727` for format/log output.
5. **External out surfaces — `REPOSITORY`**: `AVE_CreateExternalOutSurfaces` (`0xfffffff0086d2714`) uses other `S_AVE_SurfaceInfoSet` fields (e.g., `+288`, counts `+312/+316`), not directly `+268`/`+1708`.

`REPOSITORY`: On helper failure the pre-gate sub-fields (`+272..+284`, `+1712..+1727`) remain written/negative while the total becomes `0`; logging consumers can see the raw values, while total consumers see `0`.

## 4. Blockers, validation clamps, and reachability verdict

- `REPOSITORY` — `AVE_Client_CheckInfo` (`0xfffffff0085de040..0xfffffff0085de058`): width and height (`SessionSettings+60/+64`) are loaded signed, negative values are rejected, and their 64-bit product must be `< 0x80000000` (and non-negative). This bounds `w*h`, but does not directly bound `ceil(w/32)*ceil(h/32)` under extreme asymmetry.
- `REPOSITORY` — `AVE_HEVC_CheckInfo` (`0xfffffff0085dc4c0`) calls the resolution/capability checker at `0xfffffff0085f050c` with `(type=1, mode=2, width, height, chromaFlag)` at `0xfffffff0085dc77c..0xfffffff0085dc790`; non-zero result rejects the session. `0x85f050c` searches a device-capability table and returns `0` only when an entry matches the width/height (and format/flag). Exact min/max table values are runtime/firmware data, not in the stripped text (`INFERENCE`: on A17 Pro/iPhone16,2 these device caps keep normal session dimensions far below DPB/MCTF 32-bit overflow).
- `REPOSITORY` — `AVE_Client_CheckCommonInfo` (`0xfffffff0085dcf00`) compares non-zero `client+7036/+7040` against `SessionSettings+60/+64` and rejects mismatches; AVC/HEVC/DMV codec checks and VideoToolbox path checks precede `CalcSurfaceInfo`/`CreateInternalSurfaces`.
- `REPOSITORY` — The helpers themselves have **no pre-multiply operand clamp**; the only arithmetic safeguard is the four-component sign + 64-bit sum gate after 32-bit wrap.
- `REPOSITORY`/`INFERENCE` — Reachability from user VideoToolbox properties: the dimension operands originate from the user-supplied `S_AVE_SessionSettings_UserKernel_Data` accepted by UserClient Prepare/Start, so user-space controls them subject to `AVE_Client_CheckInfo`, codec capability checks and device-capability resolution checks. No path was found in the audited 27.0.1 text that passes an oversized wrapped total into `CreateSurface`: a rejected gate yields size `0`; a gate-passing wrap is possible only after bypassing or satisfying validation constraints, and its impact is an undersized allocation candidate (`INFERENCE`, not proven, no KRW claim).

## 5. Delta versus external claim and open items

- `EXTERNAL`: "27.2 arithmetic had no overflow gate; 27.3 added new overflow checks/strings."
- `REPOSITORY`: 27.0.1 already has both overflow strings, both post-arithmetic gates, and the assert string; 27.2's DPB/MCTF bodies byte-match 27.0.1 at the probed ranges. Therefore the external timeline/premise is not supported by local 27.0.1/27.2 artifacts. Whether 27.3 changed anything cannot be checked locally (no 27.3 binary).
- Unproven / out of scope: device-capability table values on iPhone16,2, exact VideoToolbox property→`SessionSettings` field mapping, 27.3 binary delta, runtime exploitation/PoC, kernel memory read/write.
