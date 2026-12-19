#include "sptm_krw.h"

#include <string.h>

const char *sptm_status_name(sptm_status_t status)
{
    switch (status) {
    case SPTM_OK:
        return "OK";
    case SPTM_FILL_UNSET:
        return "FILL_UNSET";
    case SPTM_INVALID:
        return "INVALID";
    case SPTM_UNALIGNED:
        return "UNALIGNED";
    case SPTM_RANGE:
        return "RANGE";
    case SPTM_OVERFLOW:
        return "OVERFLOW";
    case SPTM_UNSUPPORTED:
        return "UNSUPPORTED";
    case SPTM_NOT_IMPLEMENTED:
        return "NOT_IMPLEMENTED";
    case SPTM_SYNTHETIC_FORBIDDEN:
        return "SYNTHETIC_FORBIDDEN";
    case SPTM_FAULT:
        return "FAULT";
    case SPTM_BAD_INDEX:
        return "BAD_INDEX";
    default:
        return "UNKNOWN";
    }
}

bool sptm_is_kernel_va(uint64_t va)
{
    return va != 0 && (va >> 48) == UINT64_C(0xffff);
}

bool sptm_is_aligned(uint64_t value, uint64_t alignment)
{
    if (alignment == 0) {
        return false;
    }
    if ((alignment & (alignment - 1)) != 0) {
        return false;
    }
    return (value & (alignment - 1)) == 0;
}

sptm_status_t sptm_krw_validate(const sptm_krw_ops *ops)
{
    if (ops == NULL) {
        return SPTM_INVALID;
    }
    if (ops->kread64 == NULL || ops->kwrite64 == NULL || ops->kcall == NULL) {
        return SPTM_INVALID;
    }
    return SPTM_OK;
}

sptm_status_t sptm_kread64(const sptm_krw_ops *ops, uint64_t addr,
                           uint64_t *out)
{
    if (ops == NULL || out == NULL || sptm_krw_validate(ops) != SPTM_OK) {
        return SPTM_INVALID;
    }
    if (!sptm_is_aligned(addr, SPTM_KRW_ALIGNMENT)) {
        return SPTM_UNALIGNED;
    }
    return ops->kread64(ops->ctx, addr, out);
}

sptm_status_t sptm_kwrite64(const sptm_krw_ops *ops, uint64_t addr,
                            uint64_t value)
{
    if (ops == NULL || sptm_krw_validate(ops) != SPTM_OK) {
        return SPTM_INVALID;
    }
    if (!sptm_is_aligned(addr, SPTM_KRW_ALIGNMENT)) {
        return SPTM_UNALIGNED;
    }
    return ops->kwrite64(ops->ctx, addr, value);
}

sptm_status_t sptm_kcall(const sptm_krw_ops *ops, uint64_t fn_addr,
                         const uint64_t *args, size_t nargs, uint64_t *ret)
{
    if (ops == NULL || sptm_krw_validate(ops) != SPTM_OK) {
        return SPTM_INVALID;
    }
    if (args == NULL && nargs != 0) {
        return SPTM_INVALID;
    }
    return ops->kcall(ops->ctx, fn_addr, args, nargs, ret);
}

static bool sptm_add_overflow_u64(uint64_t a, uint64_t b, uint64_t *out)
{
    if (a > UINT64_MAX - b) {
        return true;
    }
    *out = a + b;
    return false;
}

sptm_status_t sptm_kread_bytes(const sptm_krw_ops *ops, uint64_t addr,
                               void *buf, size_t len)
{
    uint64_t end;
    uint8_t *dst;
    size_t done;

    if (ops == NULL) {
        return SPTM_INVALID;
    }
    if (len == 0) {
        return sptm_krw_validate(ops);
    }
    if (buf == NULL) {
        return SPTM_INVALID;
    }
    if (sptm_add_overflow_u64(addr, (uint64_t)len, &end)) {
        return SPTM_OVERFLOW;
    }
    if (sptm_krw_validate(ops) != SPTM_OK) {
        return SPTM_INVALID;
    }

    dst = (uint8_t *)buf;
    done = 0;
    while (done < len) {
        uint64_t cur = addr + (uint64_t)done;
        uint64_t base = cur & ~UINT64_C(7);
        unsigned int off = (unsigned int)(cur & UINT64_C(7));
        uint64_t word = 0;
        size_t take = (size_t)(8u - off);
        size_t i;
        sptm_status_t st;

        if (take > len - done) {
            take = len - done;
        }
        st = sptm_kread64(ops, base, &word);
        if (st != SPTM_OK) {
            return st;
        }
        for (i = 0; i < take; ++i) {
            dst[done + i] =
                (uint8_t)(word >> (8u * (off + (unsigned int)i)));
        }
        done += take;
    }
    return SPTM_OK;
}

