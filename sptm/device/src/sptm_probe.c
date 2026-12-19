#include "sptm_probe.h"

#include <string.h>

static sptm_status_t sptm_probe_read_state_u8(const sptm_profile *profile,
                                              const sptm_fill_config *fill,
                                              const sptm_krw_ops *ops,
                                              uint32_t offset, uint8_t *out)
{
    uint64_t addr;
    sptm_status_t st;

    st = sptm_addr_state_field(profile, fill->fields[SPTM_FILL_STATE_VA].value,
                               offset, 1u, &addr);
    if (st != SPTM_OK) {
        return st;
    }
    return sptm_read8(ops, addr, out);
}

static sptm_status_t sptm_probe_read_entry_u16(const sptm_profile *profile,
                                               uint64_t entry_va,
                                               uint32_t offset,
                                               const sptm_krw_ops *ops,
                                               uint16_t *out)
{
    uint64_t addr;
    sptm_status_t st;

    st = sptm_addr_entry_field(profile, entry_va, offset, 2u, &addr);
    if (st != SPTM_OK) {
        return st;
    }
    return sptm_read16(ops, addr, out);
}

sptm_status_t sptm_probe_plan_build(const sptm_profile *profile,
                                    const sptm_fill_config *fill,
                                    const sptm_krw_ops *ops,
                                    sptm_probe_plan *plan)
{
    sptm_fill_report report;
    sptm_status_t st;
    uint64_t map_global_va;
    uint64_t map_ptr_read;
    uint64_t entry_va;
    uint64_t state_va;
    uint8_t index_read;
    uint16_t entry_max;
    uint16_t entry_active;
    uint8_t state_lock;
    uint8_t entry_lock = 0;

    if (plan == NULL) {
        return SPTM_INVALID;
    }
    memset(plan, 0, sizeof(*plan));

    if (profile == NULL || fill == NULL || ops == NULL) {
        return SPTM_INVALID;
    }
    if (!sptm_profile_is_valid(profile)) {
        return SPTM_INVALID;
    }

    /* Gate 1: fail closed on missing/invalid/synthetic FILLs BEFORE any
     * backend call. */
    st = sptm_fill_validate(fill, SPTM_FILL_MASK_READ, &report);
    if (st != SPTM_OK) {
        return st;
    }
    st = sptm_krw_validate(ops);
    if (st != SPTM_OK) {
        return st;
    }

    state_va = fill->fields[SPTM_FILL_STATE_VA].value;

    /* Read and verify the map pointer stored in the SPTM global. */
    st = sptm_addr_map_global(profile, fill->fields[SPTM_FILL_SPTM_SLIDE].value,
                              &map_global_va);
    if (st != SPTM_OK) {
        return st;
    }
    st = sptm_kread64(ops, map_global_va, &map_ptr_read);
    if (st != SPTM_OK) {
        return st;
    }
    if (map_ptr_read == 0 || !sptm_is_kernel_va(map_ptr_read) ||
        !sptm_is_aligned(map_ptr_read, SPTM_KRW_ALIGNMENT)) {
        return SPTM_INVALID;
    }
    if (map_ptr_read != fill->fields[SPTM_FILL_MAP_PTR].value) {
        return SPTM_INVALID;
    }

    /* Read and verify the map index byte at state+0xc16. */
    st = sptm_probe_read_state_u8(profile, fill, ops,
                                  profile->state_map_index_offset,
                                  &index_read);
    if (st != SPTM_OK) {
        return st;
    }
    if ((uint64_t)index_read != fill->fields[SPTM_FILL_MAP_INDEX].value) {
        return SPTM_INVALID;
    }
    /* index_read is uint8_t because the source instruction is ldrb; the
     * 0..SPTM_MAP_INDEX_MAX bound is therefore structural here and is also
     * enforced explicitly in sptm_addr_map_entry(). */

    /* Derive the entry with overflow-checked arithmetic. */
    st = sptm_addr_map_entry(profile, map_ptr_read, (uint32_t)index_read,
                             &entry_va);
    if (st != SPTM_OK) {
        return st;
    }

    st = sptm_probe_read_entry_u16(profile, entry_va,
                                   profile->entry_max_offset, ops,
                                   &entry_max);
    if (st != SPTM_OK) {
        return st;
    }
    if (entry_max == 0) {
        return SPTM_RANGE;
    }
    if ((uint32_t)index_read >= (uint32_t)entry_max) {
        return SPTM_BAD_INDEX;
    }

    st = sptm_probe_read_entry_u16(profile, entry_va,
                                   profile->entry_active_offset, ops,
                                   &entry_active);
    if (st != SPTM_OK) {
        return st;
    }
    if (entry_active > entry_max) {
        return SPTM_INVALID;
    }

    st = sptm_probe_read_state_u8(profile, fill, ops, profile->state_lock_offset,
                                  &state_lock);
    if (st != SPTM_OK) {
        return st;
    }

    if (profile->has_entry_lock) {
        uint64_t lock_addr;
        st = sptm_addr_entry_field(profile, entry_va,
                                   profile->entry_lock_offset, 1u, &lock_addr);
        if (st != SPTM_OK) {
            return st;
        }
        st = sptm_read8(ops, lock_addr, &entry_lock);
        if (st != SPTM_OK) {
            return st;
        }
    }

    plan->profile = profile;
    plan->sptm_slide = fill->fields[SPTM_FILL_SPTM_SLIDE].value;
    plan->map_global_va = map_global_va;
    plan->state_va = state_va;
    plan->map_ptr = map_ptr_read;
    plan->map_index = (uint32_t)index_read;
    plan->entry_va = entry_va;
    plan->entry_max = entry_max;
    plan->entry_active = entry_active;
    plan->has_entry_lock = profile->has_entry_lock;
    plan->entry_lock = profile->has_entry_lock ? entry_lock : 0;
    plan->state_lock = state_lock;
    return SPTM_OK;
}
