#include "sptm_krw.h"

#include <string.h>

const char *sptm_status_str(sptm_status status)
{
    switch (status) {
    case SPTM_OK: return "OK";
    case SPTM_ERR_INVALID: return "INVALID";
    case SPTM_ERR_FILL_UNSET: return "FILL_UNSET";
    case SPTM_ERR_FILL_INVALID: return "FILL_INVALID";
    case SPTM_ERR_SYNTHETIC_DISALLOWED: return "SYNTHETIC_DISALLOWED";
    case SPTM_ERR_RANGE: return "RANGE";
    case SPTM_ERR_ALIGN: return "ALIGN";
    case SPTM_ERR_IO: return "IO";
    case SPTM_ERR_UNSUPPORTED: return "UNSUPPORTED";
    case SPTM_ERR_NOT_IMPLEMENTED: return "NOT_IMPLEMENTED";
    case SPTM_ERR_LOCK_BUSY: return "LOCK_BUSY";
    case SPTM_ERR_LOCK_MISMATCH: return "LOCK_MISMATCH";
    case SPTM_ERR_PANIC: return "PANIC";
    case SPTM_ERR_VIOLATION: return "VIOLATION";
    case SPTM_ERR_OVERFLOW: return "OVERFLOW";
    case SPTM_ERR_REENTRANT: return "REENTRANT";
    case SPTM_ERR_COUNTER_ZERO: return "COUNTER_ZERO";
    default: return "UNKNOWN";
    }
}

sptm_status sptm_krw_read64(const sptm_krw_ops *ops, uint64_t va, uint64_t *out)
{
    if (!ops || !ops->read64 || !out) {
        return SPTM_ERR_INVALID;
    }
    return ops->read64(ops->ctx, va, out);
}

sptm_status sptm_krw_read32(const sptm_krw_ops *ops, uint64_t va, uint32_t *out)
{
    uint64_t word;
    unsigned lane;
    sptm_status st;

    if (!ops || !out) {
        return SPTM_ERR_INVALID;
    }
    lane = (unsigned)(va & 7u);
    if (lane + 4u > 8u) {
        return SPTM_ERR_ALIGN;
    }
    st = sptm_krw_read64(ops, va - lane, &word);
    if (st != SPTM_OK) {
        return st;
    }
    *out = (uint32_t)(word >> (lane * 8u));
    return SPTM_OK;
}

sptm_status sptm_krw_read16(const sptm_krw_ops *ops, uint64_t va, uint16_t *out)
{
    uint64_t word;
    unsigned lane;
    sptm_status st;

    if (!ops || !out) {
        return SPTM_ERR_INVALID;
    }
    lane = (unsigned)(va & 7u);
    if (lane + 2u > 8u) {
        return SPTM_ERR_ALIGN;
    }
    st = sptm_krw_read64(ops, va - lane, &word);
    if (st != SPTM_OK) {
        return st;
    }
    *out = (uint16_t)(word >> (lane * 8u));
    return SPTM_OK;
}

sptm_status sptm_krw_read8(const sptm_krw_ops *ops, uint64_t va, uint8_t *out)
{
    uint64_t word;
    uint64_t base;
    unsigned lane;
    sptm_status st;

    if (!ops || !out) {
        return SPTM_ERR_INVALID;
    }
    lane = (unsigned)(va & 7u);
    base = va - lane;
    st = sptm_krw_read64(ops, base, &word);
    if (st != SPTM_OK) {
        return st;
    }
    *out = (uint8_t)(word >> (lane * 8u));
    return SPTM_OK;
}

static sptm_status krw_write_narrow(const sptm_krw_ops *ops, uint64_t va,
                                    unsigned width, uint64_t value)
{
    uint64_t word;
    uint64_t mask;
    uint64_t base;
    unsigned lane;
    unsigned bit_shift;
    sptm_status st;

    if (!ops || !ops->read64 || !ops->write64 || width == 0u || width > 4u) {
        return SPTM_ERR_INVALID;
    }
    lane = (unsigned)(va & 7u);
    if (lane + width > 8u) {
        return SPTM_ERR_ALIGN;
    }
    base = va - lane;
    st = ops->read64(ops->ctx, base, &word);
    if (st != SPTM_OK) {
        return st;
    }
    bit_shift = lane * 8u;
    mask = width == 4u ? 0xffffffffULL : (((1ULL << (width * 8u)) - 1ULL));
    word &= ~(mask << bit_shift);
    word |= (value & mask) << bit_shift;
    return ops->write64(ops->ctx, base, word);
}

sptm_status sptm_krw_write64(const sptm_krw_ops *ops, uint64_t va, uint64_t val)
{
    if (!ops || !ops->write64) {
        return SPTM_ERR_INVALID;
    }
    return ops->write64(ops->ctx, va, val);
}

sptm_status sptm_krw_write32(const sptm_krw_ops *ops, uint64_t va, uint32_t val)
{
    return krw_write_narrow(ops, va, 4u, val);
}

sptm_status sptm_krw_write16(const sptm_krw_ops *ops, uint64_t va, uint16_t val)
{
    return krw_write_narrow(ops, va, 2u, val);
}

sptm_status sptm_krw_write8(const sptm_krw_ops *ops, uint64_t va, uint8_t val)
{
    return krw_write_narrow(ops, va, 1u, val);
}

static sptm_status placeholder_read64(void *ctx, uint64_t va, uint64_t *out)
{
    (void)ctx;
    (void)va;
    (void)out;
    return SPTM_ERR_NOT_IMPLEMENTED;
}

static sptm_status placeholder_write64(void *ctx, uint64_t va, uint64_t val)
{
    (void)ctx;
    (void)va;
    (void)val;
    return SPTM_ERR_NOT_IMPLEMENTED;
}

static sptm_status placeholder_call(void *ctx, uint64_t fn_va,
                                    const uint64_t *args, size_t nargs,
                                    uint64_t *ret)
{
    (void)ctx;
    (void)fn_va;
    (void)args;
    (void)nargs;
    (void)ret;
    return SPTM_ERR_NOT_IMPLEMENTED;
}

sptm_status sptm_placeholder_krw_init(sptm_krw_ops *ops)
{
    if (!ops) {
        return SPTM_ERR_INVALID;
    }
    ops->ctx = NULL;
    ops->read64 = placeholder_read64;
    ops->write64 = placeholder_write64;
    ops->call = placeholder_call;
    return SPTM_OK;
}
