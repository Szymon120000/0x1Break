#ifndef SPTM_FILL_H
#define SPTM_FILL_H

#include <stdint.h>

#include "sptm_status.h"

#ifdef __cplusplus
extern "C" {
#endif

/*
 * Explicit FILL handling.
 *
 * Every runtime value that is unknown from static analysis (live heap/state
 * addresses, SPTM slide-derived addresses, CPU-private token inputs) is a
 * FILL field.  Fields start UNSET with value 0 and source NONE.  Operations
 * must fail closed before touching the abstract kernel R/W backend if a
 * required FILL is unset, invalid, or only a synthetic test value when
 * synthetic fixtures are not allowed.  Zero is never silently used as a
 * default for an unset field.
 */
typedef enum sptm_fill_source {
    SPTM_FILL_SOURCE_NONE = 0,
    SPTM_FILL_SOURCE_SYNTHETIC_TEST = 1,
    SPTM_FILL_SOURCE_RUNTIME_VERIFIED = 2
} sptm_fill_source;

typedef struct sptm_fill_u64 {
    const char *name;
    const char *derivation;
    uint64_t value;
    sptm_fill_source source;
} sptm_fill_u64;

void sptm_fill_init_unset(sptm_fill_u64 *fill, const char *name,
                          const char *derivation);
void sptm_fill_set_test_fixture(sptm_fill_u64 *fill, uint64_t value);
void sptm_fill_set_runtime_verified(sptm_fill_u64 *fill, uint64_t value);
void sptm_fill_clear(sptm_fill_u64 *fill);

/*
 * Validate and return a FILL value.
 *  - UNSET source => SPTM_ERR_FILL_UNSET
 *  - SYNTHETIC_TEST with !allow_synthetic => SPTM_ERR_SYNTHETIC_DISALLOWED
 *  - require_nonzero and value == 0 => SPTM_ERR_FILL_INVALID
 *  - missing name/derivation => SPTM_ERR_FILL_INVALID
 */
sptm_status sptm_fill_require(const sptm_fill_u64 *fill,
                              int allow_synthetic,
                              int require_nonzero,
                              uint64_t *out);

#ifdef __cplusplus
}
#endif

#endif /* SPTM_FILL_H */
