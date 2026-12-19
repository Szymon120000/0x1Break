/*
 * Placeholder 0x1Break adapter boundary.
 *
 * This file deliberately contains no live primitives and no kernel addresses.
 * Every callback fails closed.  Replace only via a concrete adapter after live
 * KASLR/primitive validation on device.  Parent 0x1Break code stays untouched.
 */
#include "sptm_adapter_0x1break.h"

#include <string.h>

static sptm_status_t sptm_0x1break_placeholder_kread64(void *ctx,
                                                       uint64_t addr,
                                                       uint64_t *out)
{
    (void)ctx;
    (void)addr;
    (void)out;
    return SPTM_NOT_IMPLEMENTED;
}

static sptm_status_t sptm_0x1break_placeholder_kwrite64(void *ctx,
                                                        uint64_t addr,
                                                        uint64_t value)
{
    (void)ctx;
    (void)addr;
    (void)value;
    return SPTM_NOT_IMPLEMENTED;
}

static sptm_status_t sptm_0x1break_placeholder_kcall(void *ctx,
                                                     uint64_t fn_addr,
                                                     const uint64_t *args,
                                                     size_t nargs,
                                                     uint64_t *ret)
{
    (void)ctx;
    (void)fn_addr;
    (void)args;
    (void)nargs;
    (void)ret;
    return SPTM_NOT_IMPLEMENTED;
}

sptm_status_t sptm_0x1break_ops_init(sptm_krw_ops *ops)
{
    if (ops == NULL) {
        return SPTM_INVALID;
    }
    memset(ops, 0, sizeof(*ops));
    ops->ctx = NULL;
    ops->kread64 = sptm_0x1break_placeholder_kread64;
    ops->kwrite64 = sptm_0x1break_placeholder_kwrite64;
    ops->kcall = sptm_0x1break_placeholder_kcall;
    return SPTM_OK;
}

sptm_status_t sptm_adapter_select(sptm_adapter_kind kind, sptm_krw_ops *ops)
{
    if (ops == NULL) {
        return SPTM_INVALID;
    }
    memset(ops, 0, sizeof(*ops));

    switch (kind) {
    case SPTM_ADAPTER_0X1BREAK_PLACEHOLDER:
        return sptm_0x1break_ops_init(ops);
    case SPTM_ADAPTER_NONE:
        return SPTM_UNSUPPORTED;
    case SPTM_ADAPTER_0X1BREAK_LIVE:
        /* No live adapter is present; refuse without installing callbacks. */
        return SPTM_UNSUPPORTED;
    default:
        return SPTM_INVALID;
    }
}

const char *sptm_adapter_kind_name(sptm_adapter_kind kind)
{
    switch (kind) {
    case SPTM_ADAPTER_NONE:
        return "NONE";
    case SPTM_ADAPTER_0X1BREAK_PLACEHOLDER:
        return "0X1BREAK_PLACEHOLDER";
    case SPTM_ADAPTER_0X1BREAK_LIVE:
        return "0X1BREAK_LIVE";
    default:
        return "UNKNOWN";
    }
}