sptm_status_t sptm_kwrite_bytes(const sptm_krw_ops *ops, uint64_t addr,
                                const void *buf, size_t len)
{
    const uint8_t *src;
    uint64_t end;
    size_t done;

    if (ops == NULL) {
        return SPTM_INVALID;
    }
    if (len == 0) {
        return sptm_krw_validate(ops);
    }
    if (buf == NULL) {
        return SPTM_INVALID;
    }
    if (sptm_add_overflow_u64(addr, (uint64_t)len, &end)) {
        return SPTM_OVERFLOW;
    }
    if (sptm_krw_validate(ops) != SPTM_OK) {
        return SPTM_INVALID;
    }

    src = (const uint8_t *)buf;
    done = 0;
    while (done < len) {
        uint64_t cur = addr + (uint64_t)done;
        uint64_t base = cur & ~UINT64_C(7);
        unsigned int off = (unsigned int)(cur & UINT64_C(7));
        size_t take = (size_t)(8u - off);
        size_t i;
        sptm_status_t st;

        if (take > len - done) {
            take = len - done;
        }

        if (off == 0 && take == 8) {
            uint64_t word = 0;
            for (i = 0; i < 8; ++i) {
                word |= ((uint64_t)src[done + i]) << (8u * (unsigned int)i);
            }
            st = sptm_kwrite64(ops, cur, word);
            if (st != SPTM_OK) {
                return st;
            }
        } else {
            uint64_t word = 0;
            st = sptm_kread64(ops, base, &word);
            if (st != SPTM_OK) {
                return st;
            }
            for (i = 0; i < take; ++i) {
                unsigned int shift =
                    8u * (off + (unsigned int)i);
                uint64_t mask = UINT64_C(0xff) << shift;
                word = (word & ~mask) |
                       (((uint64_t)src[done + i]) << shift);
            }
            st = sptm_kwrite64(ops, base, word);
            if (st != SPTM_OK) {
                return st;
            }
        }
        done += take;
    }
    return SPTM_OK;
}

static bool sptm_width_valid(unsigned int width)
{
    return width == 1u || width == 2u || width == 4u || width == 8u;
}

static sptm_status_t sptm_read_width(const sptm_krw_ops *ops, uint64_t addr,
                                     unsigned int width, uint64_t *out)
{
    uint64_t base;
    uint64_t word;
    uint64_t mask;
    unsigned int shift;
    sptm_status_t st;

    if (ops == NULL || out == NULL || !sptm_width_valid(width)) {
        return SPTM_INVALID;
    }
    if (!sptm_is_aligned(addr, (uint64_t)width)) {
        return SPTM_UNALIGNED;
    }
    if (width == 8u) {
        return sptm_kread64(ops, addr, out);
    }

    base = addr & ~UINT64_C(7);
    st = sptm_kread64(ops, base, &word);
    if (st != SPTM_OK) {
        return st;
    }
    shift = (unsigned int)((addr & UINT64_C(7)) * 8u);
    mask = (UINT64_C(1) << (width * 8u)) - 1u;
    *out = (word >> shift) & mask;
    return SPTM_OK;
}

static sptm_status_t sptm_write_width(const sptm_krw_ops *ops, uint64_t addr,
                                      unsigned int width, uint64_t value)
{
    uint64_t base;
    uint64_t word;
    uint64_t valmask;
    uint64_t mask;
    uint64_t data;
    unsigned int shift;
    sptm_status_t st;

    if (ops == NULL || !sptm_width_valid(width)) {
        return SPTM_INVALID;
    }
    if (!sptm_is_aligned(addr, (uint64_t)width)) {
        return SPTM_UNALIGNED;
    }
    if (width == 8u) {
        return sptm_kwrite64(ops, addr, value);
    }

    /* Natural alignment guarantees the target stays inside one 8-byte word:
     * width 1 any offset, width 2 offsets {0,2,4,6}, width 4 offsets {0,4}. */
    base = addr & ~UINT64_C(7);
    st = sptm_kread64(ops, base, &word);
    if (st != SPTM_OK) {
        return st;
    }
    shift = (unsigned int)((addr & UINT64_C(7)) * 8u);
    valmask = (UINT64_C(1) << (width * 8u)) - 1u;
    mask = valmask << shift;
    data = (value & valmask) << shift;
    word = (word & ~mask) | data;
    /* Non-atomic RMW of the containing 8-byte word; see sptm_krw.h. */
    return sptm_kwrite64(ops, base, word);
}

sptm_status_t sptm_read8(const sptm_krw_ops *ops, uint64_t addr, uint8_t *out)
{
    uint64_t tmp = 0;
    sptm_status_t st;

    if (out == NULL) {
        return SPTM_INVALID;
    }
    st = sptm_read_width(ops, addr, 1u, &tmp);
    if (st == SPTM_OK) {
        *out = (uint8_t)tmp;
    }
    return st;
}

sptm_status_t sptm_read16(const sptm_krw_ops *ops, uint64_t addr,
                          uint16_t *out)
{
    uint64_t tmp = 0;
    sptm_status_t st;

    if (out == NULL) {
        return SPTM_INVALID;
    }
    st = sptm_read_width(ops, addr, 2u, &tmp);
    if (st == SPTM_OK) {
        *out = (uint16_t)tmp;
    }
    return st;
}

sptm_status_t sptm_read32(const sptm_krw_ops *ops, uint64_t addr,
                          uint32_t *out)
{
    uint64_t tmp = 0;
    sptm_status_t st;

    if (out == NULL) {
        return SPTM_INVALID;
    }
    st = sptm_read_width(ops, addr, 4u, &tmp);
    if (st == SPTM_OK) {
        *out = (uint32_t)tmp;
    }
    return st;
}

sptm_status_t sptm_write8(const sptm_krw_ops *ops, uint64_t addr, uint8_t value)
{
    return sptm_write_width(ops, addr, 1u, (uint64_t)value);
}

sptm_status_t sptm_write16(const sptm_krw_ops *ops, uint64_t addr,
                           uint16_t value)
{
    return sptm_write_width(ops, addr, 2u, (uint64_t)value);
}

sptm_status_t sptm_write32(const sptm_krw_ops *ops, uint64_t addr,
                           uint32_t value)
{
    return sptm_write_width(ops, addr, 4u, (uint64_t)value);
}
