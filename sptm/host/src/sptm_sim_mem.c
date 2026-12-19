#include "sptm_sim_mem.h"

#include <string.h>

static int sim_readable(const sptm_sim_mem *mem, uint64_t va, uint64_t width)
{
    uint64_t off;

    if (!mem || !mem->bytes || width == 0 || width > mem->size) {
        return 0;
    }
    if (va < mem->base) {
        return 0;
    }
    off = va - mem->base;
    if (off > mem->size - width) {
        return 0;
    }
    return 1;
}

static sptm_status sim_read64(void *ctx, uint64_t va, uint64_t *out)
{
    sptm_sim_mem *mem = (sptm_sim_mem *)ctx;
    uint64_t word = 0;
    unsigned i;
    size_t off;

    if (!mem || !out) {
        return SPTM_ERR_INVALID;
    }
    mem->read_calls++;
    if (mem->fail_reads) {
        return SPTM_ERR_IO;
    }
    if ((va & 7u) != 0) {
        return SPTM_ERR_ALIGN;
    }
    if (!sim_readable(mem, va, 8)) {
        return SPTM_ERR_RANGE;
    }
    off = (size_t)(va - mem->base);
    for (i = 0; i < 8; i++) {
        word |= ((uint64_t)mem->bytes[off + i]) << (i * 8u);
    }
    *out = word;
    return SPTM_OK;
}

static sptm_status sim_write64(void *ctx, uint64_t va, uint64_t val)
{
    sptm_sim_mem *mem = (sptm_sim_mem *)ctx;
    size_t off;
    unsigned i;

    if (!mem) {
        return SPTM_ERR_INVALID;
    }
    mem->write_calls++;
    if (mem->fail_writes) {
        return SPTM_ERR_IO;
    }
    if ((va & 7u) != 0) {
        return SPTM_ERR_ALIGN;
    }
    if (!sim_readable(mem, va, 8)) {
        return SPTM_ERR_RANGE;
    }
    off = (size_t)(va - mem->base);
    for (i = 0; i < 8; i++) {
        mem->bytes[off + i] = (uint8_t)(val >> (i * 8u));
    }
    return SPTM_OK;
}

static sptm_status sim_call(void *ctx, uint64_t fn_va, const uint64_t *args,
                            size_t nargs, uint64_t *ret)
{
    sptm_sim_mem *mem = (sptm_sim_mem *)ctx;

    (void)fn_va;
    (void)args;
    (void)nargs;
    (void)ret;
    if (!mem) {
        return SPTM_ERR_INVALID;
    }
    mem->call_calls++;
    if (mem->fail_calls) {
        return SPTM_ERR_IO;
    }
    return SPTM_ERR_NOT_IMPLEMENTED;
}

void sptm_sim_mem_init(sptm_sim_mem *mem, uint8_t *backing, uint64_t size,
                       uint64_t base)
{
    if (!mem) {
        return;
    }
    mem->bytes = backing;
    mem->base = base;
    mem->size = size;
    mem->fail_reads = 0;
    mem->fail_writes = 0;
    mem->fail_calls = 0;
    mem->read_calls = 0;
    mem->write_calls = 0;
    mem->call_calls = 0;
    if (backing && size > 0) {
        memset(backing, 0, (size_t)size);
    }
}

sptm_krw_ops sptm_sim_mem_krw(sptm_sim_mem *mem)
{
    sptm_krw_ops ops;
    ops.ctx = mem;
    ops.read64 = sim_read64;
    ops.write64 = sim_write64;
    ops.call = sim_call;
    return ops;
}

void sptm_sim_mem_reset_counts(sptm_sim_mem *mem)
{
    if (!mem) {
        return;
    }
    mem->read_calls = 0;
    mem->write_calls = 0;
    mem->call_calls = 0;
}

uint64_t sptm_sim_mem_va(const sptm_sim_mem *mem, uint64_t offset)
{
    if (!mem) {
        return 0;
    }
    return mem->base + offset;
}

void sptm_sim_poke8(sptm_sim_mem *mem, uint64_t va, uint8_t value)
{
    if (!sim_readable(mem, va, 1)) {
        return;
    }
    mem->bytes[(size_t)(va - mem->base)] = value;
}

void sptm_sim_poke16(sptm_sim_mem *mem, uint64_t va, uint16_t value)
{
    if (!sim_readable(mem, va, 2)) {
        return;
    }
    {
        size_t off = (size_t)(va - mem->base);
        mem->bytes[off] = (uint8_t)(value & 0xffu);
        mem->bytes[off + 1] = (uint8_t)(value >> 8);
    }
}

void sptm_sim_poke64(sptm_sim_mem *mem, uint64_t va, uint64_t value)
{
    unsigned i;

    if (!sim_readable(mem, va, 8)) {
        return;
    }
    {
        size_t off = (size_t)(va - mem->base);
        for (i = 0; i < 8; i++) {
            mem->bytes[off + i] = (uint8_t)(value >> (i * 8u));
        }
    }
}

uint8_t sptm_sim_peek8(const sptm_sim_mem *mem, uint64_t va)
{
    if (!sim_readable(mem, va, 1)) {
        return 0;
    }
    return mem->bytes[(size_t)(va - mem->base)];
}

uint16_t sptm_sim_peek16(const sptm_sim_mem *mem, uint64_t va)
{
    size_t off;

    if (!sim_readable(mem, va, 2)) {
        return 0;
    }
    off = (size_t)(va - mem->base);
    return (uint16_t)((uint16_t)mem->bytes[off] |
                      ((uint16_t)mem->bytes[off + 1] << 8));
}

uint64_t sptm_sim_peek64(const sptm_sim_mem *mem, uint64_t va)
{
    uint64_t word = 0;
    size_t off;
    unsigned i;

    if (!sim_readable(mem, va, 8)) {
        return 0;
    }
    off = (size_t)(va - mem->base);
    for (i = 0; i < 8; i++) {
        word |= ((uint64_t)mem->bytes[off + i]) << (i * 8u);
    }
    return word;
}
