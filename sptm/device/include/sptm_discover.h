/*
 * sptm_discover.h - derive and bind runtime FILL values from validated reads.
 *
 * Before this layer, an integrator had to hand-derive and hand-bind every
 * runtime value (map pointer, both map indexes, both state
 * gates, the global gate/completion bytes) before sptm_exploit_* would run,
 * and the read-only probe required MAP_PTR/MAP_INDEX to be bound by magic.
 * This layer performs those derivations mechanically:
 *
 *   1. The caller supplies only the two values no read can self-derive from
 *      this skeleton: the SPTM slide and the target (and optionally peer)
 *      state VA.  Absent inputs are reported as blockers and fail closed
 *      with SPTM_FILL_UNSET before any backend read.
 *   2. Everything else is read through the abstract kread64 backend, bound
 *      into a production sptm_fill_config with sptm_fill_set(), and then
 *      cross-checked by the existing sptm_exploit_preflight() snapshot,
 *      which re-reads and re-verifies every bound value.
 *   3. The raw observed values are kept in a plain struct and can be
 *      serialized to deterministic JSON for the host-side falsifier
 *      analyzer (sptm/tools/check_observations.py).
 *
 * Hard boundaries, inherited from the probe/exploit layers:
 *   - Read-only.  Discovery never calls kwrite64 or kcall.  (The preflight
 *     snapshot validates that all three callbacks exist, per
 *     sptm_krw_validate(), but issues only reads.)
 *   - Exact 27.0.1 profile only; anything else is SPTM_UNSUPPORTED.
 *   - No trigger is provided or implied.  A valid snapshot satisfies only
 *     the C1 shared-state precondition of TBP-1; triggerability (C2),
 *     counter anomaly (C3), and protection effect (C4/C5) remain untested.
 *   - On any read/validation failure the output fill config is re-zeroed
 *     (fail closed); the observation keeps the raw values read so far plus
 *     the failing status so the failure is diagnosable, never silently
 *     retried with defaults.
 *
 * Build (from sptm/, alongside the existing device sources):
 *   cc -std=c11 -Wall -Wextra -Werror -pedantic -O2 -Idevice/include \
 *       device/src/sptm_profile.c device/src/sptm_fill.c \
 *       device/src/sptm_krw.c device/src/sptm_probe.c \
 *       device/src/sptm_exploit.c device/src/sptm_discover.c \
 *       device/src/sptm_adapter_0x1break.c \
 *       device/tests/test_sptm_device.c -o /tmp/sptm-device-test
 */
#ifndef SPTM_DISCOVER_H
#define SPTM_DISCOVER_H

#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

#include "sptm_exploit.h"
#include "sptm_fill.h"
#include "sptm_krw.h"
#include "sptm_profile.h"

