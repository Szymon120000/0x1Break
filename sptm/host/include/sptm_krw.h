#ifndef SPTM_KRW_H
#define SPTM_KRW_H

#include <stddef.h>
#include <stdint.h>

#include "sptm_status.h"

#ifdef __cplusplus
extern "C" {
#endif

/*
 * Abstract 64-bit kernel read/write/call interface.
 *
 * This is an intentionally minimal capability boundary.  No live kernel
 * adapter exists in this project.  The simulator backend in sptm_sim_mem.h
 * is host-only and the placeholder adapter always returns NOT_IMPLEMENTED.
 */
typedef struct sptm_krw_ops {
    void *ctx;
    sptm_status (*read64)(void *ctx, uint64_t va, uint64_t *out);
    sptm_status (*write64)(void *ctx, uint64_t va, uint64_t val);
    sptm_status (*call)(void *ctx, uint64_t fn_va, const uint64_t *args,
                        size_t nargs, uint64_t *ret);
} sptm_krw_ops;

/*
 * Width helpers built on top of the 64-bit primitives.
 *
 * The narrow readers/writers use one aligned 64-bit access and require the
 * requested field not to cross an 8-byte boundary; this mirrors the GAPF
 * fields used by the model (all are naturally contained in one 8-byte word).
 * The write helpers are read-modify-write and are NOT atomic by themselves.
 * The host model performs them only inside its simulated lock scopes and
 * documents that live use would require an atomic-safe primitive or extra
 * synchronization.
 */
sptm_status sptm_krw_read8(const sptm_krw_ops *ops, uint64_t va, uint8_t *out);
sptm_status sptm_krw_read16(const sptm_krw_ops *ops, uint64_t va, uint16_t *out);
sptm_status sptm_krw_read32(const sptm_krw_ops *ops, uint64_t va, uint32_t *out);
sptm_status sptm_krw_read64(const sptm_krw_ops *ops, uint64_t va, uint64_t *out);
sptm_status sptm_krw_write8(const sptm_krw_ops *ops, uint64_t va, uint8_t val);
sptm_status sptm_krw_write16(const sptm_krw_ops *ops, uint64_t va, uint16_t val);
sptm_status sptm_krw_write32(const sptm_krw_ops *ops, uint64_t va, uint32_t val);
sptm_status sptm_krw_write64(const sptm_krw_ops *ops, uint64_t va, uint64_t val);

/*
 * Placeholder adapter for the future 0x1Break primitive.
 * Every operation returns SPTM_ERR_NOT_IMPLEMENTED and touches no memory.
 * Replacing this with a live adapter requires a separately validated
 * primitive and is explicitly out of scope for the static project.
 */
sptm_status sptm_placeholder_krw_init(sptm_krw_ops *ops);

#ifdef __cplusplus
}
#endif

#endif /* SPTM_KRW_H */
