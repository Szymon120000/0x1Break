#include "sptm_fill.h"

#include <stddef.h>

void sptm_fill_init_unset(sptm_fill_u64 *fill, const char *name,
                          const char *derivation)
{
    if (!fill) {
        return;
    }
    fill->name = name;
    fill->derivation = derivation;
    fill->value = 0;
    fill->source = SPTM_FILL_SOURCE_NONE;
}

void sptm_fill_set_test_fixture(sptm_fill_u64 *fill, uint64_t value)
{
    if (!fill) {
        return;
    }
    fill->value = value;
    fill->source = SPTM_FILL_SOURCE_SYNTHETIC_TEST;
}

void sptm_fill_set_runtime_verified(sptm_fill_u64 *fill, uint64_t value)
{
    if (!fill) {
        return;
    }
    fill->value = value;
    fill->source = SPTM_FILL_SOURCE_RUNTIME_VERIFIED;
}

void sptm_fill_clear(sptm_fill_u64 *fill)
{
    if (!fill) {
        return;
    }
    fill->value = 0;
    fill->source = SPTM_FILL_SOURCE_NONE;
}

sptm_status sptm_fill_require(const sptm_fill_u64 *fill,
                              int allow_synthetic,
                              int require_nonzero,
                              uint64_t *out)
{
    if (!fill || !out || !fill->name || !fill->derivation ||
        fill->name[0] == '\0' || fill->derivation[0] == '\0') {
        return SPTM_ERR_FILL_INVALID;
    }
    switch (fill->source) {
    case SPTM_FILL_SOURCE_NONE:
        return SPTM_ERR_FILL_UNSET;
    case SPTM_FILL_SOURCE_SYNTHETIC_TEST:
        if (!allow_synthetic) {
            return SPTM_ERR_SYNTHETIC_DISALLOWED;
        }
        break;
    case SPTM_FILL_SOURCE_RUNTIME_VERIFIED:
        break;
    default:
        return SPTM_ERR_FILL_INVALID;
    }
    if (require_nonzero && fill->value == 0) {
        return SPTM_ERR_FILL_INVALID;
    }
    *out = fill->value;
    return SPTM_OK;
}
