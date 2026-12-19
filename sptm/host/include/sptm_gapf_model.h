#ifndef SPTM_GAPF_MODEL_H
#define SPTM_GAPF_MODEL_H

#include <stdint.h>

#include "sptm_fill.h"
#include "sptm_krw.h"
#include "sptm_status.h"

#ifdef __cplusplus
extern "C" {
#endif

/*
 * Host-side static-semantics model of the T8110 DART unganged GAPF clock
 * protection counter.  This is NOT a kernel driver and NOT a live exploit.
 *
 * Proven static anchors (D84AP, SPTM images, un-slid static VAs):
 *   27.0.1:
 *     enable  0xfffffff0270c5d34..0xfffffff0270c7334 (1408 insns)
 *     disable 0xfffffff0270c7620..0xfffffff0270c80c4  (681 insns)
 *     per-state lock byte at state+0xbf7, CASAB/CASLB (e.g. 0xfffffff0270c5da4,
 *     0xfffffff0270c6c5c).  No per-entry lock.
 *     map global slot 0xfffffff027101380 (runtime heap pointer; zero in file)
 *     map index byte state+0xc16 (ldrb), stride 0x10
 *     entry+0xc u16 max/share count; entry+0xe u16 active count
 *     enable: ldrh old(active); add 1; strh new; ldrh max; cmp max,new;
 *             branch to panic if max < new (store happens before check)
 *     disable: ldrh old; sub 1; strh new (no zero check; u16 wrap)
 *   27.2.1:
 *     enable  0xfffffff0270c68f8..0xfffffff0270c8078 (1504 insns)
 *     disable 0xfffffff0270c8364..0xfffffff0270c8fc4  (792 insns)
 *     map stride 0x18; per-entry lock byte entry+0x10; state lock retained.
 *     enable acquires entry lock CASAB 0xfffffff0270c6c34; CAS failure goes
 *     to violation path 0xfffffff0270c8004 reporting class 6 index 40
 *     (w0=0x06000028, VIOLATION_T8110_DART_UNGANG_GAPF_RACE) via
 *     0xfffffff0270f59ac.  Under lock it loads old=entry+0xe and limit=entry+0xc
 *     at 0xfffffff0270c6c5c/6c60, checks old >= limit and branches to the
 *     noreturn inconsistency reporter at 0xfffffff0270c7eb4 (0x6c68) before
 *     storing; otherwise stores old+1 at 0xfffffff0270c6c70 and releases the
 *     entry lock with CASLB at 0xfffffff0270c6cb4.  It also re-checks the
 *     state+0xc10 gate bit after taking the entry lock (0x6c40..6c44); a
 *     cleared bit branches to the noreturn configuration-inconsistency log
 *     at 0xfffffff0270c7e90.  Disable entry lock CASAB at
 *     0xfffffff0270c890c; after the lock it re-checks the state+0xc10 bit
 *     (0x8918..891c -> noreturn log at 0x8e54), loads entry+0xe at 0x8930,
 *     branches to the noreturn counter-inconsistency log at 0x8e78 when it
 *     is zero (0x8934), else stores old-1 at 0x8938..893c and releases the
 *     entry lock at 0x8a6c.
 *   Gate/config bit modeled from state+0xc10 bit 0:
 *     27.0.1 branch skips map counter update when clear (0x6030 in enable;
 *     0x7b88 in disable).  27.2.1 the first gate check before the entry lock
 *     (0x6bf0 enable, 0x88c8 disable) skips map counter update when clear.
 *     A clear bit observed only on the post-entry-lock re-check is an
 *     inconsistency and terminates via the noreturn reporter; the model
 *     surfaces it as SPTM_ERR_PANIC with config_inconsistency set.
 *
 * Noreturn note: the SPTM reporter wrappers at 0xfffffff0270f47b4 (27.0.1),
 * 0xfffffff0270f596c (logging) and 0xfffffff0270f59ac (violation dispatch)
 * end in calls to noreturn handlers (there is no return path in the
 * disassembly).  The host model is not an SPTM panic emulator: it returns
 * SPTM_ERR_PANIC / SPTM_ERR_VIOLATION to the caller so tests remain
 * deterministic, and releases its simulated locks on the way out.  Real
 * SPTM would terminate the path instead of releasing locks.  Runtime
 * return/panic handling and exploitability remain unproven.
 */

typedef enum sptm_profile {
    SPTM_PROFILE_2701 = 1,
    SPTM_PROFILE_2721 = 2
} sptm_profile;

#define SPTM_GAPF_STATE_LOCK_OFF        0xbf7u
#define SPTM_GAPF_STATE_CONFIG_GATE_OFF 0xc10u
#define SPTM_GAPF_STATE_MAP_INDEX_OFF   0xc16u
#define SPTM_GAPF_ENTRY_LIMIT_OFF       0x0cu
#define SPTM_GAPF_ENTRY_ACTIVE_OFF      0x0eu
#define SPTM_GAPF_ENTRY_LOCK_OFF        0x10u
#define SPTM_GAPF_STRIDE_2701           0x10u
#define SPTM_GAPF_STRIDE_2721           0x18u
#define SPTM_GAPF_STATE_CONFIG_GATE_BIT 0x01u

/* Static SPTM-image VA of the global pointer slot; runtime address needs slide. */
#define SPTM_GAPF_MAP_SLOT_STATIC_VA    0xfffffff027101380ULL

#define SPTM_GAPF_VIOLATION_CLASS            6u
#define SPTM_GAPF_VIOLATION_INDEX_2721       40u
#define SPTM_GAPF_VIOLATION_CODE_2721        0x06000028u
#define SPTM_GAPF_VIOLATION_NAME_2721        "VIOLATION_T8110_DART_UNGANG_GAPF_RACE"

/*
 * Exact FILL derivation strings.  All runtime live values are unknown from
 * static analysis; these strings are intentionally explicit so callers must
 * obtain and validate the value before running an operation.  See
 * docs/fill.md for the full project-wide table.
 */
#define SPTM_FILL_DERIV_MAP_SLOT_VA \
    "FILL: runtime SPTM address of the global map pointer slot whose " \
    "un-slid VA is 0xfffffff027101380; derive as 0xfffffff027101380 + " \
    "validated SPTM load slide (needs a future SPTM KASLR/base disclosure); " \
    "must be 8-byte aligned and nonzero. The pointer value stored there is " \
    "a runtime heap address and must never be assumed from the file (file " \
    "bytes are zero)."

#define SPTM_FILL_DERIV_STATE_VA \
    "FILL: runtime SPTM VA of the target struct t8110dart_state object; " \
    "derive from the validated AppleT8110DART instance->state pointer or " \
    "equivalent kernel object graph after a live KASLR/object-address " \
    "disclosure; must be 8-byte aligned and nonzero. Do not guess or reuse " \
    "static image addresses."

#define SPTM_FILL_DERIV_S3_C8 \
    "FILL: nonzero value returned by `mrs x8, s3_6_c15_c8_0` on the SPTM CPU; " \
    "static code traps when zero (27.2.1 enable 0xfffffff0270c6940/6944, " \
    "27.0.1 enable 0xfffffff0270c5d7c/5d80); runtime per-CPU value unknown; " \
    "must be obtained on-device."

#define SPTM_FILL_DERIV_S3_C11_BYTE \
    "FILL: byte loaded from `(mrs x8, s3_6_c15_c11_1) + 0x14b8` on the SPTM " \
    "CPU (27.2.1 enable 0xfffffff0270c6948..6958; 27.0.1 enable " \
    "0xfffffff0270c5d84..5d94); value is 0..255; token byte is " \
    "(1 | (byte << 1)) & 0xff. Runtime per-CPU value unknown; obtain on-device."

typedef struct sptm_gapf_config {
    sptm_profile profile;
    sptm_krw_ops krw;
    int allow_synthetic_fixtures; /* 0 in production mode; tests set 1 */
    sptm_fill_u64 map_slot_va;    /* FILL: SPTM global 0xfffffff027101380 + slide */
} sptm_gapf_config;

typedef struct sptm_gapf_state {
    const char *label;             /* optional diagnostic label */
    sptm_fill_u64 state_va;        /* FILL: runtime SPTM state pointer */
    sptm_fill_u64 s3_6_c15_c8_0;   /* FILL: CPU-private nonzero value */
    sptm_fill_u64 s3_6_c15_c11_1_byte; /* FILL: CPU-private byte 0..255 */
} sptm_gapf_state;

typedef enum sptm_hook_phase {
    SPTM_HOOK_AFTER_STATE_LOCK_ACQUIRE = 1,
    SPTM_HOOK_AFTER_ENTRY_LOCK_ACQUIRE = 2,
    SPTM_HOOK_AFTER_COUNT_LOAD = 3,
    SPTM_HOOK_AFTER_COUNT_STORE = 4,
    SPTM_HOOK_BEFORE_STATE_LOCK_RELEASE = 5,
    SPTM_HOOK_AFTER_ENTRY_LOCK_RELEASE = 6
} sptm_hook_phase;

typedef struct sptm_model sptm_model;

/*
 * Cooperative interleaving hook.  It is called synchronously at the named
 * static instruction boundary.  The callback may re-enter the model for a
 * second state/CPU; hooks are suppressed while inside a hook invocation to
 * keep schedules deterministic.  This is not real concurrency, it is a
 * deterministic scheduler probe for the observed instruction sequence.
 */
typedef sptm_status (*sptm_model_hook_fn)(sptm_model *model,
                                          sptm_hook_phase phase,
                                          void *user);

typedef struct sptm_gapf_op_result {
    int counter_updated;
    int gate_skipped;
    int config_inconsistency;
    int violation_reported;
    int underflow_occurred;
    int state_lock_busy;
    uint16_t old_active;
    uint16_t new_active;
    uint16_t limit;
} sptm_gapf_op_result;

struct sptm_model {
    sptm_gapf_config cfg;
    sptm_model_hook_fn hook;
    void *hook_user;
    unsigned hook_depth;

    /* Last reported violation / panic / diagnostic summarized for tests. */
    uint64_t last_violation_code;
    unsigned last_violation_class;
    unsigned last_violation_index;
    const char *last_violation_name;
    int violation_count;
    int panic_count;
    int config_skip_count;
    int config_inconsistency_count;
    int state_lock_busy_count;
    int counter_zero_count;
    int lock_mismatch_count;
    int underflow_count;
};

void sptm_gapf_config_init(sptm_gapf_config *cfg, sptm_profile profile);
void sptm_gapf_state_init(sptm_gapf_state *state, const char *label);
void sptm_gapf_model_set_hook(sptm_model *model, sptm_model_hook_fn hook,
                              void *user);
void sptm_gapf_model_clear_stats(sptm_model *model);

/*
 * Initialize the host model.  This only stores the config; FILL validation
 * happens at operation entry, before any krw callback is invoked.  Returns
 * SPTM_ERR_INVALID for a bad profile or missing krw read/write function
 * pointers.
 */
sptm_status sptm_gapf_model_init(sptm_model *model, const sptm_gapf_config *cfg);

/*
 * Execute the modeled GAPF enable/disable paths for one state/CPU token.
 * `result` may be NULL.  Results:
 *   SPTM_OK                 counter updated, or gate-skip path completed.
 *   SPTM_ERR_PANIC          noreturn inconsistency/panic branch reached:
 *                          27.0.1 enable when limit < old+1 (the store has
 *                          already happened); 27.2.1 enable when
 *                          old >= limit before storing, or post-entry-lock
 *                          state+0xc10 gate clear.
 *   SPTM_ERR_VIOLATION      27.2.1 per-entry CAS failure (class 6 index 40).
 *   SPTM_ERR_COUNTER_ZERO   27.2.1 disable observed active count == 0; this
 *                          corresponds to the noreturn 0x8e78 log path and
 *                          also increments panic_count/counter_zero_count.
 *   SPTM_ERR_LOCK_BUSY      per-state or per-entry lock CAS observed nonzero.
 *   SPTM_ERR_LOCK_MISMATCH  modeled release comparison saw a different token.
 *   SPTM_ERR_FILL_*         required FILL unset/invalid/synthetic-disallowed.
 *   SPTM_ERR_*              propagated backend/validation errors; locks are
 *                           released whenever they were acquired by this call
 *                           (an abstraction: real noreturn branches do not
 *                           return to an unlock site).
 */
sptm_status sptm_gapf_enable(sptm_model *model, const sptm_gapf_state *state,
                             sptm_gapf_op_result *result);
sptm_status sptm_gapf_disable(sptm_model *model, const sptm_gapf_state *state,
                              sptm_gapf_op_result *result);

uint32_t sptm_gapf_profile_stride(sptm_profile profile);

#ifdef __cplusplus
}
#endif

#endif /* SPTM_GAPF_MODEL_H */
