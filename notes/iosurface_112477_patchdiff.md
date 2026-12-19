> [!WARNING]
> **THIS PROJECT DOES NOT WORK.** There is no working exploit, kernel read/write (KRW), KASLR leak, SPTM bypass, jailbreak, or usable payload in this repository. Everything here is unfinished security research, diagnostic code, and static/live evidence. Crashes and panics are not exploitation. Check `STATUS.md` for details.

# CVE-2026-112477 — iOS 27.0.1 (24A446) IOSurfaceRootUserClient registry UAF

> **Discovery / credit:** The patch diff and root-cause mapping below are our own
> independent binary analysis of locally decoded 27.0.1 and 27.2 kernelcaches.
> We do not claim original discovery/reporting of CVE-2026-112477; if a public
> researcher or team is credited for that CVE, credit belongs to them. No public
> CVE-to-function attribution was available when this analysis was performed.

Target device: iPhone 15 Pro Max (iPhone16,2, A17 Pro, `H15.h`, **no `HAS_MTE`**).
Fixed in 27.2 (24B119), xnu-13432.42.3~28 vs 27.0.1 xnu-13432.2.10~2.

## 1. Patch diff (27.0.1 -> 27.2)

- `IOSurfaceRoot::register` (27.0.1 `0xfffffff00a0253c0`, 27.2 `0xfffffff00a06d894`):
  - 27.0.1 takes root list lock `root+0x150`, scans list head `root+0x188`, checks
    duplicates (`node+0x20 == in1 && node+0x58 == owner`), inserts a new node at head.
    It has **no `+0xf1` access/check at all**.
  - 27.2 adds a check of a sticky byte on the **owner** `IOSurfaceRootUserClient`
    (`mov x21, x3` where `x3` is the owner passed to `register`);
    `ldrb w8, [x21, #0xf1]`; if bit 0 is set it returns
    `kIOReturnNotAttached (0xe00002d8)` under the same lock.
- `IOSurfaceRoot::remove_by_owner` (27.0.1 `0xfffffff00a025634`, 27.2 `0xfffffff00a06db14`):
  - 27.0.1 scans the list at `root+0x188`, matches `[node+0x58] == owner` (`x1`),
    unlinks and frees each node. No sticky flag write.
  - 27.2 takes the root lock, sets `[owner+0xf1] = 1` at entry
    (`strb w1, [x20, #0xf1]` where `x20 = x1` is the victim owner), then
    unlinks/frees nodes. The flag is **per-owner-UC**, not on `IOSurfaceRoot`.
- `IOSurfaceRootUserClient::stop` (27.0.1 `0xfffffff00a02a5ac`, 27.2 `0xfffffff00a072a94`):
  - Both check `ldrb w8, [x0, #0xf0]` (started flag). If bit 0 is clear, **all**
    cleanup including `remove_by_owner` is skipped. Otherwise clear `+0xf0`.
  - 27.0.1 order: `client_stopped` (`0xfffffff00a027be0`) -> root task-cleanup
    (`0xfffffff00a024380`) -> `remove_by_owner(root, self)` (`0xfffffff00a02a65c`)
    -> `super::stop`.
  - 27.2 order: `remove_by_owner` (`0xfffffff00a06db14`) **first** (sets sticky
    owner+0xf1), then `client_stopped` (`0xfffffff00a0700c8`) and task-cleanup
    (`0xfffffff00a06c850`), then `super::stop`.
- Race: selector 17 (register, async-only) can be in flight when close reaches
  `remove_by_owner`. It registers a node owned by the dying UC after the sweep;
  when the UC finalizes, the node survives with a dangling `owner`.
- Why 27.2 fixes it: once `remove_by_owner` has run, sticky `owner+0xf1` rejects
  any later `register` for that owner under the same root lock. The reorder of
  `stop` is needed so the sticky marker is set before the remaining teardown.

## 2. Selector dispatch (T1 at `0xfffffff0081ee890`, stride `0x28`)

Each entry is `{ fn, scalarInCount, structInSize, scalarOutCount, structOutSize, allowAsync, pad, checkEntitlement }`.
Raw fn pointer low32 + fileset base `0xfffffff007004000`.

| sel | thunk / fn | scalarIn | structIn | scalarOut | structOut | async |
|----|----|----|----|----|----|----|
| 0  | `0xa0283e4` s_create_surface | 1 | variable (`0xffffffff`) | 0 | `0xc68` | 0 |
| 4  | `0xa0285fc` -> `0xa02b180` | 1 | 0 | 0 | `0xc68` | 0 |
| 14 | `0xa028b24` -> `0xa02c6cc` | 2 | 0 | 0 | 0 | 0 |
| 15 | `0xa028b38` -> `0xa02c7e0` | 2 | 0 | 0 | 0 | 0 |
| 17 | `0xa028bc4` -> `0xa0253c0` | 0 | 24 | 0 | 0 | 1 |
| 18 | `0xa028bec` -> `0xa0254c4` | 0 | 24 | 0 | 0 | 0 |

### Selector 17 (register)
- Requires `args->asyncReference != NULL` (async only), else `kIOReturnBadArgument`.
- `structureInput[3] = {in0,in1,in2}` (24 bytes).
- Takes root node-list lock `root+0x150` (`0xa03910c` -> `0xa7e5fe0` lck_mtx_lock;
  unlock `0xa03912c` -> `0xa7e6b18`).
- Walks list head `root+0x188` (tail `root+0x190`), duplicate check is
  `node+0x20 == in1 && node+0x58 == self` -> `kIOReturnNotAttached`-style error `0xe00002bd`.
- Allocates node from kalloc_type view `0xfffffff0081f0ff0` (size `0x60`, bucket 96):
  `adrp x0,#...` at `0xa02542c`, `add x0,x0,#0xff0`, call `0xa03916c`.

### Node layout (0x60 bytes)
- `+0x00` next, `+0x08` prev
- `+0x10` reference[0] overwritten by kernel to `wake_port | kIOUCAsync64Flag(1)`
- `+0x18` = in0
- `+0x20` = in1
- `+0x28..+0x48` **uninitialized kernel heap** (leaked via notification refs 3..7)
- `+0x50` = in2
- `+0x58` = owner `IOSurfaceRootUserClient*`

### Selector 18 (unlink)
- Takes root lock, matches `node+0x20 == structureInput[1] && node+0x58 == self`, unlinks and
  frees node. Cannot unlink another owner's stale node.

### Selector 14/15 (lock/unlock a bound surface)
- `scalarInput` is `uint64_t[2]`; thunk reads `w1 = *(u32*)(in+0)`, `w2 = *(u32*)(in+8)`.
  So `in[0] = surfaceID`, `in[1] = category` (0 or 1 only).
- Calls `getSurfaceClient(self, handle, &client)`. Then `client+0x40` PAC-signed
  `IOSurface*`, calls `IOSurface::increment_use_count_for_category` (`0xa012a50`) /
  `decrement_use_count_for_category` (`0xa012b9c`).

### Selector 4 (bind existing global surface ID into calling UC)
- `scalarInput[0] = surfaceID`; `structureOutput` size must be `0xc68`.
- Calls `getSurfaceClient(self,id)` first; if already bound (`returns 1`), exits with error
  (+5, `0xe00002c5`). Fresh UC: `count=0` so not bound.
