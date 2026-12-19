#ifndef SPTM_SIM_MEM_H
#define SPTM_SIM_MEM_H

#include <stddef.h>
#include <stdint.h>

#include "sptm_krw.h"

#ifdef __cplusplus
extern "C" {
#endif

/*
 * Host-only simulated memory implementing the abstract 64-bit interface.
 * The backing buffer is caller-owned and must be at least `size` bytes.
 * Only 8-byte aligned 64-bit accesses wholly inside [base, base+size) are
 * accepted.  Fault injection and call counters let tests prove that FILL
 * validation occurs before any backend access.
 */
typedef struct sptm_sim_mem {
    uint8_t *bytes;
    uint64_t base;
    uint64_t size;
    int fail_reads;
    int fail_writes;
    int fail_calls;
    uint64_t read_calls;
    uint64_t write_calls;
    uint64_t call_calls;
} sptm_sim_mem;

void sptm_sim_mem_init(sptm_sim_mem *mem, uint8_t *backing, uint64_t size,
                       uint64_t base);
sptm_krw_ops sptm_sim_mem_krw(sptm_sim_mem *mem);
void sptm_sim_mem_reset_counts(sptm_sim_mem *mem);

/* Fixture helpers: direct backing-buffer access, not part of the krw backend. */
uint64_t sptm_sim_mem_va(const sptm_sim_mem *mem, uint64_t offset);
void sptm_sim_poke8(sptm_sim_mem *mem, uint64_t va, uint8_t value);
void sptm_sim_poke16(sptm_sim_mem *mem, uint64_t va, uint16_t value);
void sptm_sim_poke64(sptm_sim_mem *mem, uint64_t va, uint64_t value);
uint8_t sptm_sim_peek8(const sptm_sim_mem *mem, uint64_t va);
uint16_t sptm_sim_peek16(const sptm_sim_mem *mem, uint64_t va);
uint64_t sptm_sim_peek64(const sptm_sim_mem *mem, uint64_t va);

#ifdef __cplusplus
}
#endif

#endif /* SPTM_SIM_MEM_H */
