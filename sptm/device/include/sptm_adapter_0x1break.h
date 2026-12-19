/*
 * sptm_adapter_0x1break.h - placeholder adapter boundary for 0x1Break.
 *
 * NO LIVE PRIMITIVES ARE IMPLEMENTED.  The placeholder functions below perform
 * no memory access and contain no kernel addresses.  A concrete adapter must
 * replace them only after live SPTM KASLR and the underlying kernel R/W
 * primitives have been independently validated on device.
 *
 * This project must not modify the parent 0x1Break implementation.  The
 * integration contract is: the parent (or a future separate glue layer)
 * eventually supplies validated kread64/kwrite64/kcall callbacks; this
 * skeleton only defines the interface and a fail-closed placeholder.
 */
#ifndef SPTM_ADAPTER_0X1BREAK_H
#define SPTM_ADAPTER_0X1BREAK_H

#include "sptm_krw.h"

#ifdef __cplusplus
extern "C" {
#endif

typedef enum sptm_adapter_kind {
    SPTM_ADAPTER_NONE = 0,
    /* Placeholder: every operation returns SPTM_NOT_IMPLEMENTED. */
    SPTM_ADAPTER_0X1BREAK_PLACEHOLDER = 1,
    /* Reserved live selection.  Refused because no live adapter is present. */
    SPTM_ADAPTER_0X1BREAK_LIVE = 2
} sptm_adapter_kind;

/* Fill ops with no-op callbacks that all return SPTM_NOT_IMPLEMENTED.
 * ops->ctx is left NULL.  No kernel address or function pointer is embedded. */
sptm_status_t sptm_0x1break_ops_init(sptm_krw_ops *ops);

/* Select an adapter kind.  Only the placeholder is accepted.  NONE and LIVE
 * return SPTM_UNSUPPORTED; an unknown kind returns SPTM_INVALID.  On failure
 * ops is zeroed so callers cannot accidentally use prior pointers. */
sptm_status_t sptm_adapter_select(sptm_adapter_kind kind, sptm_krw_ops *ops);

const char *sptm_adapter_kind_name(sptm_adapter_kind kind);

#ifdef __cplusplus
}
#endif

#endif /* SPTM_ADAPTER_0X1BREAK_H */