- Then `IOSurfaceRoot::find_surface(root,id,task,uc)` (locked wrapper `0xa0235bc`, checks
  surface's owning task at `surface+0x170` == current task), creates `IOSurfaceClient`
  (`0xa01b380`), `set_surface_handle` (`0xa02ee08`), `add_client_buffer`, fills output
  via `0xa01bcfc`:
  - output+0x18 (u32) = surface ID (`client+0x38`, copied from `IOSurface+0x10`)
  - output+0x00.. = qwords from `client+0x50`, etc.
- This is the bridge to get app-created/framework-created surfaces bound into app-owned UCs.

## 3. Walker / dispatcher / notification

- `IOSurface::decrement_use_count_for_category` (`0xa012b9c`): when per-category use count
  transitions to 0, loads global root `[global+3840]`, calls
  `IOSurfaceRoot::walker(root, 0, surface)` at `0xa012cb0` -> `0xa0255c0`.
- Walker (`0xa0255c0`): locks `root+0x150`; iterates nodes from `root+0x188`; for each node:
  `dispatcher(owner=[node+0x58], node, 0, handle=[surface+0x10])` (`0xa02f218`).
  Walker does not validate that the owner UC is still alive.
- Dispatcher (`0xa02f218`):
  - locks `[owner+0xd8]` (`0xa03910c` on `owner+0xd8`); calls
    `getSurfaceClient(owner, handle, &client)` (`0xa02eb9c`); unlocks `owner+0xd8`.
  - On success (handle exists in owner's table and token matches), stores args
    `{w21=x2=0, w20=handle}` at sp+8 and calls
    `0xa03933c(node+0x10, 0, &args, 2)` -> `_sendAsyncResult64` (`0xaf6592c`).
  - On failure it skips silently (no MTE trap on A17 if memory readable).
- `getSurfaceClient` (`0xa02eb9c`):
  - rejects `handle==0` or `handle >= [owner+0x110]`;
  - base `[owner+0x108]`, slot `base+handle*8`;
  - authenticates slot (`autda` key `0xf69b`, slot addr), requires `[slot+0x10] == [owner+0x118]`
    token else traps (`0xc472` / cold trap `0xa02e818`);
  - returns IOSurfaceClient*.

### Async notification layout (user receive buffer)
64-bit task: `reference[0]` has bit0 `kIOUCAsync64Flag` set by kernel (`wake_port|1`).
`_sendAsyncResult64` sends `msgh_id = 53`. User-visible layout (confirmed from
`OSMessageNotification.h`, `IOUserClient.cpp`, disassembly):
- `[0x00]` msgh_bits (u32), `[0x04]` msgh_size (u32; for numArgs=2 = `120`),
  `[0x08]` remote, `[0x0c]` local, `[0x10]` voucher, `[0x14]` msgh_id=53.
- body at `0x18`:
  - `+0x00` size = `4 + numArgs*8` (20 for 2 args)
  - `+0x04` type = 150 (`kIOAsyncCompletionNotificationType`)
  - `+0x08` reference[0] = 0
  - `+0x10` reference[1] = node+0x18 = in0
  - `+0x18` reference[2] = node+0x20 = in1
  - `+0x20..+0x40` reference[3..7] = node+0x28..0x48 (5 uninitialized kernel qwords)
  - `+0x48` result (u32) = 0
  - `+0x4c` args[0] (u64 packed, unaligned) = 0
  - `+0x54` args[1] (u64) = handle (surface ID)
  - body rounded up to 8-byte alignment (trailing 4 pad bytes for numArgs=2)
- i.e. absolute user offsets for numArgs=2: ref1 @0x28, ref2 @0x30, ref3..7 @0x38..0x58,
  result @0x60, arg0 @0x64, arg1 @0x6c; total size 120.

## 4. Root / UC object layouts

- `IOSurfaceRoot`: node-list lock `+0x150`; node head `+0x188`, tail `+0x190`;
  surface-ID lock `+0x140`; surface array `+0xd0`, count `+0xd8`, cached free index `+0xe0`,
  free bitmap `+0xe8`, bitmap qwords `+0xf0`.
- `IOSurfaceRootUserClient`: typed view `0xfffffff0081f1370`, size `0x148` (bucket 368):
  - `+0xd8` lock (dispatcher takes this on `owner`)
  - `+0xe0` second lock, `+0xe8` root, `+0xf0` started bool, `+0xf8` PAC-signed task
  - `+0x108` handle array base, `+0x110` count, `+0x118` token OSObject
  - `+0x138` object
- Handle table allocation `alloc_handles` (`0xa02fc40`): allocates array sized
  `[root+0xd8]*8`, copies/re-signs old entries; destructor `0xa02a1d0` authenticates,
  releases surface clients, zeroes/frees array, clears `+0x108/+0x110`.
- `IOSurface`: surface ID at `+0x10`. `IOSurfaceClient`: surface ID `+0x38`,
  PAC-signed IOSurface* `+0x40`, use/lock state `+0x90`, buffer pointer `+0x3f0` region etc.
- Surface IDs allocated from bitmap at root+0xe8, freed/reused (so IDs are small/reused).

## 5. Exploit constraints / state

- iPhone 15 Pro Max has no MTE: freed owner is not trapped by tag mismatch. Freeing victim
  without reclaim is silent as long as destructor zeroed handle fields (`+0x108/+0x110`).
- Same-type reclaim uses new `IOSurfaceRootUserClient` objects (same kalloc_type view, bucket
  368). Opening replacements from hammer threads (likely freeing CPU) plus main thread should
  reclaim the victim slot; cross-type reclaim is possible in principle but kmem_shuffle
  randomizes view->zone mapping and fields must satisfy dispatcher (`+0xd8` lock,
  `+0x108` base, `+0x110` count, `+0x118` token) — avoid for now.
- To get a notification from a stale node, the owner address must be reclaimed by a live UC
  whose handle table contains the handle passed by the walker (`[surface+0x10]` = SID of the
  surface being unlocked). Bind that SID to every replacement UC with selector 4.
- Trigger walker deterministically: selector 14 (lock, cat 0) then selector 15 (unlock, cat 0)
  on any UC with the SID bound; unlock decrement to 0 invokes walker inline before the
  unlock trap returns.
- Leak potential: ref3..ref7 expose 5 qwords of uninitialized node heap (bucket 96) ->
  first kernel pointer leak candidate for KASLR/heap layout. ref2 is attacker key.
- No kernel r/w yet.

## 6. v0.2 oracle app (`exploit/0x1break/main.m`)

- `2. Live Oracle`: creates surface, opens UC, selector 4 bind, selector 17 async register
  with `in={ORACLE_MAGIC, key, 0xEF01}`, selector 14 lock + selector 15 unlock, drains wake
  port and prints parsed notification + raw hex. Expect one id=53 size=120 type=150 message
  with ref1=`4f5241434c450001`, ref2=key, res=0, arg1=surface id.
- `3. Stale Oracle x10`: each attempt opens victim UC, 12 hammer threads loop selector 17
  with distinct keys (tag in bits 32..47), closes victim during hammer, threads then open
  8 replacement UCs each on the CPU where in-flight calls returned (plus 16 main-thread
  replacements), binds current surface SID via selector 4 to all replacements, triggers
  walker via selector 14/15, drains wake port. A marked wake with an old key proves stale
  registry node + owner reclaim and leaks ref3..ref7.
- Old sanity/Kimi/Race++ buttons retained.

## 7. v0.4 fix: surface ownership is cleared by stop

`IOSurfaceRootUserClient::stop` calls `0xa024380(root, task)` (after `client_stopped`,
before `remove_by_owner`). That routine walks the root's surface list (`root+0x90` via
`+0x18` next links), authenticates each surface's task pointer at `surface+0x170`, and if
it equals the closing UC's task it stores 0. `find_surface` rejects a task mismatch unless
the calling UC already has that handle bound. Consequence: any surface created *before*
`IOServiceClose(victim)` can no longer be newly bound to replacement UCs with selector 4
after the close. That is why v0.2 showed `bind=0` on all 112 replacements.

v0.4 creates the trigger surface **after** closing the victim and opening the replacement
UCs, then binds that fresh SID to every replacement and triggers selector 14/15 on one of
them. Boot-clearing stale nodes from earlier v0.2 runs before testing v0.4 is advisable:
the walker traverses all registry nodes, including leftovers with dangling owners.

## 8. v0.4 result and v0.5 timing changes

v0.4 on device: 10/10 stale attempts showed `bind=112`, `lk=0x0`, `uk=0x0`, `wake=0`.
So the post-close fresh-surface fix works and selector 14/15 driven walker runs, but no
stale-node notification was observed.

v0.5 changes:
- `MAX_HAMMER` 12 -> 32 and `dur=` counter (successful selector-17 calls completing while
  `IOServiceClose` is in progress) to measure overlap with close.
- Removed replacement opens from hammer threads. Userclient finalization is deferred via
  `scheduleFinalize(true)` to the IOKit terminate worker (`ipcExit`/`gIOFinalizeList`), so
  spraying immediately after close could happen before the victim is actually freed.
- After close/join, sleeps 10 ms, then sprays up to 256 same-type
  `IOSurfaceRootUserClient`s from 16 threads before creating/binding the fresh trigger
  surface and firing the walker.

## 9. v0.7 race design: keep queued selector-17 calls behind `remove_by_owner`

Key lifecycle detail confirmed from `is_io_service_close` + `IOSurfaceRootUserClient::clientClose`
(vtable `+0x560` -> `0xa02a6a0` -> `IOService::terminate(0)`):

- `IOSurfaceRootUserClient::start` (`0xa02a458`) sets `IOUserClientDefaultLocking`,
  `IOUserClientDefaultLockingSetProperties`, and
  `IOUserClientDefaultLockingSingleThreadExternalMethod` on the UC.
  **CORRECTION (27.0.1 binary, v3.0 analysis):** the open path
  (`is_io_service_open_extended`, `0xfffffff00af6a308`) reads those UC properties and
  compares them with `kOSBooleanFalse`; `start` sets `IOUserClientDefaultLocking` and
  `...SingleThreadExternalMethod` to `false` and only `...SetProperties` to `true`.
  Resulting UC flags byte `+0x9b` is `0x32`: `uc2022=1`, `defaultLocking=0`,
  `singleThread=0`, `setProperties=1`, `opened=1`. So external methods and close take
  **no** UC IPC lock (`callExternalMethod` computes `kIPCLockNone`) and every in-flight
  caller increments `__ipc` immediately. See section 15 for the disassembly proof.
- `is_io_service_close` -> `ipcEnter(kIPCLockWrite)` -> `clientClose()` -> `terminate(0)` ->
  `ipcExit(kIPCLockWrite)`. `terminate(0)` only marks the service inactive and queues the
  asynchronous terminate worker; the worker later calls `IOSurfaceRootUserClient::stop`
  (`0xa02a5ac`) without taking the UC IPC lock.
- The earlier hypothesis here — selector-17 threads queued in `ipcEnter` as uncounted
  writers — is **incorrect** for this UC: `defaultLocking=0` means there is no UC lock to
  queue on, and `__ipc` is incremented before entering the root lock. What remains is the
  late-arrival window: a caller that reaches `callExternalMethod` (and its `__ipc`
  increment) *after* `finalizeUserReferences` already observed `__ipc==0` and queued
  finalize, but before/during the terminate worker's `remove_by_owner`. Such a caller can
  insert a node after the sweep; the 27.2 sticky owner flag closes exactly this window.
- v0.4/v0.5 stopped hammering immediately after `IOServiceClose` returned and had only 32
  threads. v2.9 showed all 64 hammer threads were already counted before the
  `finalizeUserReferences` check, so cleanup waited for them and then swept; the race must
  land a caller in the post-check window instead.

v0.7 changes:
- Prefill the victim UC with `PREFILL_NODES=2048` selector-17 nodes before starting the
  race. This makes selector-17's duplicate scan O(N) under the root lock and makes
  `remove_by_owner` walk/free 2048+ nodes while holding that lock.
- Raise hammer threads from 32 to 128 (128 KiB stacks) so the IPC-lock queue is deep.
- Add `aft=` counter (successful selector-17 calls completing after `IOServiceClose`
  returned), alongside `dur=` and `pre=`.
- Raise reclaim spray to 32 threads x 32 = 1024 same-type UCs and wait 50 ms after join for
  the terminate worker to finish `remove_by_owner` and finalization before spraying.
- Trigger surface is still created after spray and bound into every replacement UC.

Expected new diagnostics:
- `pre=2048/2048` means the victim registry was prefilled.
- `aft>0` means selector-17 calls were still draining after close returned.
- Heartbeat is still `wake>0` with `MARKER`/`key`/`ref3..7` in the wake notification.

## 10. v0.7 freeze analysis -> v0.8

v0.7 froze the app on device. Root cause not proven from a log yet, but two v0.7-only hazards are clear:

- `IOUserClient::ipcEnter()` takes the client rwlock first and increments `__ipc` only after
  acquiring it. `is_io_service_close` holds the write lock, calls `terminate(0)`, then in
  `ipcExit()` sees `__ipc==0`, `isInactive()`, and `__ipcFinal` set, and calls
  `scheduleFinalize(true)` *before* unlocking. Queued selector-17 writers are not counted in
  `__ipc`, so the terminate worker can finalize/free the UC while 128 hammer threads are still
  blocked on the UC's embedded rwlock. v0.7 then calls `pthread_join` on all of them, which can
  block forever if a waiter is stuck on freed/reused lock memory.
- v0.7 logged nothing between the start of the attempt and the final line, so a stall at
  prefill, close, thread drain, spray, bind, or walker looked like a freeze.

v0.8 changes:
- `MAX_HAMMER=64`; hammer threads are created detached and share a heap-leaked `RaceShared`
  (never touches stack after the attempt can return).
- No `pthread_join`: wait up to `HAMMER_DRAIN_TIMEOUT_MS=200` for the `active` counter to reach
  zero, log `stuck=N`, and continue regardless.
- Stage logs: prefill time `pre=OK/N(Nus)`, `th=N close=...us reg=.. dur=.. aft=.. drain=..us stuck=N`,
  `spray repl=N`, `bind=B/O sid=.. walking...`, then the final result line.
- Spray reduced to 32 threads x 16 = 512 same-type UCs.

If v0.8 still stalls, the last logged stage pinpoints it:
- stops before first line after the title -> prefill/thread creation
- stops at `... th=N close=...` or "walking..." -> kernel-side deadlock (possibly race hit)
- finishes all 10 lines without `wake>0` -> no stale node / no reclaim / no notification

## 11. v0.8 device result and v0.9 timing fix

v0.8 ran cleanly (no freeze) but 0 hits. Representative log per attempt:
`pre=2048/2048(14000us) th=64 close=26..73us reg=84..269 dur=3..26 aft=4..30 drain=630..1343us stuck=0 wake=0`

Analysis:
- `aft` is the number of selector-17 calls that were already inside the kernel (blocked on the
  UC client IPC rwlock) when close ran and completed after `IOServiceClose` returned. The port
  kobject is disabled synchronously in `terminatePhase1` via `destroyUserReferences`, so no new
  calls can enter after close returns; only these in-flight waiters can execute after close.
- With only `aft=4..30` waiters and each register taking ~a few microseconds, the whole queue
  drains in tens of microseconds, well before the async IOKit terminate worker reaches
  `stop`/`remove_by_owner`. Every late-registered node is still removed, so nothing is stale.
- (Holding an extra send right on the connect port does not help: `destroyUserReferences`
  disables the ICONNECT kobject during `terminatePhase1`.)

v0.9 changes:
- Increase `PREFILL_NODES` from 2048 to **16384** (~1.5 MB of 0x60 registry nodes). Selector-17
  duplicate scan is O(N) under the root lock, so each call takes ~80 us; 64 hammer threads form
  a deep queue and drain for several ms after close, long enough for the terminate worker to run
  `remove_by_owner`. `remove_by_owner` itself must also walk/free 16384 nodes while holding the
  root lock, forcing the next queued waiter to block on the root lock and then register after
  removal (the stale node).
- `HAMMER_DRAIN_TIMEOUT_MS=1000`, drain poll 100 us.
- Expected: `pre=16384/16384(~800-1000ms)`, `aft` much larger than before, and `wake>0` with
  marker/key/ref3..7 if the stale node is reclaimed by one of the 512 replacement UCs.

## 11.1 v1.6–v2.0 diagnostics (VM + physical device)

- v1.6–v1.8 "early walker": binding both victim and a separate trigger UC to a
  surface *before* close lets selector 14/15 walker deliver notifications for
  late victim registry nodes. Proves walker + owner/handle lookup + async
  notification works for nodes registered after close.
- v1.9 timeline (helper-UC prefill 16384, victim zero prefill, 64 hammer threads,
  all keys from victim):
  - close=716us; walker rounds at t=2.1/8.3/15.6/21.1ms saw 125/140/156/166
    marked nodes (active threads 56/41/24/15).
  - at t=30.3ms active=0, walker saw 0 marked nodes: finalize/stop's
    `remove_by_owner` ran only after the last selector-17 call finished and
    cleared *all* late nodes.
  - Explains v0.9/v1.5 stale-oracle `wake=0`: there were no stale nodes left
    by the time the post-drain spray/walk ran.
- v2.0 post-close register test: `mach_port_mod_refs(victim, SEND, +1)` then
  `IOServiceClose(victim)`; extra uref does NOT keep connection usable:
  - VM: sentinels gone t=3256us; post-close selector17 -> 0x10000003
    (MACH_SEND_INVALID_DEST), dur=119us; drop extra uref -> 0x11; spray 512,
    fresh surface bind 512/512, post-reclaim walker wake=0 at t=294207us.
  - Physical iPhone 15 Pro Max (iPhone16,2, 27.0.1 24A446, ISRace-2.0):
    sanity + live oracle passed (`id=0xb`, wake size=120 type=150 marker OK);
    sentinels gone t=1637us; post-close selector17 -> 0x10000003, dur=9us;
    drop extra uref -> 0x11; spray 512 + fresh bind 512/512; post-reclaim
    walker wake=0 at t=43112us.
  - Device matches VM semantics; device is ~2x faster to sentinel removal and
    ~7x faster through spray+bind than VM.
- Remaining core gap: make a selector-17 registration execute after
  finalize/remove_by_owner (or find another route to leave a node behind for a
  freed/reclaimed UC). Kernel r/w not yet achieved.

## 12. v2.1–v2.4, host-RAM inspection, and physical-device v2.4

### v2.1–v2.4 summary
- v2.1 fine timeline was flawed; v2.2/v2.3 storm attempts stalled on the VM
  `IOSurfaceRoot` child limit (`kIOServiceBusyMax`=1023): opening >~1000 UCs
  concurrently makes `IOService::attach` spin on "stalling for detach from
  IOCoreSurfaceRoot". v2.4 fixes this by creating the fresh trigger surface
  before the 896-UC storm.
- VM v2.4 result: `helperpre=16384/16384`, `close=456us`, `drain go=15738us
  zero=26314us reg=202/203 aft=63`, `storm 896/896 ~292ms`,
  `bind=896/896 63498us`, `walker marked=0 hits=0`.

### Host-side VM RAM introspection
- QEMU guest RAM memfd is readable from the host (`/proc/<pid>/fd/N`, 8 GiB,
  `memfd:vphone-ram`). Added `tools/guestmem.py` for scanning/VA translation
  and `tools/monitor.c` (compiled with `/usr/bin/clang`, not the broken `gcc`
  shim) for ~1.2ms full registry-list polling.
- VM 16KiB page tables located in the current boot: L1 memfd `0x5414000`,
  L2 `0x6d44000`, L3 `0x9164000`; guest RAM base in PTEs is `0x70000000`.
  Translation verified against all 16,384 helper nodes.
- `IOSurfaceRoot` object on current VM boot: VA `0xfffffe2adc424810`,
  registry list head at `root+0x188` (`0xfffffe2adc424998`), head->next =
  newest node. Node layout confirmed: +0 next, +8 prev, +0x10 async,
  +0x18 in0 magic, +0x20 key, +0x50 in2, +0x58 owner UC.
- Baseline v2.4 storm timeline with host monitor: helper nodes reach 16,384 at
  t≈1984.7ms, hammer (`0xE422`) nodes start t≈1987.2ms, rise to 236 by
  t≈2046.7ms, then **all 236 disappear in a single <1.2ms poll at t≈2049.4ms**.
  Final list is helper 16,384 + 3 pre-existing system nodes, ham 0. No stale
  hammer node survived. (close time still inferred; v2.5 will add helper-node
  stage markers so host monitor can align close return and active=0 exactly.)

### Physical iPhone 15 Pro Max v2.4 (ISRace-2.4.ipa)
- Stale Oracle x10: no hit in 1 attempt; spray `repl=512`, `bind=512/512
  sid=0x92`, `lk=0x0 uk=0x0 wake=0`.
- Storm timeline:
  - `helperpre=16384/16384 (680971us)`
  - `th=64 close=73us(0x0)`
  - `drain activeEnd=0 minActive=0 go=5313us zero=5916us reg=109/109 aft=64`
  - `fresh surface sid=0x92 created`
  - `storm progress: 896/896 at t=31534us`, `storm: repl=896 at t=31643us`
  - `bind=896/896 sid=0x92 binddur=2841us`
  - `pre-walker drain=0`
  - `walker lk=0x0 uk=0x0 dur=189us marked=0 hits=0 other=0`
- Device vs VM v2.4: helper prefill 0.681ms? no 681ms vs 1248ms (1.8x faster);
  close 73us vs 680us (~9x faster); drain zero 5.9ms vs 31.6ms (~5.3x faster);
  storm ~31.6ms vs 327ms (~10x faster); bind 2.8ms vs 64.8ms (~23x faster);
  walker 189us vs 1307us (~7x faster). Semantics match; device remains much
  faster, so the race window is tighter on real hardware.
- Next: v2.5 stage markers + host-monitored VM run to determine whether
  `remove_by_owner` sweep occurs before, during, or after waiter drain, and
  whether anything serializes stop behind the blocked selector-17 callers.

## 13. v2.5–v2.9: retain-port and preemption experiments (VM)

### v2.5–v2.6 — can the connection be kept alive/duplicated?
- v2.5: `mach_port_mod_refs(victim, SEND, +1)` -> urefs=2 before
  `IOServiceClose` (606us), urefs=0 after; post-close calls on the same name
  at 0/+20/+120ms all returned `0x10000003` (`MACH_SEND_INVALID_DEST`).
- v2.6: `mach_port_extract_right(victim, COPY_SEND)` returned the **same** port
  name `0x6023` (type 17), not an independent connection. Both `bee0`/`bed0` test
  nodes registered pre-close were removed in one sweep by t≈636.2ms; post-close
  calls through the duplicate also returned `0x10000003`.
- Conclusion: `terminatePhase1` destroys the UC's user references/port rights
  synchronously. Extra or coalesced send rights do not keep the kobject usable
  or let a new selector call enter after close returns.

### v2.7–v2.9 — preemption attempts
Goal: preempt `IOServiceClose` between `scheduleTerminatePhase2()` and `ipcExit()`
(or otherwise get finalize queued) so the terminate worker could run
`remove_by_owner` while selector-17 waiters remain queued.

- v2.7: 16,384 helper nodes, 64 hammer threads, closer at default QoS, 100 VM
  attempts. `close=343..1562us`, `aft=62..64`, `drain=15.6..33.9ms`,
  `stuck=0`, `staleLocal=0`. Waiters always drained before cleanup.
- v2.8: 8 CPU hog threads at `QOS_CLASS_USER_INTERACTIVE`, closer at
  `QOS_CLASS_BACKGROUND`. Close was preempted heavily (~260ms), but hogs starved
  the rest of the process too; the 200ms drain wait timed out (`stuck=1`,
  `aft=1..13`), so hogs were stopped only after timeout. No useful stale result.
- v2.9: hogs stopped immediately after close returns, `NTRY=1`, drain wait 5s.
  VM result: `helperpre=16384/16384 (1316194us)`,
  `preempt 1/1 tag=e500 th=64 close=264440us(0x0) reg=240/763 aft=61 drain=23041us stuck=0`,
  `after 500ms settle: active=0`, `preempt done staleLocal=0`.
  Host monitor: `e500` nodes appear from t≈1944.254ms, rise to 240 by
  t≈2647.433ms, then **all 240 are removed in one poll at t≈2648.776ms**,
  leaving 16,384 helper + 3 system nodes. No stale node survived.
  - This shows releasing the hogs after close still does not let the terminate
    worker finish `remove_by_owner` while selector waiters are queued: cleanup
    is gated by deferred finalize on `__ipc`/queued waiters, not by hog CPU.

## 14. Teardown lifecycle refinement (XNU 12377.121.6 + 27.0.1 disassembly)

- UC `stop(provider)` is reached via `IOService::finalize` (terminate worker
  phase 3) / `gIOStopList`, not directly from `clientClose()`.
- `IOService::scheduleFinalize(false)` calls
  `IOUserClient::finalizeUserReferences(uc)`:
  - if `uc->__ipc == 0`, it queues finalize immediately;
  - if `uc->__ipc != 0`, it sets `uc->__ipcFinal = true` and returns without
    queueing finalize.
- `IOUserClient::ipcExit()` decrements `__ipc`; when it reaches 0 while the
  service is inactive and `__ipcFinal` is observed, it calls
  `scheduleFinalize(true)` **before unlocking the UC rwlock**.
- In 27.0.1 `is_io_service_close`: CAS closed 0->1, `ipcEnter(kIPCLockWrite)`,
  `clientClose()` (UC vtable `+752` -> `0xfffffff00a02a6a0` ->
  `IOService::terminate(0)`), then `ipcExit(kIPCLockWrite)`.
- `IOSurfaceRootUserClient::start` (`0xfffffff00a02a458`) sets
  `IOUserClientDefaultLockingSingleThreadExternalMethod` etc., but the open
  path resolves those properties to `defaultLocking=0` /
  `singleThread=0` (see section 9 correction and section 15). Therefore
  `callExternalMethod` computes `kIPCLockNone`, takes no UC rwlock, and
  increments `__ipc` immediately at entry. There are no lock-queued uncounted
  selector-17 waiters.
- Direct callers in 27.0.1 static xrefs: `remove_by_owner` is called from
  0xfffffff00a02a65c (stop); root task-cleanup from 0xfffffff00a02a650;
  `client_stopped` from 0xfffffff00a02a618. `register` is only reached through
  the selector-17 dispatch thunk.
- Consequence for v2.9: all 64 hammer threads incremented `__ipc` before
  `finalizeUserReferences` ran, so phase2 set `__ipcFinal=1`; `ipcExit` queued
  finalize when the last caller drained, and `remove_by_owner` then swept all
  nodes. A winning race instead needs a caller reaching the `__ipc` increment
  *after* the phase2 zero check, while finalize/remove_by_owner is underway.

## 15. v3.0 preparation — owner-UC lifecycle tracking in host monitor

Goal: determine precisely why v2.9's `remove_by_owner` sweep still happened only
after queued selector-17 waiters drained, by observing the victim UC's state
transitions from host RAM rather than inferring them from node counts.

### Verified owner offsets (27.0.1) — corrected

- `IOService::getState()` at `0xfffffff00aee315c` is `ldr w0,[x0,#72]; ret`,
  so `__state[0]` is at UC `+0x48`, **not** `+0x94`. The old `ws0` field read
  at `+0x94` was invalid and has been replaced.
- Vtable `+0x298` (`0xfffffff0081ee220+0x298` -> `0xfffffff00aee315c`) is
  `getState()`, not `isInactive()`. `IOService::isInactive()` is an inline
  helper testing `getState() & kIOServiceInactiveState` (bit 0).
- `IOService::terminatePhase1` (`0xfffffff00aedad18`) updates the state qword
  at `+0x48` (`ldr d0,[x19,#72]` / `str d0,[x19,#72]` at `0xaedaf48` /
  `0xaedaf54`) with constants `mask=0xffafffffffffffe0`, `orr=0x0040000000000001`:
  net effect on state byte 0 is `(old & 0xe0) | 0x01`, i.e. clear bits 1–4,
  set bit 0 (`kIOServiceInactiveState`). Bits in the upper bytes are also
  adjusted (bit 54 set, bit 52 cleared). This confirms `+0x48` as the live
  state field the monitor must read.
- `IOUserClient::ipcExit` at `0xfffffff00af632a4`:
  - decrements `__ipc` at `[x20, #156]` (`+0x9c`);
  - on 1→0 calls virtual `getState()` (vtable `+664` / `0x298`, i.e. `+0x48`)
    and tests bit 0 for inactive;
  - reads `__ipcFinal` at `[x20, #154]` (`+0x9a`) under `gIOObjectPortLock`,
    clears it, and calls `scheduleFinalize(true)` at `0xaf63354` **before**
    releasing the UC rwlock at `+0xb0` (`0xaf633a0`/`0xaf633b4`);
  - the raw qword at `+0x98` includes `sharedInstance` (`+0x98`), `closed`
    (`+0x99`), `__ipcFinal` (`+0x9a`), and the `+0x9b` flags byte; `__ipc` is
    the dword at `+0x9c`.
- `IOUserClient` flags byte `+0x9b`: bit0 `messageAppSuspended`, bit1 `uc2022`,
  bit2 `defaultLocking`, bit3 `defaultLockingSingleThreadExternalMethod`,
  bit4 `defaultLockingSetProperties`, bit5 `opened`, bits6–7 reserved.
- Idle `IOSurfaceRootUserClient` owner: `wstate(+0x48)=0`, `wflags(+0x9b)=0x32`
  (`uc2022=1`, `defaultLocking=0`, `singleThread=0`, `setProperties=1`,
  `opened=1`), `closed(+0x99)=0`, `__ipcFinal(+0x9a)=0`, `__ipc(+0x9c)=0`,
  `started(+0xf0)=1`.

### Locking-policy properties are hardcoded off (open path proof)

- `IOSurfaceRootUserClient::start` (`0xa02a458`) calls `IOService::start`
  (via vtable slot `0x2c0` = `0xaedc2c4`), then `setProperty` on the UC for:
  `IOUserClientEntitlements`, `IOUserClientDefaultLocking`,
  `IOUserClientDefaultLockingSetProperties`, and
  `IOUserClientDefaultLockingSingleThreadExternalMethod`, using two global
  OSBoolean pointers (0xfffffff00b3a6d70 and 0xfffffff00b3a6d68).
- `is_io_service_open_extended` (`0xfffffff00af6a308`) reads those UC
  properties and sets the `+0x9b` bits by comparing each result with the
  same `kOSBooleanFalse` global:
  - bit2 `defaultLocking` = (property present and != false);
  - bit3 `singleThread` = (property present and != false);
  - bit4 `setProperties` = (property present and != false).
- Observed `0x32` means `DefaultLocking=false`, `SingleThread=false`,
  `SetProperties=true`. The UC explicitly opts out of generic UC locking;
  its `start()` hardcodes the values, and the open path passes
  `properties=NULL` to `newUserClient`, so a caller cannot force
  `defaultLocking=1` for `IOSurfaceRootUserClient` through open properties.
- `callExternalMethod` (`0xfffffff00af6c324`) computes lock mode from `+0x9b`
  bits 2/3: both 0 -> `kIPCLockNone`, so it skips `ipcEnter` locking and does
  `ldadd` on `__ipc` immediately. Hence all concurrent calls are counted, and
  any race must land a caller's `__ipc` increment after phase2's zero check.

### `tools/monitor.c` changes

- Optional argv[6] = watch tag (default `0xE422`, pass `0xe500` for v2.9/v3.0
  attempts).
- Tracks first registry node with that tag; logs owner UC:
  `wowner`, `wva`, `wstate` (`+0x48`, via corrected `getState()` offset),
  `wflags` (`+0x9b`), `wf98` raw (`+0x98`; contains `closed` at byte 1),
  `wipcf` (`+0x9a`), `wipc` (`+0x9c`), `wstarted` (`+0xf0`), plus `wpresent`.
- Continues polling the last owner UC after the watched node is swept, so
  post-sweep `stop`, free, and same-type reuse transitions remain visible.
- Compiles warning-free with `/usr/bin/clang -O2 -Wall -Wextra`; validated
  against idle system UCs before the VM was shut down (reboot needed for a
  clean registry after v2.9's 16,384 leaked helper nodes).

### How the next run discriminates the blockers (v3.0)

- With `wstate` now reading `+0x48`, the inactive bit (bit 0) should flip
  during `terminatePhase1`; `wipcf` should flip when phase2 sees `__ipc!=0`.
- If `wipc` is 0 at the moment phase2 runs, finalize is queued immediately;
  then, if any selector-17 call still succeeds (or a new one completes) after
  that, the late caller incremented `__ipc` after the zero check — the
  candidate stale-node window. Correlate with the first sweep in node counts.
- If `wipc` remains >0 until all callers drain, all hammer threads were
  counted before phase2; v3.0 must then time new calls to arrive after the
  zero check (many short bursts around close, QoS/preemption, or post-check
  port survivors) rather than relying on UC lock queuing.
- If `wstate` never shows the inactive bit but the node is swept, re-check
  the `+0x48` state write path/monitor translation; do not fall back to the
  invalid `+0x94` field.

## 16. v3.0 — pre-`__ipc` delay feasibility (static, 2026-12-17)

Goal: find a blocking operation inside `is_io_connect_async_method` **after**
`CHECK(IOUserClient, connection, client)` and **before**
`callExternalMethod()` increments `__ipc`, so that a selector-17 call can still
run `register` after terminate phase 2 saw `__ipc == 0` and phase 3 already ran
`stop`/`remove_by_owner`.

### Call order inside `is_io_connect_async_method` (XNU 12377.121.6)

1. `CHECK(IOUserClient, connection, client)` — resolves the connection port
   and takes a UC reference. `destroyUserReferences()` disables the port, so
   any call that has not passed CHECK by the time phase 1 runs fails with
   `0x10000003`.
2. `reference[0] = wake_port | kIOUCAsync64Flag`.
3. `ool_input` / `ool_output` size sanity checks (`> 4096`, `<= UINT_MAX`).
4. `withAddressRange(ool_input, ool_input_size, kIODirectionOut |
   kIOMemoryMapCopyOnWrite, current_task())`.
5. `args.structureInputDescriptor = inputMD`; scalar-output count/bzero;
   `args.structureOutputSize = *inband_outputCnt`.
6. `withAddressRange(ool_output, *ool_output_size, kIODirectionIn,
   current_task())`.
7. `IOStatisticsClientCall()`, `client->filterForTask(current_task(), 0)`
   (optional `io_filter_applier` callback), then `client->callExternalMethod()`
   → `ipcEnter(kIPCLockNone)` → `__ipc++`.

MIG types from `osfmk/device/device.defs`:
`io_async_ref64_t = array[*:8] of uint64_t`,
`io_scalar_inband64_t = array[*:16] of uint64_t`,
`io_struct_inband_t = array[*:4096] of char` (inline message arrays);
`ool_input`/`ool_output` are raw `mach_vm_address_t` user VAs.
`IOKit.tbd` exports `_io_connect_async_method`, so the direct MIG client stub
is callable from the app.

### Why OOL `withAddressRange` cannot be "slow and NULL"

`withAddressRange` → `withAddressRanges` → `IOGeneralMemoryDescriptor::
initWithOptions(ranges, 1, 0, current_task(), kIOMemoryTypeVirtual64, NULL)`:

- `vm_map_range_physical_size()` has an immediate fast path when
  `VM_MAP_PAGE_SIZE(task_map) == PAGE_SIZE` (16 KiB on iOS), only computing
  wraparound/overflow checks; it does not walk page tables.
- `_pages = atop_64(phys_size)`. If `_pages > atop_64(max_mem)` (8 GiB →
  524,288 pages on the VM / iPhone 15 Pro Max), `initWithOptions` returns
  `false` **immediately** — a cheap NULL, no delay.
- Otherwise `dataSize = offsetof(ioGMDData, fPageList) + pages *
  sizeof(upl_page_info_t) + 2 * sizeof(ioPLBlock)` (≈16 bytes per 16 KiB page
  plus a small header; maximum ≈8 MiB for 8 GiB RAM). `initMemoryEntries()`
  allocates this via `_IOMemoryDescriptorMixedData::withCapacity()` →
  `kalloc_type_var_impl(KT_IOMD_MIXED_DATA, dataSize, Z_WAITOK_ZERO, ...)`.
  For sizes past the kalloc zone range this goes to `kalloc_large()` →
  `kmem_alloc_guard(kernel_map, round_page(size), KMA_ZERO, ...)`.
  Such an allocation succeeds (and zeroes at most ~8 MiB), returning a
  non-NULL descriptor whose length is `ool_input_size` (> 4096).
- `IOUserClient2022::dispatchExternalMethod()` compares selector 17's
  `checkStructureInputSize == 0x18` against
  `args->structureInputDescriptor->getLength()`, so a successful OOL
  descriptor is rejected (`kIOReturnBadArgument`) and `register` never runs.

Thus a **failing** OOL descriptor is obtained only via fast rejection
(wraparound / `_pages > atop(max_mem)` / size > UINT_MAX), while a **slow**
descriptor allocation succeeds and blocks selector 17. Making the multi-MiB
`kalloc_large` block and fail would require extreme kernel memory pressure and
is not a reliable or safe primitive. The remaining pre-`__ipc` surface
(`filterForTask` callback, inline array handling, `IOStatisticsClientCall`) is
bounded/fast and not attacker-tunable from an unprivileged app.

### Consequence for the exploitation plan

The OOL-input idea alone does not produce the needed delayed register. Next
steps:
- verify the direct MIG call and OOL behavior/timing empirically (v3.0 probe)
  to confirm the static model on VM/device;
- continue searching for either (a) another post-CHECK pre-`__ipc` blocking
  point (filter policy setup, port/registration paths), (b) another caller of
  `IOSurfaceRoot::register` with a slower prologue, or (c) an alternate
  lifecycle ordering that runs `remove_by_owner` while a counted caller later
  inserts a node (e.g., a second owner reference/connection or a stop path not
  gated by `__ipc`).

### VM reboot note (TCG)

`system.reboot {"force":true}` via vphoned logs `ApplePSCI - system reset` in
`serial.log` and the guest then stops: no further serial output and vsock CID 3
returns `EHOSTUNREACH`. The VM must be restarted by terminating the QEMU
process and relaunching `run-vphone.sh` with the same environment (`GFX=1`,
`WINDOW=1`, `VPHONE_RAM=memfd-align`, `VK_DRIVER_FILES=.../radeon_icd.json`,
`REIMS_VGPU_CENSUS_DIR=~/runs/census`). The RAM memfd PID and
page-table/root addresses change on every boot and must be re-detected.

## 17. v3.0–v3.1 — no-more-senders trigger and persistent helper (VM)

- `runNoSenders` (v3.0) replaces `IOServiceClose` with
  `mach_port_deallocate(mach_task_self(), victim)` to drop the last send right.
  `iokit_connect_no_senders` → `clientDied` → `clientClose` does not hold
  `ipcEnter(kIPCLockWrite)`, so phase 2 can see `__ipc == 0` while selector-17
  callers are between `CHECK()` and `callExternalMethod()`'s `__ipc++`.
- Fresh VM baseline (v3.0, 27.0.1 24A446, iPhone16,1 D83AP):
  ```
  --- NO-SENDERS mode=0 (v3.0) ---
  nosender base: victim=0x4f43 pre=8/8 tag=e5f0
  nosender base: dealloc=0x0 dur=432us
  nosender base: post-dealloc selector17 -> 0x10000003
  --- NO-SENDERS mode=0 DONE ---
  ```
  `0x10000003` is `MACH_SEND_INVALID_DEST`: the connection port was disabled
  synchronously during the last-send-right deallocation.
- v3.1 adds `runHoldHelpers` (`7. Hold helpers`), opening one persistent helper
  UC and registering 256 sequential-key nodes (tag `0x7777`) to give
  `tools/guestmem.py` fresh-boot VA→PA pairs for page-table/root discovery.
  The helper stays open for the session; its nodes are not swept.
- Host RAM pressure killed the first VM instance via OOM (unrelated to the
  exploit); launch now protects QEMU with `oom_score_adj=-1000`. A stale VM SEP
  entropy panic (`Failed to get response from SEP when getting entropy`,
  `seputil`) also occurred once and required a fresh VM boot.
- GitHub Releases published with signed diagnostic assets:
  `v3.0` (`ISRace-3.0.ipa`, SHA-256 `fa73f829…b3830`) and
  `v3.1` (`ISRace-3.1.ipa`, SHA-256 `16e0ef73…66f8`).
- At checkpoint: v3.0 baseline passed on VM; v3.1 `Hold helpers` + monitored
  `4. NoSenders race` still pending (VM GPU reset loop interrupted install;
  physical-device test is available). No stale node observed yet.

## 18. v3.2 — timing instrumentation for the no-more-senders run

- No race logic change; diagnostics only (`ISRace-3.2.ipa`, Info.plist 3.2/32).
- `runNoSenders(0/1)` now logs microsecond durations (24 MHz ticks / 24) for:
  initial wake drain, victim `IOServiceOpen`, hammer thread spawn, 3 ms warm-up,
  `mach_port_deallocate`, drain-to-zero (and from-dealloc offset), 100 ms settle,
  512-UC spray, fresh surface creation, selector-4 bind loop, selector-14 lock,
  selector-15 unlock, walker wake drain, replacement cleanup, and total run.
- `hammerReclaimThread` now accumulates successful selector-17 call stats:
  count, min/avg/max duration, last successful timestamp, and the post-dealloc
  completion window (`aft`, first after start/end, last after end relative to
  dealloc start). The first 512 calls are also summarized by completion phase.
- `runHoldHelpers` logs open/register/total durations.
- Race-stage success condition unchanged: `*** STALE HIT ***` with `wake>0` and
  `tag=e600` marker notifications from the walker after victim teardown, i.e. a
  node survived `remove_by_owner` and its owner slot was reclaimed by a bound
  replacement UC. Full kernel R/W/KASLR leak still not implemented.
- Build: SHA-256 `5a8639df3e2e199fb190c20ab14c91a619d2a64dc762bc89fe77a53ab5dd3886`.

## 19. Structural correction after v3.2 device run: no-more-senders is dead

The v3.2 physical-device log (iPhone16,2 D84AP, 27.0.1 24A446, 104 lines, no
panic, no stale hit) confirmed the full pipeline on hardware and disproved the
v3.0–v3.2 no-more-senders race model.

### Why no-more-senders cannot race in-flight selector-17 callers

- In `ipc_kobject_copyin` every in-flight Mach call to a kobject port takes a
  send right on that destination port via `ipc_port_copy_send_any_locked`
  (incrementing `ip_srights`). The right is released by `ipc_kobject_server`
  only after the MIG handler returns.
- Therefore, while any selector-17 caller is still inside the kernel — from
  before the outer lookup through `register` and back out — the connection port
  cannot reach zero send rights, so `ipc_notify_no_senders_prepare/emit`,
  `iokit_connect_no_senders`, `clientDied`, and `clientClose` cannot run.
- The v3.2 device numbers match this exactly: with no in-flight callers
  (`5. NoSenders base`) `mach_port_deallocate` took `dur=337us` and disabled the
  port synchronously (`post-dealloc selector17 -> 0x10000003`). With 850 in-flight
  selector-17 calls (`4. NoSenders race`) the race ran `dealloc dur=1us`,
  `drain=1161us`, `stuck=0`, `aft=22`, `drain_from_dealloc=1510us`, with
  `call_stats ok=850 avg=91us min=4us max=4637us last_ok_rel=9053us`; all
  completed calls were accounted for before teardown could proceed.

### What the normal-close path actually showed

- Device v3.2 stale oracle (normal `IOServiceClose`, victim prefilled 16384):
  `pre=16384/16384(606441us) th=64 close=163us reg=82/82 dur=2 aft=64
  drain=233585us`; probe `n=3042 max#1225 dt=753us endT=94755us
  afterMaxSlow=0`; `spray repl=512 bind=512/512 lk=0x0 uk=0x0 wake=0`.
- `IOServiceClose` returned in 163 µs after phase 1 disabled the port while
  64 already-counted calls drained over 233 ms. Finalize/`stop`/`remove_by_owner`
  ran only after `__ipc` reached zero; no node survived.

### Real remaining window: lookup/`CHECK()` → `__ipc++` on normal close

- Normal ordering: `is_io_service_close` CASes `closed` 0→1, `ipcEnter` bumps
  `__ipc` by 1 (closer), `clientClose()` → phase 1 disables the service/port and
  queues the terminate worker, `ipcExit` drops the closer's count. Phase 2/3
  eventually calls `scheduleFinalize(false)` → `finalizeUserReferences`, which
  reads `uc->__ipc`; if non-zero it sets `__ipcFinal=1` and returns, and the
  last counted `ipcExit` queues finalize when `__ipc` hits zero.
- A selector-17 caller that passed the outer `_Xio_connect_async_method` lookup
  (`0xa90b25c` validates the Mach port and retains the UC through its vtable,
  then releases the port) and MIG size/`CHECK()` checks, but has not yet executed
  `callExternalMethod()`'s `__ipc++` (`ldadd` at `0xaf6c398`), is not visible to
  the zero check. If it is preempted long enough for finalize/`stop`/
  `remove_by_owner` to run, its later `register` inserts a node after the sweep.
  iOS 27.2's sticky `owner+0xf1` flag closes this window.
- The gap is small: inner async setup, scalar/inline argument prep, optional OOL
  descriptor creation (cannot allow selector 17 to succeed if slow), inline
  `filterForTask` (per-UC `filterLock` at UC+200, walks `reserved->filterPolicies`
  at reserved+8) and optional filter applier, then `callExternalMethod`.
- Kernel symbols contain `iofilter_resolver` (`0xfffffff00a531bec`) and
  `iofilter_applier` (`0xfffffff00a5319f8`); resolver calls
  `sb_evaluate_internal` (sandbox operation 68) and returns a policy pointer,
  applier is called after filterLock release only if a policy exists. The
  global `gIOUCFilterCallbacks` pointer slot at `0xfffffff007d5f770` is zero in
  the decoded cache, so runtime registration by a kext (likely sandbox/AMFI)
  and whether an `IOSurfaceRootUserClient` policy exists still need a runtime
  check. Even if present, applier cost is not attacker-controlled.

### Tooling fix and next test

- Fixed `relUsFrom()` in `exploit/0x1break/main.m` to compute signed differences,
  so pre-base timestamps log negative microseconds instead of underflow (v3.2
  device had logged `post_dealloc_ok start=768614336404560346us`).
- Next: implement v3.3 experiment around the normal-close lookup/`CHECK()` →
  `__ipc++` gap (many hammer threads/repeated attempts, scheduler preemption via
  QoS/CPU hogs, optional filterLock contention), record whether any call executed
  `register` after close+finalize, and look for `*** STALE HIT ***`.


## 20. v3.3 — normal-close lookup/`CHECK()` → `__ipc++` window experiment

- Implemented `runV33Race(32)` behind a new button `9. V33 Close Window`
  (`ISRace-3.3.ipa`, Info.plist 3.3 / build 33).
- Drops the v3.2 prefill entirely: the victim registry starts empty so a
  teardown `remove_by_owner` sweep is fast, and the race is purely about
  delaying a selector-17 caller between the outer lookup/`CHECK()` retain and
  `callExternalMethod()`'s `__ipc++`.
- Per attempt cycles four variants of target hammer count/QoS, pressure hammer
  count (`USER_INITIATED`), and mid-QoS busy hogs, with a 3–5 ms post-close
  settle window during which target(s) are starved while pressure calls drain
  and the kernel terminate worker runs finalize/`stop`/`remove_by_owner`.
  Then hogs stop, all hammer threads are joined (200 ms timeout), and the
  attempt logs:
  - `cfg`, `open`, `warm`, `spawn`, `close` (and close return), `calls`, `ok`,
    `avg`, `max`, `drain`;
  - `cross`/`crossOk`/`crossFail`: hammer final calls overlapping
    `IOServiceClose`;
  - `prime`: successful final calls that also completed after the settle
    timestamp; `aftSetOk`: all successful final calls after settle; `stuck`:
    join timeout.
  - Top-3 longest final calls with `start`/`end` relative to close.
- After the 32 attempts, one 512-UC reclaim spray, fresh surface create, bind
  all replacements, selector-14/15 walker trigger, and wake drain filtered to
  the run's unique tag range `tagBase..tagBase+attempts` (base `0x6600` or
  `0x6700` etc. per run). A hit logs `*** V33 STALE HIT tag=... seq=...
  attempt=#n ***` and `*** STALE HIT refs: ... ***` with five qwords from
  `ref3..ref7`.
- Build verified from `exploit/israce/.theos/obj/debug/ISRace.app`:
  `build/ISRace-3.3.ipa`, SHA-256
  `263c285397f07af1fbcdb5d390ee5ef29bea039e593f4946eeadb9ca45af3855`.
- Status: built, published to GitHub release `v3.3`, no hit in the
  physical-device v3.3/v3.4 runs; VM run not performed.


## 21. v3.4 — remote control and log streaming

- The first physical-device v3.3 run (`ISRace-3.3.ipa` installed over Wi-Fi on
  2026-12-18) produced **no hit**. Because manual copy/paste of `israce.log` (now
  `0x1break.log`) is slow for iterating the narrow normal-close window, v3.4 keeps the v3.3
  `runV33Race(32)` experiment unchanged and adds an in-app remote control and
  log server (`ISRace-3.4.ipa`, Info.plist 3.4 / build 34).
- While the app is foregrounded it listens on TCP `0.0.0.0:23230` and
  advertises Bonjour `_israce._tcp.` (rebranded `_0x1break._tcp.`); Info.plist declares
  `NSLocalNetworkUsageDescription` and `NSBonjourServices`. The listener and
  per-connection handler threads are plain POSIX sockets; commands are
  dispatched to the main queue and go through the same `runNamed:block:`
  busy-guarded execution path as the UI buttons.
- Line protocol: `PING`, `INFO`, `STATUS`, `RUN <name> [arg]`, `LOG <offset>
  [maxbytes]`, `HELP`, `QUIT`. `LOG` returns a header line
  `OK LOG offset=<off> total=<total> len=<len>` followed by the exact bytes
  read from `Documents/israce.log` (now `0x1break.log`; fsynced by `appendLog`). `RUN` names map to
  `sanity`, `live`, `stale`, `nosenders`, `nosenders-base`, `timing`, `sweep`,
  `hold`, `early`, `v33`/`v34`, `race`, `retain`, `preempt`; a second run is
  rejected with `ERR BUSY`.
- Host client `tools/israce-ctl.py` (now `tools/0x1break-ctl.py`) supports Bonjour discovery via
  `avahi-browse` or `--host`, `info`/`status`/`ping`, `run <name> [arg]` (polls
  the log from the pre-run offset and prints new bytes live until idle),
  `log [--tail N]`, `watch`, and `raw`. Protocol/parser behavior was verified
  against a local mock server.
- `ISRace-3.4.ipa` was signed locally and installed over Wi-Fi on the physical
  iPhone 15 Pro Max (2026-12-18); device launch/remote handshake verification
  followed in the next session.

## 22. v3.4 device results (remote control + v33 runs)

- Remote handshake verified at the physical device over Wi-Fi and Bonjour
  `_israce._tcp` (now `_0x1break._tcp`) (`PING`/`INFO`/`STATUS`/`RUN`/`LOG` all worked). Both remote
  sessions passed Sanity and Live Oracle; Live Oracle saw selector-4 bind
  `0x0`, selector 14/15 `0x0`, and 1 marked wake. Stale Oracle produced no hit.
- Session 1 v33 (32 attempts): `calls=87649 ok=87570 cross=521 crossOk=520
  prime=29 aftSetOk=29 stuck=0 maxFinal=224504us elapsed=2566006us`, walker
  `tagged=0` -> no stale hit. Attempt 11 top call: `tid=0 dur=86277us
  kr=0xfffffecc start=-34489us end=51788us`; `0xfffffecc` is `MIG_SERVER_DIED`
  (-308) and is not a stale-hit signal.
- Session 2 (after app restart) v33 (32 attempts): `calls=75571 ok=75512
  cross=562 crossOk=562 prime=32 aftSetOk=32 stuck=0 maxFinal=27417us
  elapsed=542828us`, walker `tagged=0` -> no stale hit.
- Build: `ISRace-3.4.ipa`, Info.plist 3.4 / build 34, SHA-256
  `0b724d0593b697cdae1c42cbcdc10c7e083e22771817d676f6fa7a465bf6ccd5`.

## 23. v3.5 — filterLock-gated orchestration, RUN arg fix, autonomous deploy

- Static basis: the per-UC filter lock at UC `+192`/`+200` (CAS owner word at
  `+200`, slow path `0xa7e600c`) is between outer lookup/`CHECK()` and
  `callExternalMethod()`'s `__ipc++` (`0xaf6c398`). Hypothesis: keep pressure
  hammers (QoS `USER_INITIATED`) running on selector 17 to saturate the lock,
  then release low-QoS targets so their calls pass lookup/`CHECK()` and park on
  `filterLock` before `__ipc++`. Release mid-QoS hogs to freeze targets while
  `IOServiceClose` runs at `USER_INTERACTIVE`, drain pressure, let
  finalize/`stop`/`remove_by_owner` complete, then stop hogs so targets resume
  and call `register`.
- Per-attempt variants `(nt,np,nh,tq,hq,warm,lead,settle)`:
  `(12,8,8,BACKGROUND,UTILITY,1000,600,6000)`,
  `(16,16,10,BACKGROUND,UTILITY,1500,800,8000)`,
  `(24,12,12,BACKGROUND,UTILITY,2000,1000,10000)`,
  `(12,16,10,UTILITY,DEFAULT,1200,500,6000)`.
- Implementation (`exploit/0x1break/main.m`, v3.5):
  - pre-create pressure, target, and hog threads behind atomic start gates;
  - wait until threads signal started, then release pressure alone for `warm`
    µs, targets for `lead` µs, and hogs immediately before `IOServiceClose`;
  - set stop after close, hold targets starved for `settle` µs, join hogs,
    wait for hammer active count to drop;
  - keep the 512-UC reclaim spray, fresh surface, bind, and tag-filtered
    walker drain from v3.3/v3.4.
- Logging adds configured/measured `warm` and `lead`, corrected `spawn`
  (thread setup), and top-call roles (`role=p` pressure, `role=t` target). The
  control server now accepts `RUN <name> [arg]` by checking `sscanf(...) < 1`
  instead of `!= 1` (a two-field line returns 2).
- First device run (installed over Wi-Fi and relaunched via DVT without a
  reboot):
  - Sanity passed; Live Oracle passed; Stale Oracle no hit.
  - v33 32 attempts: `calls=40498 ok=39708 cross=148 crossOk=147 fail=1
    prime=4 aftSetOk=4 stuck=0 maxFinal=6858us elapsed=366734us`; spray
    `repl=512 dur=8815us`; bind `512/512`; pre-walker drain `0`; walker
    `lk=0x0 uk=0x0 tagged=0 other=0` -> no stale hit.
  - Attempt 8 (`cfg=3`, warm=1200 us, lead=500 us, settle=6000 us): four
    target calls completed after settle (`prime=4`), top ones
    `role=t idx=20 dur=6858us`, `idx=23 dur=6844us`, `idx=19 dur=6834us`,
    with starts about 4–19 µs before close start and finishes ~6.8 ms later
    (after the 6 ms settle window). They returned `KERN_SUCCESS`, showing the
    orchestration can hold target calls off-CPU across close+settle, but no
    stale registry node was detected.
  - Attempt 20 (`cfg=3`) had `cross=5 ok=4 fail=1` (one failed cross call) and
    no stale hit.
  - Next analysis: confirm on the VM whether the held target calls were
    actually past the outer lookup/`CHECK()` (vs preempted before kernel entry
    or before `filterLock`), verify runtime `gIOUCFilterCallbacks`/filter
    policy presence, and trace the actual sweep/finalize ordering; only then
    claim the `filterLock` gap is closed/usable.
- Build: `ISRace-3.5.ipa`, Info.plist 3.5 / build 35, SHA-256
  `5454f36beab575ebd42f4fada2867a2c8aca6b6d1d523e9cd16050fb2191e84c`.
- Autonomous deploy/relaunch tooling (`tools/israce-deploy.py`, now
  `tools/0x1break-deploy.py`):
  - optional `--build` runs Theos `make` and packages the IPA; install is
    delegated to `tools/israce-install.py` (now `tools/0x1break-install.py`;
    credentials stay private/redacted);
  - discovers the Splice-renamed installed bundle ID through InstallationProxy,
    relaunches it with `pymobiledevice3 developer dvt launch --userspace` over
    an in-process no-root RSD tunnel (auto-bootstraps pinned
    `pymobiledevice3==11.78.1` into `~/.cache/israce-installer/`, now
    `~/.cache/0x1break-installer/` via `uv`/pip);
  - waits for the control server `PING` to report the installed version, then
    runs requested checks sequentially via `tools/israce-ctl.py` (now
    `tools/0x1break-ctl.py`);
  - verified with v3.5: installed, relaunched, observed `OK PONG version=3.5`,
    and ran `sanity` remotely with no reboot or manual reopen.

## 24. v3.6 — per-attempt sentinel-walker diagnostic (physical device)

Goal: resolve the v3.5 ambiguity by directly observing when the victim's
registry nodes are swept relative to the settle window and the held target
calls. If held target calls were pre-`__ipc++` (uncounted), finalize could run
and sweep the victim's nodes while they are starved; if they were counted past
`__ipc++`, finalize would defer and the nodes would survive until those calls
exited.

Implementation (`exploit/0x1break/main.m`, Info.plist 3.6 / build 36):

- Pressure hammers now use an invalid selector (`0x7fff`) instead of selector
  17, keeping the same `CHECK`/`filterForTask`/`ipcEnter` path without growing
  registry nodes or taking the root registry lock.
- Per attempt, before spawning hammers: create a fresh surface, open a helper
  UC, bind that surface ID to both victim and helper, register a victim-owned
  sentinel node (`V33_SENT_TAG`) and a helper-owned control node (`V33_CTRL_TAG`)
  with per-attempt keys.
- During the settle window, repeatedly run the selector-14 lock / selector-15
  unlock walker on the helper and classify wake notifications. Sentinel
  presence marks the victim node as not yet swept; control presence proves the
  walker/notification path is alive.
- After hogs stop and target calls drain, take up to six more walker probes.
- The post-run 512-UC reclaim spray, fresh-surface bind, and tag-filtered
  `0x66xx` walker hit check are unchanged.

Physical-device run (v3.6 installed over Wi-Fi, DVT relaunched, Sanity passed,
Live Oracle passed, Stale Oracle no hit in 1 attempt):

- v33 32 attempts: `calls=67734 ok=6121 cross=97 crossOk=48 prime=11
  aftSetOk=11 stuck=0 maxFinal=6652us elapsed=376868us`; post-run walker
  `lk=0x0 uk=0x0 tagged=0 other=0` -> no stale hit.
- Attempt 4 (`cfg=3`, 12 targets, 10 hogs): `cross=12(p0 t12) ok=12 fail=0
  prime=8`. Sentinel seen in all 43/43 settle probes (last at +6055us); post
  probes `[1/1, 0/1, 0/1, 0/1, 0/1, 0/1]` show it was swept only after the held
  calls finished (~6.4–6.65 ms). Attempt 5 (`cfg=0`, 4 targets, 8 hogs):
  `cross=4(p0 t4) ok=4 prime=3`, sentinel 30/30 through settle (last at
  +6054us), post `[0/1,...]` already swept right after drain.
- In attempts without held target calls, the sentinel disappeared at probe
  #2–#4, i.e. 86–598 us after close (usually ~200–300 us), matching the
  asynchronous phase-2/phase-3 finalize/`stop`/`remove_by_owner` completion.
- 8 of 32 attempts logged `v33 diag #n: unavailable`; the exact failing step
  (surface creation, helper open, bind, initial probe) was not logged.

Conclusion: the target calls that were frozen across settle in v3.5/v3.6 were
already counted in `__ipc` (post-`__ipc++`), so `finalizeUserReferences` saw
`__ipc != 0`, set `__ipcFinal=1`, and deferred `stop`/`remove_by_owner` until
the calls exited. The orchestration did not capture a selector-17 caller in the
uncounted pre-`__ipc++` gap, and no stale node survived.

Next:

1. Log the exact reason for `diag unavailable` and keep the diagnostic active
   on every attempt.
2. Determine which pre-`__ipc++` step is guaranteed to stall a target: outer
   lookup/`CHECK` (0xa90b25c vtable retain), `filterForTask` slow path/lock,
   optional `io_filter_applier`, or OOL descriptor setup. OOL still cannot be
   used with selector 17's fixed 24-byte input check, so focus on creating a
   reliably long `filterLock` wait (or another pre-`__ipc++` blocking point)
   while keeping target calls' `__ipc` count at zero through the sweep.
3. For the next run, verify whether any target call's measured final-call window
   overlaps the sentinel disappearance time. A win requires sentinel swept
   and that call still in flight, then `register` after the sweep.

Build: `ISRace-3.6.ipa`, 56,370 bytes, SHA-256
`c7f9dc7039ec15f0fafe22f684270a60fb7f6f0765f41a8ab895d7e3e82cb912`.

## 25. AppleAVE2 temporal-layer OOB (CVE-2026-112705) — device-confirmed

Credit for original discovery/reporting: **Calif / Chollima** (public
AVETemporalPoC and tracker). This section documents 0x1Break's independent
reproduction and analysis on iPhone16,2 / iOS 27.0.1 (24A446); iOS 27.2
(24B119) fixes the bug. The lab trigger is control-server only:
`RUN ave [n]` (default 16463). Source: `exploit/0x1break/main.m`
(`runAveTrigger`). No original-discovery claim is made.

- Mechanism: `AVE_HEVC_CheckInfo` on 27.0.1 does not validate the HEVC VPS
  temporal-layer count. `AVE_Client_Verify` copies `pInfo+6264` to
  `client+14168` (10960 bytes), so `client+14176` (VPS+8) reaches
  `AVE_PSGen::Init` (`0xfffffff0086877f4`). In the observed path
  `[client+14176] = N-1`. The first fill loop at `0xfffffff008687a2c` is a
  **do-while**: `x10=client+18040`, `w11=[client+14176]`, `x9=0`,
  `x12=-1`; it stores `w24` (`1` here) at `[x10+x9*4]`, increments both,
  and loops while `x12 <u w11`. Thus it writes `w11+1 = N` dwords of `w24`.
- At `N=16462`, last dword index 16461 lands at
  `18040 + 4*16461 = 0x147ac` and the encode/teardown path survives.
  At `N=16463`, index 16462 lands at `18040 + 4*16462 = 0x147b0`, the low
  dword of surface-pool slot 0, setting the 64-bit slot to `0x1`.
  `N=16464` would also set the high dword (`0x100000001`) and was NOT run.
- A second fill loop at `0xfffffff008687a54` uses base `client+25128`,
  stride 7284, per-entry count `[entry+8]`, and destination `entry+508`.
- Panic 1: report timestamp 2026-12-18 17:54:08 +0100, incident/session
  `<BOOT_SESSION_UUID>`, CPU 5, pid 492 `videocodecd`,
  slide `0x3c800000`, runtime PC `0xfffffff044d79428` → static
  `0xfffffff008579428` (`_AVE_ComposePosStr+0xb4`), runtime LR
  `0xfffffff044e8f364` → static `0xfffffff00868f364`
  (`AVE_SurfacePool::Uninit+0xd8`), FAR `0x59`, ESR `0x96000046`.
  Registers `x0=0x59, x19=1, x21=1, x22=0, x23=0xffffffe9b29f47b0,
  x24=3, x26=4, x27=0x2ba60044`. Full panic report SHA-256
  `6b52c51c5bc9d23c74a6d8eafb77cf52375a18cbd6902ddafcd31f554372945c`;
  extracted `notes/ave_panics/panic1-2026-12-18-175408.panicString.txt`
  (7390 bytes) SHA-256
  `7cedd9b34a661e278bba7377c5c70b383482e031ef0eb9bf64704e74363ecc5b`.
- Panic 2: report timestamp 2026-12-18 18:41:41 +0100, incident/session
  `<BOOT_SESSION_UUID>`, CPU 4, pid 489 `videocodecd`,
  slide `0x37034000`, runtime PC `0xfffffff03f5ad428` → static
  `0xfffffff008579428`, runtime LR `0xfffffff03f6c3364` → static
  `0xfffffff00868f364`, FAR `0x59`, ESR `0x96000046`. Same register
  fingerprint (`x23=0xffffffe3427d47b0`). Full report SHA-256
  `ef24118b5f303873c542d57501a6b3a453283322d619a78156aca6e3163eb20b`;
  extracted `notes/ave_panics/panic2-2026-12-18-184141.panicString.txt`
  (7370 bytes) SHA-256
  `64726016a9ad51069b480c2fd6a786abf1c20f9f67d6bb8dcafad91063945dfe`.
- Slide arithmetic: both PCs resolve to static `0xfffffff008579428`;
  both LRs resolve to static `0xfffffff00868f364`. Both `x23` values end in
  `0x47b0`; `x23-0x147b0` is the page-aligned client base (P1
  `0xffffffe9b29e0000`, P2 `0xffffffe3427c0000`).
- Crash chain (static): faulting `stp x0,x0,[x0]` at
  `_AVE_ComposePosStr+0xb4` (helper at `0xfffffff008579420`) with `x0=0x59`,
  LR `AVE_SurfacePool::Uninit+0xd8` (`add x0,x19,#0x58` at
  `0xfffffff00868f35c`, call at `0xfffffff00868f360`; main Uninit at
  `0xfffffff00868f28c`, wrapper at `0xfffffff00868f48c`). Caller
  `AVE_Client_ConfigSurfacePool+0x7a4` (`0xfffffff0085df730`, base
  `0xfffffff0085def8c`) computes `x8=x19+(20<<12)=client+0x14000`,
  `x23=x8+1968=client+0x147b0`, loads `x21=[x23]=1`, and calls
  `AVE_SurfacePool::Uninit(x21)` at `0xfffffff0085df72c`. Upstream:
  `AVE_Client_Uninit+0x404` (`0xfffffff0085e29cc`, base
  `0xfffffff0085e25c8`) ← `AVE_Client_Destroy+0xa0` (`0xfffffff0085e36d0`,
  base `0xfffffff0085e3630`) ← `AppleAVE2UserClient::Destroy+0x190`
  (`0xfffffff008728dd8`, base `0xfffffff008728c48`) ←
  `AppleAVE2UserClient::IO_Close+0x654/0x138` (base
  `0xfffffff00872129c`) ← `externalMethod+0x60` (`0xfffffff0087205cc`,
  base `0xfffffff00872056c`).
- Safe sweep on device: `RUN ave 16384/16460/16461/16462` all survived
  with encode[0..3] status 0, complete status 0. `RUN ave 16463` executed
  twice; both runs panicked with identical static fingerprints above.
- 27.2 fix: `AVE_HEVC_CheckInfo` (`0xfffffff00860e114`) adds validation
  (`[pInfo+1296]` 1..7, `[pInfo+1896] < 8`, `[pInfo+6280] <= 6`,
  `[pInfo+10232] <= 15`, `[pInfo+11280] <= 16`, `[pInfo+10228] < 63`,
  byte checks) and calls `AVE_HEVC_CheckVPSExtBounds` (VPS base
  `pInfo+6272`, call at `0xfffffff00860ef08`; `[VPS+4] < 64`,
  `VPS+3960+byte[VPS+6720]+1` and related layer limits `< 65`,
  `byte[VPS+10821]` sums `<= 64`, entries at `VPS+6139` `< 64`,
  nonzero rows of `byte[VPS+6720]` sums `< 65`). 27.2
  `AVE_PSGen::Init` (`0xfffffff0086bc838`) uses `[client+14184]` and
  destination `client+18048`.
- Initial limitation (expanded in section 26): the initial profile produced a
  fixed-start fill with `w24 = 1` and deterministic DoS. Later analysis found
  `w24` is profile/DPB-dependent (`HEVC_MainStill_4_0` gives 0) and decoded a
  second two-entry SPS fill loop. Still no arbitrary R/W, no controlled
  pointer/value write, no KASLR leak, no SPTM bypass.
- Open user-space question: `VTSessionSetProperty(NumberOfTemporalLayers,N)`
  returns `-12900` for `N>=16463` and readback returns `ntl=1` even though
  the kernel receives 16463 and panics; likely a VideoToolbox property path
  quirk, pending a usable 27.0.1 dyld shared cache.
- Build: `build/0x1Break-0.1.ipa`, 59,129 bytes, SHA-256
  `fc8ab1395cdf972756db1561f071818253fdb4f349b6ef2732d1e3fdee629716`.

---

## 26. AppleAVE2 geometry, loop-2, `w24` and 27.2 checks — update

This section updates section 25 with the later 27.0.1 analysis (2026-12-18
evening) and the additional live receipts. Section 25's panic 1/2 receipts and
backtrace arithmetic remain valid. Its statement that the write value was
"fixed-value (1)" and "deterministic DoS only" describes only the initial
profile; the value is actually the computed `w24` described below, and the
open research question is whether corruption of the copied VPS/SPS/blob fields
can be turned into a usable primitive.

### 26.1 `w24` is profile/DPB-dependent

At `AVE_PSGen::Init` (`0xfffffff0086877f4`):

- `0xfffffff008687990`: `bl AVE_Work_Enc_CalcRefNum` (helper
  `0xfffffff00870887c`); result is `w25`, capped at 16 in the helper.
- `0xfffffff008687a08`: `bl HEVC_CalcMaxDpbSize` (helper base
  `0xfffffff0087325ac`), using the client fields at `+7036`, `+7040`,
  `client+24576+576` (`pInfo` profile/level inputs).
- `0xfffffff008687a14..0xfffffff008687a24` computes
  `w24 = min(w25, max(HEVC_CalcMaxDpbSize(...), 1) - 1)`.
- `0xfffffff008687afc..0xfffffff008687b00` stores `w24` as a byte at
  `client+8464` (`0x2110`).

The initial overlapping profile yielded `w24 = 1`, which is why panic 1/2 wrote
the value `1`. `HEVC_MainStill_4_0` yields `w24 = 0`. The write value is thus a
small constant in 0..15, not arbitrary and not always 1. A profile-varying
`w24` is one axis still to explore for field control, but any nonzero value
also fills every preceding byte in the loop-1 range.

### 26.2 Loop 2 is an unrolled two-entry SPS fill

`AVE_PSGen::Init` executes a second fill immediately after loop 1 at
`0xfffffff008687a50..0xfffffff008687a98`:

- Entry 0 base is `client+25128` (`client+0x6228`, first 7284-byte SPS entry).
  Its count is `[entry0+8] = client+0x6230`; it writes `count+1` dwords of
  `w24` starting at `entry0+508` (`client+0x6424`).
- Entry 1 base is `client+32412` (`client+0x7e9c`, second 7284-byte SPS entry).
  Its count is `[entry1+8] = client+0x7ea4`; it writes `count+1` dwords of
  `w24` starting at `entry1+508` (`client+0x8098`).
- Loop 2 is unrolled into two blocks with stride 7284 (`0x1c74`). Entry 0
  always runs. At `0xfffffff008687a9c`, `tbnz w11, #0` branches back for entry
  1 only when the loop-1 count `w11 = N` is odd; after entry 0 the code sets
  `w14 = 0`, and entry 1's loop resets `w11` to 0, so the sequence runs at most
  once per entry.
- Sequence after both entries: `mov w9,#8464; add x8,x8,x9; strb w24,[x8]`
  (`client+8464`).

Loop-1 overwrites the counts used by loop 2 at these exact thresholds:

- `N >= 1775`: loop-1 index 1774 lands at `client+0x6230` (entry0+8).
- `N >= 3596`: loop-1 index 3595 lands at `client+0x7ea4` (entry1+8).
- Loop-2 entry 0's own `count+1` dwords reach `entry1+8` when its count is
  `>= 1696` (`client+0x7ea4 - client+0x6424 = 0x1a80 = 1696` dwords).
- For `N = 1775..3595`, loop 1 has already set entry0's count to `w24`, while
  entry1's count is still the user settings value from
  `pSettings+24516`; loop 2 writes `w24` for entry 1 only when `N` is odd.
  For `N >= 3596`, loop 1 has overwritten entry1's count with `w24` too.

### 26.3 Client copy layout and loop-1 boundaries (27.0.1)

`AVE_Client_Verify` copies the user settings blob into the client:

| Source `pInfo` | Destination `client` | Size / meaning |
|---|---|---|
| `+0..1471` | `+6976..8447` | first copied region |
| `+1472..5279` | `+3160..6967` | second copied region |
| `+5280..5555` | `+8448..8723` | third copied region |
| `+5556..6263` | `+8724..9431` | fourth copied region |
| `+6264..17223` | `+14168..25127` (`0x3758..0x6227`) | 10,960-byte VPS-like blob |
| `+17224..31791` | `+25128..39695` (`0x6228..0x9b0f`) | two 7,284-byte SPS entries |
| `+31792..48943` | `+39696..56847` (`0x9b10..0xde0f`) | two 8,576-byte blobs |
| `+48944..51959` | `+56848..59863` (`0xde10..0xe9d7`) | 3,016-byte blob |
| `+51960..75983` | `+59864..83887` (`0xe9d8..0x147af`) | 24,024-byte blob |
| — | `+83888..83911` (`0x147b0..0x147c7`) | three 8-byte surface-pool slots |

`client+0x4678` (18,040) is inside the VPS-like blob (`pInfo+10136`). Loop 1
writes `N` dwords from there:

| `N` | First new field reached |
|---|---|
| 1,775 | `entry0+8` (`client+0x6230`) |
| 3,596 | `entry1+8` (`client+0x7ea4`) |
| 5,415 | first 8,576-byte blob (`client+0x9b10`) |
| 7,559 | second 8,576-byte blob (`client+0xbc90`) |
| 9,703 | 3,016-byte blob (`client+0xde10`) |
| 10,457 | 24,024-byte blob (`client+0xe9d8`) |
| 16,463 | surface-pool slot 0 low dword (`client+0x147b0`) |
| 20,066 | last dword inside mapped client region (`client+0x17ffc`) |
| 20,067 | first unmapped address (`client+0x18000`) — panic 3 |

The allocation request is `0x147c8` with flags `0x04000180`
(`KMEM_ZERO|KMEM_KOBJECT|KMEM_KASAN_GUARD`); the sizeclass is `0x20000` with 8
slots/chunk, `KMEM_NUM_GUARDS=2`, `KMEM_NUM_QUARANTINE=2`, stride `0x20000`.
Panic 3 proves the accessible mapping ends at `client+0x18000`; the exact
`kmem_alloc_guard_internal` guard-page accounting is still noted as pending
validation.

### 26.4 Panic 3 (`N=20067`) and loop-1 boundary

Extracted receipt: `notes/ave_panics/panic3-2026-12-18-205733.panicString.txt`
(7,246 bytes, SHA-256
`8cea686b2bd780095aab7d77a24c9b0c40c1112c59d80614d28faa31edd86405`).

- CPU 3, pid 527 `videocodecd`, boot session
  `<BOOT_SESSION_UUID>`, KASLR slide `0x318bc000`.
- Runtime PC `0xfffffff039f43a3c` - slide = static `0xfffffff008687a3c`
  (`str w24, [x10, x9, lsl #2]` at loop 1), ESR `0x96000047`, FAR
  `0xffffffea97978000`.
- Registers: `x8 = x27 = 0xffffffea97960000` (client base),
  `x10 = 0xffffffea97964678 = client+0x4678`, `x9 = w11 = 0x4e62` (20,066),
  `x12 = 0x4e61` (20,065). FAR = `client+0x18000`; with `N = 20067` the loop
  tries to store index 20,066 and faults on the first unmapped dword.
- `N = 20066` would be the last in-mapping index (`client+0x17ffc`) and has not
  been run.

### 26.5 Live receipt update (HEVC_MainStill_4_0, `w24=0`)

With the `run ave <n> <profile>` control path added in v0.2.2:

- `ave(8)`, `ave(9)`, `ave(1775)`, `ave(3595)`, `ave(3596)` with
  `HEVC_MainStill_4_0` all returned encode status 0 / complete status 0 with
  no panic. These exercise loop 1 across entry0+8 (`N>=1775`) and entry1+8
  (`N>=3596`), and loop 2's odd-`N` entry 1 path.
- The initial trigger profile (`w24=1`) panicked twice at `N=16463` (panic 1/2);
  `N=16463` with `HEVC_MainStill_4_0` (`w24=0`) remains **untested**. Since the
  surface-pool slots are NULL at `PSGen::Init` time, zeroing slot 0 with
  `w24=0` should be idempotent, but this needs a live test rather than
  assumption.
- Higher `N` thresholds that first overwrite the copied 8,576 / 3,016 / 24,024
  byte blobs (`5415`, `7559`, `9703`, `10457`) have not been tested yet with
  `w24=0`.

### 26.6 27.2 added validation (consolidated list)

`AVE_HEVC_CheckInfo` (27.2 `0xfffffff00860e114`, 27.0.1
`0xfffffff0085dc4c0`) gained:

- `[pInfo+100]` in `1..2`, `[pInfo+104]` in `1..2` (`pInfo+104` = `client+7080`
  in 27.0.1, the SPS/8,576-object allocation loop count);
- `[pInfo+1272] == 1`; `[pInfo+1296]` in `1..7`; `[pInfo+1896] < 8`;
  `[pInfo+5244] < 3`;
- `[pInfo+6280] <= 6` (27.0.1 `pInfo+6272` = `client+14176`, loop-1 count);
- `[pInfo+10232] <= 15`; `[pInfo+11280] <= 16`; `[pInfo+10228] < 63`;
  byte `[pInfo+12992] < 65`; byte `[pInfo+17095] <= 1`;
- `[pInfo+73728] <= 64`; sum of words at `pInfo+75564` `< 17`;
- SPS entries (27.2 base `pInfo+17232`; 27.0.1 `pInfo+17224`, stride 7284):
  `[entry+8] <= 6`, helper check on `[entry+448]`, `[entry+452] == 0`,
  `[entry+500] < 13`, `[entry+6956] <= 16`;
- 8,576-byte blobs (27.2 base `pInfo+31800`; 27.0.1 `pInfo+31792`):
  `[blob+12] == 0`, `[blob+104] <= 256`, `[blob+108] <= 256`,
  `[blob+8508] <= 5`.

27.2 also adds `AVE_HEVC_CheckVPSExtBounds` (called at 27.2
`0xfffffff00860ef08`; VPS base `pInfo+6272`): `[VPS+4] < 64`,
`VPS+3960+byte[VPS+6720]+1` and related layer limits `< 65`,
`byte[VPS+10821]` sums `<= 64`, entries at `VPS+6139` `< 64`, and nonzero rows
of `byte[VPS+6720]` summing `< 65`. Separate 27.2 helpers
`AVE_Client_CheckGGMInfo`, `AVE_Client_CheckMCTFInfo`, and
`AVE_Client_CheckLRMEInfo` were added, and `AVE_Client_CheckDMVInfo` plus
`AVE_HEVC_CheckInfo` were expanded. 27.2 `AVE_PSGen::Init`
(`0xfffffff0086bc838`) uses `[client+14184]` and destination `client+18048`
(+8 shift).

27.2-checked fields fall inside the loop-1 overwrite window at client offsets
that are first reached at `N >= 24` (`client+0x46D4`), `N >= 25`
(`client+0x46D8`), `N >= 287` (`client+0x4AF0`), `N >= 715` (`client+0x51A0`),
byte `client+0x61AB` at `N >= 1741`, SPS entry fields at `N >= 1885..3512`,
and the 8,576-byte blob fields later. Confirming which 27.2 check corresponds
to which 27.0.1 client offset and locating the actual consuming instruction in
each case is the current active analysis task.

### 26.7 Build receipts and current open questions

- `build/0x1Break-0.2.2.ipa`: 111,899 bytes, build 5, version 0.2.2,
  SHA-256 `ee0dc3f8239302561a5b0d1e51d406f2d8e7607d0badcf9f7a32ffd3d7e7325c`.
  Single red `Run AVE (N=16463)` button, larger log view; obsolete race
  buttons/dead tap handlers removed; normal launch never triggers; explicit
  `--ave-autorun` / `OX1BREAK_AVE_AUTORUN=1` opt-in retained. Installed and
  verified in place: `info` reports `version=0.2.2`, `busy=0`, `running=-`,
  `log_size=332`.
- `build/0x1Break-0.2.1.ipa`: 115,936 bytes, build 4, version 0.2.1,
  SHA-256 `dee904eb2e594415f41b4889ed3d8d8f3c18d085c76704a987b45bcb0c3bf218`.
  Still had the legacy nine race buttons plus the opt-in AVE probe.
- `build/0x1Break-0.2.ipa`: 113,748 bytes, version 0.2/build 2, SHA-256
  `a3b00712ffd8593860c47f5d15d2ca680fb35f4cae970b699f54dda7a7b188e2`
  (published v0.2 asset restored from HEAD and not modified).
- GitHub Releases/tags remain deleted; do not restore them.

Open questions / next steps:

1. Trace the 27.0.1 consumers of the 27.2-checked fields: `client+0x46D4`,
   `client+0x46D8`, `client+0x4AF0`, `client+0x51A0`, byte `client+0x61AB`,
   the 27.0.1 clients of `pInfo+1272`/`+1296`/`+1896`/`+5244`, and the
   `pInfo+73728`/`+75564` fields (which land in the 24,024-byte blob region).
2. Decode the 8,576-byte object layout/consumers and the SPS-entry fields
   (`+448`, `+452`, `+500`, `+6956`) outside `Write_seq_parameter_set_rbsp`.
3. Determine user-space controllability (VideoToolbox / VideoEncoder) of
   `pSettings+24516` (entry1+8 SPS id/count) and whether loop2 entry1 can be
   made to spill beyond its 7,284-byte entry, plus what sets `w24` beyond 0/1.
4. Use the 27.2.1 VideoEncoder user-space binary as a proxy for property
   setters and live readback probes; the 27.0.1 user-space binary is not
   available locally.
5. No arbitrary kernel read/write, controlled pointer/value, KASLR/CASLR leak,
   or SPTM bypass exists yet. SPTM-bypass research is tracked separately in
   `sptm/` (untracked in this repo as of this commit).

## 27. 27.0.1 ConfigDLB → ConfigEUMap → TuneParam skip path; panic 4

This section records offline disassembly verified against the decoded
27.0.1 (24A446) kernelcache and a fourth device panic receipt. It supersedes
the parity speculation in §26.2: `AVE_PSGen::Init` always executes both
loop-2 entries, and loop 1 always runs `w11 + 1` stores (zero-extended 32-bit
count, `b.lo`).

### 27.1 Panic 4 (`HEVC_Main_5_1`, `N=16463`)

Receipt: `notes/ave_panics/panic4-2026-12-18-225215.panicString.txt`
(7,481 bytes). Timestamp 2026-12-18 22:52:15 +0100, KASLR slide
`0x47fec000`, panic task `videocodecd`. The loop-1 fill overwrote the
surface-pool slot-0 pointer at `client+83888` (`client+0x147b0`) with
`(uint64)(uint32)w24`; with `HEVC_Main_5_1`, `w24=1`, so the pointer became
`0x1`. During teardown, `AVE_Client_ConfigSurfacePool+0x7a4`
(`0xfffffff0085df730`) called `Uninit(this=1)`, which dereferenced
`this+0x58`, giving FAR `0x59`, `x19=1`, `x21=1`. Backtrace:
`0x8579428 ← 0x85df730 ← 0x85e29cc (Client_Uninit+0x404) ← 0x85e36d0
(Client_Destroy+0xa0) ← 0x8728dd8 (AppleAVE2UserClient::Destroy+0x190) ←
0x87218f0 (IO_Close+0x654)`. This proves the loop-1 overwrite reaches live
kernel pointers and that a nonzero `w24` converts a NULL pool pointer into a
small non-canonical pointer used by teardown.

### 27.2 `AVE_Client_ConfigDLB` (27.0.1 `0xfffffff0085dec4c`)

Decoded at `/tmp/opencode/configdlb_2701.asm` and
`/tmp/opencode/configdlb_unit_2701.asm`:

- Pipeline type 2 with `[client+8032] != 0`: four units at `client+736`,
  type 1 unit at `client+1096`, count `[client+728]=4`.
- Pipeline type 2 with `[client+8032] == 0`: two units, types 9 then 1,
  type 1 unit at `client+856`, count=2.
- Pipeline type 3: two units, types 1 then 10, type 1 unit at `client+736`,
  count=2.
- Per unit `i`: `x1 = [client+48] + 80 + 48*i` (cfg1), `x2 =
  client+8888 + 48*i` (cfg2). The type-1 unit calls
  `ConfigDLB(client,x1,x2,unit)` and then `TuneParam(client,[unit+20],
  [unit+24])`.
- `ConfigDLB` (`0xfffffff00870a0d4`) calls
  `AVE_Work_Enc_ConfigEUMap(client,[client+56],cfg1,cfg2,unit)`.

### 27.3 `ConfigEUMap` and the TuneParam clamp bypass

`AVE_Work_Enc_ConfigEUMap` (`0xfffffff008709fbc..0xfffffff00870a0d0`) is fully
decoded:

- The second argument is the kernel-populated `AVE_DevInfo *` at
  `[client+56]`; its getter (`0xfffffff00871f85c`) returns `[DevInfo+28]`.
- `w21 = cfg1+4` if nonzero, else `cfg2+4`.
- `w8 = cfg1+12` if nonzero, else `cfg2+12`; if `w8 == 0`, fallback to
  cfg1+8 / cfg2+8 with `w22=1`; otherwise `w8 = min_signed(w8,
  DevInfo+28)` and `w22=0`.
- If `w21 >= 0`, stores `unit+20=w21` and (when `w8 >= 1`) stores `unit+24=w8`
  and calls `CalcEUNumInSequential(w21)`, returning with `unit+28` set. If
  `w21 < 0`, stores `unit+20=0`, `unit+24=w8`.
- `AVE_DevInfo::Init` (`0xfffffff00871f458`) sets `DevInfo+28` to
  `popcount(feature bitmask)`. `AVE_RetrieveDevInfo` returns `-1008` when the
  feature mask and popcount are both zero, so any successful real-boot init
  guarantees `DevInfo+28 >= 1`.

Exact bypass condition verified: cfg1 is the static table at
`0xfffffff00b3fe188` whose entries default to `{+0=1,+4=0,+8=0,+12=0}` (boot
arguments do not alter them). Choose the pInfo-controlled cfg2 entry with
`cfg2+4=0`, `cfg2+12=1` (and cfg1+4=cfg1+12=0). Then ConfigEUMap sets
`unit+20=0`, `unit+24=1`. `AVE_Work_Enc_ConfigDLB` calls `TuneParam` with
`arg1=0`, `arg2=1`. At `0xfffffff008707d10`, `TuneParam` sees `arg1==0` and
`arg2<2`, jumps to `0xfffffff008707e6c`, then to `0xfffffff0087082f4`,
skipping the clamp at `0xfffffff008707ec4` and all setup stores. If
`arg1=0` and `arg2>=2`, the clamp at `[client+8292]` still runs.

The skip path (`0xfffffff0087082f4..0xfffffff0087083ec`):

1. Calls `DecideQPModFeature`, stores its result at `[client+8324]`.
2. Optionally, if `[client+620] == 2` (key-frame check), may write bytes at
   `client+11822` or `x25+2150`.
3. Tests byte `client+6977` (`pInfo+1`) bit 3 for SearchRange validation;
   bit 10 of `[client+7992]` sets bit 4.
4. Returns `w21=0` unless the SearchRange path returns nonzero. Setting
   `pInfo+1` bit 3 = 0 avoids even that validation.

`DecideQPModFeature` (`0xfffffff0087083f0..0xfffffff008708534`) reads
`[client+8324]`, `[client+624]`, `[client+8036]`, transforms bit flags, logs,
and returns; it has no failure path. Thus the ConfigEUMap-conditioned
TuneParam skip path succeeds without writing `[client+8292]`,
`[client+14176]`, or either SPS loop count.

### 27.4 Prepare/Start call order (27.0.1)

- `AVE_Client_Prepare` (`0xfffffff0085e424c`): `Verify` → `ConfigPipeline`
  (`0xfffffff0085deadc`) → `ConfigDLB` at `0xfffffff0085e4658` → FPS updates →
  `AVE_Client_Config` (`0xfffffff0085df98c`) → `CalcSurfaceInfo` →
  `CreateSurfaces` → `ConfigSurfacePool` at `0xfffffff0085e4b68`.
- `AVE_Client_Start` (`0xfffffff0085e4c88`): `InitUCInfoPool`,
  `CopyUCInfoFromEx`, `KeyFrame::Init`, `ConfigPipeline`, `ConfigDLB` at
  `0xfffffff0085e557c`, FPS, InitUC path (`0xfffffff008730b84`),
  `AVE_Client_Config`, `CalcSurfaceInfo`, `ProcessCmd`, `DLB::Remap`,
  `CreateSurfaces`, `DARTMapSurfaces`, `UpdateOutputBuf`,
  `AVE_Pipeline::InitComponents` (`0xfffffff0086f9100`) at
  `0xfffffff0085e5e00`, then `ConfigSurfacePool` at `0xfffffff0085e5eec`,
  analytics, Destroy, etc.
- `AVE_MD_SVE::InitComponents` (`0xfffffff0086e314c`) calls `PSGen::Init`
  at `0xfffffff0086e33dc`. `AVE_Pipeline::InitComponents` is called from
  Start at `0xfffffff0085e5e00`; the direct static call search has not yet
  located the bridge from `AVE_Pipeline::InitComponents` to
  `AVE_MD_SVE::InitComponents` (it may be indirect through vtable/component
  startup).

### 27.5 Negative-`w24` path and remaining obstacles

- `CalcRefNum_Ext` (`0xfffffff008708538..0xfffffff00870887c`): Usage `0/20/37`
  add `[client+8312]` when signed `[client+8292] > 1` (negative allowed);
  final clamp is only `min_signed(w0,15)`.
- `AVE_Work_Enc_CalcRefNum` (`0xfffffff00870887c`): special case when
  `[client+8828]==1 && ([client+9200]&1) && [client+9204]!=0` returns
  `[client+9204]-1`; otherwise Ext. It clamps only the upper bound with
  `min_signed(w0,16)`, preserving negative values.
- Hence negative `w24` is possible only through the Usage `0/20/37` add path
  with `[client+8292] > 1` and negative `[client+8312]` (`pInfo+1336`), or by
  bypassing the `pInfo+1316` clamp and setting those fields. The skip path
  must be the last writer of `[client+8292]` and must not alter it.
- `AVE_Client_CheckInfo` / CheckCommonInfo constraints verified:
  `pInfo+1264` unsigned `< 4`; `pInfo+1336` signed `< 15` (negative allowed,
  no lower bound found); `pInfo+5660 == 1` for the special case;
  `pInfo+6032` bit 0 set requires `pInfo+6036` in `2..17`; no check was found
  for `pInfo+1316`.

### 27.6 `AVE_Pipeline::InitComponents` — initial decode

`0xfffffff0086f9100` is a short dispatcher: it initializes a logging/IPC
context, retrieves `AVE_DevInfo` (`0xfffffff00870cc4c`), then walks a component
list/table stored in the pipeline object (`x19`) and calls per-component init
routines. Direct calls to `AVE_MD_SVE::InitComponents` (`0xfffffff0086e314c`)
are not present as an immediate `bl` in the code, consistent with a vtable or
component descriptor callback. This is the next active decode target.

### 27.7 Kernelcache mapping reference

For the decoded 27.0.1 kernelcache
(`inputs/27.0.1_24A446.kernelcache.decoded`), with `base =
0xfffffff007004000`, file offset = vaddr - base. Segment table: `__TEXT`
`0xfffffff007004000` size `0x8000`; `__PRELINK_TEXT` `0xfffffff00700c000` size
`0xcd4000`; `__DATA_CONST` `0xfffffff007ce0000` size `0x5d0000`;
`__TEXT_EXEC` `0xfffffff0082fc000` size `0x2d30000`; `__DATA`
`0xfffffff00b284000` size `0x264000`. Read-only tables at
`0xfffffff0072d6540`/`0xfffffff0072d6550` hold `{2,3}` and `{0,1}`
(popcount bit-shift schedule).

## 28. Corrections from 2026-12-19 late static + live analysis

### 28.1 Negative-`w24` path is gated off by `TuneParam`

`AVE_Work_Enc_TuneParam` at `0xfffffff008707ec4..0x707ed4` loads
`[client+8292]` and, if `>= 2`, writes `1` back before `CalcRefNum_Ext` runs.
The add path in `CalcRefNum_Ext` (`0xfffffff008708808`) requires
`[client+8292] > 1`, so the negative-`w24` hypothesis in §27.5 is unreachable
in the normal start path unless a caller skips `TuneParam`. Superseded.

### 28.2 Exact loop bound and copy boundary

`PSGen::Init` loop-1 (`0xfffffff008687a28..0x876a4c`) compares the counter
*after* the store (`x12 = -1`, then increment then `cmp`/`b.lo`), so with
`N = [client+14176]` it performs `N+1` stores of `w24` at
`client+0x4678 + 4*i`, `i = 0..N`. `TuneParam` writes `[client+14176] =
[client+3576] - 1` (`0x87081ec`); `[client+3576]` is the user
`NumberOfTemporalLayers` in these runs, so the loop performs `NTL` stores.

`AVE_Client_Verify` HEVC copies (`0x85de9ac`):
`client+14168 ← pInfo+6264` (10960),
`client+25128 ← pInfo+17224` (14568),
`client+39696 ← pInfo+31792` (17152),
`client+56848 ← pInfo+48944` (3016),
`client+59864 ← pInfo+51960` (24024). The last copy ends at
`client+83888 = client+0x147b0`, exactly the first of three
`AVE_SurfacePool *` slots (`0x147b0`, `0x147b8`, `0x147c0`) used by
`AVE_Client_ConfigSurfacePool` (`0x85df058` base `client+0x14000`, offsets
`1968/1976/1984`) and `AVE_CHM_FreeDataInfo_FwBuf` (`0x85c148c`).

Therefore `NTL = 16463` (`N = 16462`, last index `16462`) writes one dword past
the user-blob copy onto `client+0x147b0`; `NTL = 16462` stops at `0x147ac` and
is memory-safe. `w24` is `min(CalcRefNum, MaxDpb-1)`, so `w24 ∈ 0..16`.

### 28.3 Live zero-fill confirmation

`NumberofTemporalLayers=16463` with `HEVC_MainStill_4_0`:
- `NumberOfFrames=17` fails `SetRefFrames` because max DPB is 1 (log shows
  `m_MaxDpbSizeForThisProfileAndLevel (1)`), before `PSGen::Init`.
- `NumberOfFrames=2` passes InitRC (refs=1 ≤ DPB 1), reaches `PSGen::Init`;
  syslog shows `AVE_PSGen::Init:273 failed to generate VPS -1001`, consistent
  with loop-1 zeroing the parameter-set blob; no panic, device stayed alive.
- `w24 = min(1, 1-1) = 0`, so slot 0 at `0x147b0` was zeroed (NULL) and
  teardown did not dereference `0xf`.

Receipts: `work/live_test_20261219/pm_usage1_ntl16463_mainstill*`.
Live test confirms the `NULL` slot cannot be turned into a crash by itself;
the useful primitive remains the 0..16 fill up to/crossing `0x147b0`.
