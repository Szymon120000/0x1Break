/*
 * sptm_krw.h - abstract, backend-neutral 64-bit kernel read/write interface.
 *
 * This header is host-compilable and contains no kernel headers, inline
 * assembly, or raw pointer dereferences.  A concrete backend (for example a
 * future 0x1Break adapter) supplies the three function pointers below.
 *
 * Alignment policy:
 *   - kread64/kwrite64 require 8-byte aligned addresses.
 *   - sptm_read16/sptm_write16 require 2-byte alignment.
 *   - sptm_read32/sptm_write32 require 4-byte alignment.
 *   - sptm_read8/sptm_write8 accept any address.
 *   - sptm_kread_bytes accepts any address and internally issues only aligned
 *     kread64 calls.
 *
 * IMPORTANT RMW CAVEAT:
 *   sptm_write8/16/32 (and sptm_kwrite_bytes) are read-modify-write helpers.
 *   They are NOT atomic with respect to the target.  Any use near live SPTM
 *   state, locks, counters, or map entries is planned-only in this skeleton and
 *   requires a device-validated, atomic-safe design.  Do not use these helpers
 *   on live memory based on this code alone.
 */
#ifndef SPTM_KRW_H
#define SPTM_KRW_H

#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

/* Status codes are deliberately explicit.  SPTM_FILL_UNSET is a hard
 * fail-closed result, never an invitation to substitute zero. */
typedef enum sptm_status {
    SPTM_OK = 0,
    SPTM_FILL_UNSET,
    SPTM_INVALID,
    SPTM_UNALIGNED,
    SPTM_RANGE,
    SPTM_OVERFLOW,
    SPTM_UNSUPPORTED,
    SPTM_NOT_IMPLEMENTED,
    SPTM_SYNTHETIC_FORBIDDEN,
    SPTM_FAULT,
    SPTM_BAD_INDEX
} sptm_status_t;

const char *sptm_status_name(sptm_status_t status);

/* Coarse AArch64 high-half canonical check: (va >> 48) == 0xffff.
 * This is a sanity gate, not a substitute for backend range validation. */
bool sptm_is_kernel_va(uint64_t va);

/* True when value is aligned to a nonzero power-of-two alignment. */
bool sptm_is_aligned(uint64_t value, uint64_t alignment);

#define SPTM_KRW_ALIGNMENT UINT64_C(8)
#define SPTM_MAP_INDEX_MAX UINT32_C(255) /* state+0xc16 is loaded with ldrb */

typedef sptm_status_t (*sptm_kread64_fn)(void *ctx, uint64_t addr,
                                        uint64_t *out);
typedef sptm_status_t (*sptm_kwrite64_fn)(void *ctx, uint64_t addr,
                                         uint64_t value);
typedef sptm_status_t (*sptm_kcall_fn)(void *ctx, uint64_t fn_addr,
                                      const uint64_t *args, size_t nargs,
                                      uint64_t *ret);

/* Function pointer table plus opaque backend context.  The context is passed
 * through unchanged to every callback; this layer never interprets it. */
typedef struct sptm_krw_ops {
    void *ctx;
    sptm_kread64_fn kread64;
    sptm_kwrite64_fn kwrite64;
    sptm_kcall_fn kcall;
} sptm_krw_ops;

/* Returns SPTM_OK only if ops and all three callbacks are non-NULL. */
sptm_status_t sptm_krw_validate(const sptm_krw_ops *ops);

/* Checked direct 64-bit accessors.  Reject NULL ops/out, unaligned addresses
 * (SPTM_UNALIGNED), and missing callbacks (SPTM_INVALID).  Backend status is
 * propagated unchanged. */
sptm_status_t sptm_kread64(const sptm_krw_ops *ops, uint64_t addr,
                           uint64_t *out);
sptm_status_t sptm_kwrite64(const sptm_krw_ops *ops, uint64_t addr,
                            uint64_t value);
sptm_status_t sptm_kcall(const sptm_krw_ops *ops, uint64_t fn_addr,
                         const uint64_t *args, size_t nargs, uint64_t *ret);

/* Read len bytes through aligned kread64 calls.  addr+len overflow is
 * SPTM_OVERFLOW.  A zero-length read is a no-op and returns SPTM_OK.
 * This is read-only; it never writes target memory. */
sptm_status_t sptm_kread_bytes(const sptm_krw_ops *ops, uint64_t addr,
                               void *buf, size_t len);

/* Generic byte write built from kread64/kwrite64.  Partial writes are
 * possible if a later backend call fails.  Non-atomic; see RMW caveat above.
 * Prefer the typed helpers when the width is known. */
sptm_status_t sptm_kwrite_bytes(const sptm_krw_ops *ops, uint64_t addr,
                                const void *buf, size_t len);

/* Typed little-endian helpers.  The target AArch64 SPTM is little-endian.
 * Reads use one aligned kread64 (or a direct aligned kread64 for 64-bit).
 * Writes use one aligned kread64 plus one aligned kwrite64 (RMW), or a direct
 * aligned kwrite64 for a full 64-bit write. */
sptm_status_t sptm_read8(const sptm_krw_ops *ops, uint64_t addr,
                         uint8_t *out);
sptm_status_t sptm_read16(const sptm_krw_ops *ops, uint64_t addr,
                          uint16_t *out);
sptm_status_t sptm_read32(const sptm_krw_ops *ops, uint64_t addr,
                          uint32_t *out);
sptm_status_t sptm_write8(const sptm_krw_ops *ops, uint64_t addr,
                          uint8_t value);
sptm_status_t sptm_write16(const sptm_krw_ops *ops, uint64_t addr,
                           uint16_t value);
sptm_status_t sptm_write32(const sptm_krw_ops *ops, uint64_t addr,
                           uint32_t value);

#ifdef __cplusplus
}
#endif

#endif /* SPTM_KRW_H */
