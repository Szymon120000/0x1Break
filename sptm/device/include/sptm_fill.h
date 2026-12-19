/*
 * sptm_fill.h - explicit FILL configuration for runtime-unknown values.
 *
 * There are NO defaults for runtime values.  A field is either UNSET, SET, or
 * SYNTHETIC (test-only).  The production probe validates every required field
 * before making any kread64/kwrite64 call; missing or invalid values fail with
 * SPTM_FILL_UNSET / SPTM_INVALID and never become zero.
 *
 * Required read-only FILLs:
 *   SPTM_FILL_SPTM_SLIDE
 *   SPTM_FILL_STATE_VA
 *   SPTM_FILL_MAP_PTR
 *   SPTM_FILL_MAP_INDEX
 *
 * Planned lock-write FILLs (not used by the read-only probe):
 *   SPTM_FILL_S3_6_C15_C8_0_NONCE
 *   SPTM_FILL_S3_6_C15_C11_1_14B8_BYTE
 *
 * Exploit-driver precondition FILLs (not used by the read-only probe):
 *   SPTM_FILL_PEER_STATE_VA
 *   SPTM_FILL_PEER_MAP_INDEX
 *   SPTM_FILL_GLOBAL_GATE_BYTE
 *   SPTM_FILL_GLOBAL_COMPLETION_BYTE
 *   SPTM_FILL_TARGET_STATE_GATE
 *   SPTM_FILL_PEER_STATE_GATE
 *
 * Exact derivation procedures are in sptm_fill_descriptor() and repeated in
 * sptm/device/README.md.
 */
#ifndef SPTM_FILL_H
#define SPTM_FILL_H

#include <stdbool.h>
#include <stdint.h>

#include "sptm_krw.h"

#ifdef __cplusplus
extern "C" {
#endif

typedef enum sptm_fill_id {
    SPTM_FILL_SPTM_SLIDE = 0,
    SPTM_FILL_STATE_VA,
    SPTM_FILL_MAP_PTR,
    SPTM_FILL_MAP_INDEX,
    SPTM_FILL_S3_6_C15_C8_0_NONCE,
    SPTM_FILL_S3_6_C15_C11_1_14B8_BYTE,
    SPTM_FILL_PEER_STATE_VA,
    SPTM_FILL_PEER_MAP_INDEX,
    SPTM_FILL_GLOBAL_GATE_BYTE,
    SPTM_FILL_GLOBAL_COMPLETION_BYTE,
    SPTM_FILL_TARGET_STATE_GATE,
    SPTM_FILL_PEER_STATE_GATE,
    SPTM_FILL_COUNT
} sptm_fill_id;

#define SPTM_FILL_BIT(id) (UINT32_C(1) << (uint32_t)(id))

#define SPTM_FILL_MASK_READ                                                   \
    (SPTM_FILL_BIT(SPTM_FILL_SPTM_SLIDE) |                                    \
     SPTM_FILL_BIT(SPTM_FILL_STATE_VA) |                                      \
     SPTM_FILL_BIT(SPTM_FILL_MAP_PTR) |                                       \
     SPTM_FILL_BIT(SPTM_FILL_MAP_INDEX))

#define SPTM_FILL_MASK_LOCK_WRITE                                             \
    (SPTM_FILL_MASK_READ |                                                    \
     SPTM_FILL_BIT(SPTM_FILL_S3_6_C15_C8_0_NONCE) |                           \
     SPTM_FILL_BIT(SPTM_FILL_S3_6_C15_C11_1_14B8_BYTE))

/* Complete precondition set required before the exploit driver performs any
 * backend read or invokes a trigger callback. */
#define SPTM_FILL_MASK_EXPLOIT                                                \
    (SPTM_FILL_MASK_READ |                                                    \
     SPTM_FILL_BIT(SPTM_FILL_PEER_STATE_VA) |                                 \
     SPTM_FILL_BIT(SPTM_FILL_PEER_MAP_INDEX) |                                \
     SPTM_FILL_BIT(SPTM_FILL_GLOBAL_GATE_BYTE) |                              \
     SPTM_FILL_BIT(SPTM_FILL_GLOBAL_COMPLETION_BYTE) |                        \
     SPTM_FILL_BIT(SPTM_FILL_TARGET_STATE_GATE) |                             \
     SPTM_FILL_BIT(SPTM_FILL_PEER_STATE_GATE))

typedef enum sptm_fill_state {
    SPTM_FIELD_UNSET = 0,
    SPTM_FIELD_SET,       /* production-derived value */
    SPTM_FIELD_SYNTHETIC  /* test fixture; forbidden in production mode */
} sptm_fill_state;

typedef struct sptm_fill_field {
    uint64_t value;
    sptm_fill_state state;
} sptm_fill_field;

typedef enum sptm_fill_mode {
    SPTM_MODE_PRODUCTION = 0,
    SPTM_MODE_TEST_SYNTHETIC
} sptm_fill_mode;

typedef struct sptm_fill_config {
    sptm_fill_mode mode;
    sptm_fill_field fields[SPTM_FILL_COUNT];
} sptm_fill_config;

typedef struct sptm_fill_report {
    uint32_t missing_mask;
    uint32_t invalid_mask;
    uint32_t synthetic_mask;
    sptm_fill_id first_bad; /* SPTM_FILL_COUNT when there is no issue */
} sptm_fill_report;

typedef struct sptm_fill_desc {
    const char *name;
    const char *derivation;
    bool required_for_read;
    bool required_for_lock_write;
    bool required_for_exploit;
} sptm_fill_desc;

/* Production configuration: mode = PRODUCTION, every field UNSET. */
void sptm_fill_config_init(sptm_fill_config *config);

/* Test-only configuration: mode = TEST_SYNTHETIC.  Values must still be bound
 * with sptm_fill_set_synthetic(); this function does not invent any value. */
void sptm_fill_config_init_test(sptm_fill_config *config);

/* Bind a production (non-synthetic) value.  Use only after the documented
 * derivation has been performed and validated on a device. */
sptm_status_t sptm_fill_set(sptm_fill_config *config, sptm_fill_id id,
                            uint64_t value);

/* Bind a test-only synthetic value.  Returns SPTM_SYNTHETIC_FORBIDDEN unless
 * the config is in SPTM_MODE_TEST_SYNTHETIC.  The value is never a live
 * address by construction; tests must back it with fake memory. */
sptm_status_t sptm_fill_set_synthetic(sptm_fill_config *config,
                                      sptm_fill_id id, uint64_t value);

void sptm_fill_clear(sptm_fill_config *config, sptm_fill_id id);

/* Fail-closed validation.
 *
 * Status precedence:
 *   1. SPTM_SYNTHETIC_FORBIDDEN if production mode contains synthetic fields.
 *   2. SPTM_FILL_UNSET if any field in required_mask is UNSET.
 *   3. SPTM_INVALID if any set field fails its value rule.
 *   4. SPTM_OK.
 *
 * report is optional.  Missing required fields are reported separately from
 * set-but-invalid fields and synthetic fields. */
sptm_status_t sptm_fill_validate(const sptm_fill_config *config,
                                 uint32_t required_mask,
                                 sptm_fill_report *report);

const sptm_fill_desc *sptm_fill_descriptor(sptm_fill_id id);

#ifdef __cplusplus
}
#endif

#endif /* SPTM_FILL_H */