#ifdef __cplusplus
extern "C" {
#endif

/* Caller-supplied inputs that cannot be derived by reading through the
 * abstract backend.  Each value is meaningful only when its has_* flag is
 * set; a value without the flag is ignored, never treated as zero. */
typedef struct sptm_discover_input {
    bool has_slide;
    uint64_t slide;
    bool has_state_va;
    uint64_t state_va;
    bool has_peer_state_va;
    uint64_t peer_state_va;
} sptm_discover_input;

/* Inputs still missing before discovery can proceed even partially. */
#define SPTM_DISCOVER_BLOCKER_SLIDE UINT32_C(1) << 0
#define SPTM_DISCOVER_BLOCKER_STATE UINT32_C(1) << 1
#define SPTM_DISCOVER_BLOCKER_PEER UINT32_C(1) << 2

/* Raw read-back view of one state object.  Fields are valid only when
 * read_ok is true; entry_va is the computed map entry for this state's
 * index (target and peer entries are equal iff the entry is shared). */
typedef struct sptm_discover_state_view {
    uint64_t state_va;
    uint64_t entry_va;
    uint8_t map_index;  /* state + 0xc16 */
    uint8_t gate;       /* state + 0xc10 */
    uint8_t lifecycle;  /* state + 0xbf8 */
    uint8_t lock;       /* state + 0xbf7 */
    bool read_ok;
} sptm_discover_state_view;

typedef struct sptm_discover_observation {
    const sptm_profile *profile;
    sptm_status_t status;           /* overall observe() result */
    sptm_status_t preflight_status; /* sptm_exploit_preflight() verdict */
    bool preflight_ran;
    bool snapshot_valid;            /* preflight_status == SPTM_OK */
    uint32_t blockers;              /* SPTM_DISCOVER_BLOCKER_* mask */
    uint32_t bound_mask;            /* FILL bits bound into fill_out;
                                     * zero whenever fill_out was cleared */

    uint64_t slide;
    uint64_t map_global_va;
    uint64_t map_ptr;
    uint64_t global_gate_va;
    uint64_t global_completion_va;
    uint8_t global_gate;            /* static offset 0xfd369 */
    uint8_t global_completion;      /* static offset 0xfd379 */
    bool globals_read;

    sptm_discover_state_view target;
    sptm_discover_state_view peer;
    bool shared_entry;              /* peer read and entries are equal */

    uint64_t entry_key;             /* entry + 0x0 */
    uint32_t entry_match;           /* entry + 0x8 */
    uint16_t entry_max;             /* entry + 0xc */
    uint16_t entry_active;          /* entry + 0xe */
    bool entry_read;

    sptm_fill_report fill_report;   /* validation of the bound config */
    sptm_exploit_snapshot snapshot; /* valid only when snapshot_valid */
} sptm_discover_observation;

/* Derive every read-derivable FILL and, when a peer state is supplied and
 * both states resolve to the same entry, run the exploit preflight.
 *
 * Order: profile/op checks -> blocker check (no reads) -> bind slide/state
 * -> read+bind map pointer -> read+bind target index/gate/lifecycle/lock
 * -> read+bind global gate/completion -> read entry fields -> optional
 * peer derivation (indices compared, never assumed) -> fill validation ->
 * preflight.  Returns SPTM_OK when the observation completed, even if the
 * configuration falsifies TBP-1 preconditions (disjoint entry, clear
 * gates): read preflight_status/shared_entry and the raw fields for the
 * verdict.  Operational failures (read faults, invalid values) return
 * their status, zero the output fill config, and keep partial raw reads
 * in *obs.  No backend write or kcall is ever issued. */
sptm_status_t sptm_discover_observe(const sptm_profile *profile,
                                    const sptm_krw_ops *ops,
                                    const sptm_discover_input *input,
                                    sptm_fill_config *fill_out,
                                    sptm_discover_observation *obs);

/* Explicit write-test (opt-in; the only writing entry point in this layer).
 *
 * Exercises the backend write path against the shared entry's active
 * counter on a test device: capture a valid preflight snapshot, require
 * active + 1 <= max, write active+1 with sptm_write16 (read-modify-write
 * of the containing qword; neighboring entry bytes are preserved by the
 * helper), read it back, then always attempt to restore the original
 * value and verify the restore.  This proves a KRW write landed in the
 * SPTM entry and was rolled back; it is NOT a GAPF race, trigger, or
 * protection-effect demonstration (C2-C5 remain separate).
 *
 * Fail-closed behavior: no write is issued unless preflight succeeds and
 * headroom exists (SPTM_RANGE otherwise).  Backend failures after a write
 * trigger a best-effort restore before returning the failure status.
 * Returns SPTM_OK when the write/readback/restore sequence completed;
 * inspect the *_ok flags for the per-step verdicts. */
typedef struct sptm_discover_write_test_result {
    sptm_status_t status;
    bool attempted;          /* a write was issued */
    bool precondition_ok;    /* snapshot valid and active + 1 <= max */
    uint16_t original_active;
    uint16_t written_value;
    uint16_t readback_value;
    uint16_t restored_value;
    bool write_readback_ok;
    bool restored_ok;
} sptm_discover_write_test_result;

sptm_status_t sptm_discover_write_test(const sptm_profile *profile,
                                       const sptm_krw_ops *ops,
                                       const sptm_fill_config *fill,
                                       sptm_discover_write_test_result *out);

/* Deterministic JSON rendering of an observation for host analysis.
 * On success returns SPTM_OK, writes a NUL-terminated document, and sets
 * *out_len to its length excluding the terminator.  Returns
 * SPTM_OVERFLOW (buffer contents unspecified beyond a NUL when cap > 0)
 * when serialized output would not fit. */
sptm_status_t sptm_discover_observation_json(
    const sptm_discover_observation *obs, char *buf, size_t cap,
    size_t *out_len);

#ifdef __cplusplus
}
#endif

#endif /* SPTM_DISCOVER_H */
