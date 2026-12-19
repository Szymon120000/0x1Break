#include "sptm_profile.h"

#include <string.h>

const sptm_profile sptm_profile_ios_27_0_1 = {
    .name = "SPTM iOS 27.0.1 (24A446) T8110 DART GAPF",
    .ios_major = 27,
    .ios_minor = 0,
    .ios_patch = 1,
    .static_image_base = SPTM_T8110_STATIC_IMAGE_BASE,
    .static_map_global_va = SPTM_T8110_GAPF_MAP_GLOBAL_STATIC_VA,
    .entry_stride = SPTM_T8110_GAPF_ENTRY_STRIDE_2701,
    .entry_max_offset = SPTM_T8110_GAPF_ENTRY_MAX_OFFSET,
    .entry_active_offset = SPTM_T8110_GAPF_ENTRY_ACTIVE_OFFSET,
    .has_entry_lock = false,
    .entry_lock_offset = 0,
    .state_lock_offset = SPTM_T8110_GAPF_STATE_LOCK_OFFSET,
    .state_map_index_offset = SPTM_T8110_GAPF_STATE_MAP_INDEX_OFFSET,
    .enable_static_va = UINT64_C(0xfffffff0270c5d34),
    .disable_static_va = UINT64_C(0xfffffff0270c7620),
    /* No UNGANG_GAPF string/entry: 27.0.1 class-6 table has 41 entries,
     * index 39 is SID_TRANSLATION_DISABLED and index 40 is CPUTRACE. */
    .violation_class = 0,
    .violation_index = 0,
    .violation_string = NULL
};

const sptm_profile sptm_profile_ios_27_2_1 = {
    .name = "SPTM iOS 27.2.1 T8110 DART GAPF",
    .ios_major = 27,
    .ios_minor = 2,
    .ios_patch = 1,
    .static_image_base = SPTM_T8110_STATIC_IMAGE_BASE,
    .static_map_global_va = SPTM_T8110_GAPF_MAP_GLOBAL_STATIC_VA,
    .entry_stride = SPTM_T8110_GAPF_ENTRY_STRIDE_2721,
    .entry_max_offset = SPTM_T8110_GAPF_ENTRY_MAX_OFFSET,
    .entry_active_offset = SPTM_T8110_GAPF_ENTRY_ACTIVE_OFFSET,
    .has_entry_lock = true,
    .entry_lock_offset = SPTM_T8110_GAPF_ENTRY_LOCK_OFFSET,
    .state_lock_offset = SPTM_T8110_GAPF_STATE_LOCK_OFFSET,
    .state_map_index_offset = SPTM_T8110_GAPF_STATE_MAP_INDEX_OFFSET,
    .enable_static_va = UINT64_C(0xfffffff0270c68f8),
    .disable_static_va = UINT64_C(0xfffffff0270c8364),
    /* Static mapping: class-6 descriptor 0xfffffff027091440 resolves to
     * string table 0xfffffff02701f270; index 40 is UNGANG_GAPF_RACE.
     * Descriptor flag byte [+0] is zero in file images; runtime dispatch
     * initialization is unresolved. */
    .violation_class = SPTM_T8110_VIOLATION_CLASS_2721,
    .violation_index = SPTM_T8110_VIOLATION_INDEX_2721,
    .violation_string = SPTM_T8110_VIOLATION_STRING_2721
};

static const sptm_profile *const sptm_profiles[] = {
    &sptm_profile_ios_27_0_1,
    &sptm_profile_ios_27_2_1
};

const sptm_profile *sptm_profile_by_ios(uint32_t major, uint32_t minor,
                                        uint32_t patch)
{
    size_t i;

    for (i = 0; i < sizeof(sptm_profiles) / sizeof(sptm_profiles[0]); ++i) {
        const sptm_profile *p = sptm_profiles[i];
        if (p->ios_major == major && p->ios_minor == minor &&
            p->ios_patch == patch) {
            return p;
        }
    }
    return NULL;
}

const sptm_profile *sptm_profile_by_name(const char *name)
{
    size_t i;

    if (name == NULL) {
        return NULL;
    }
    for (i = 0; i < sizeof(sptm_profiles) / sizeof(sptm_profiles[0]); ++i) {
        const sptm_profile *p = sptm_profiles[i];
        if (strcmp(p->name, name) == 0) {
            return p;
        }
    }
    return NULL;
}

bool sptm_profile_is_valid(const sptm_profile *profile)
{
    uint64_t map_offset;

    if (profile == NULL || profile->name == NULL || profile->name[0] == '\0') {
        return false;
    }
    if (!sptm_is_kernel_va(profile->static_image_base) ||
        !sptm_is_aligned(profile->static_image_base, UINT64_C(0x1000))) {
        return false;
    }
    if (!sptm_is_kernel_va(profile->static_map_global_va) ||
        profile->static_map_global_va <= profile->static_image_base) {
        return false;
    }
    map_offset =
        profile->static_map_global_va - profile->static_image_base;
    if (map_offset != SPTM_T8110_GAPF_MAP_GLOBAL_STATIC_OFFSET) {
        return false;
    }

    if (profile->entry_stride <
            SPTM_T8110_GAPF_ENTRY_ACTIVE_OFFSET + 2u ||
        (profile->entry_stride % 8u) != 0) {
        return false;
    }
    if (profile->entry_max_offset > profile->entry_stride - 2u ||
        profile->entry_active_offset > profile->entry_stride - 2u) {
        return false;
    }
    if (profile->has_entry_lock) {
        if (profile->entry_lock_offset == 0 ||
            profile->entry_lock_offset > profile->entry_stride - 1u) {
            return false;
        }
    } else if (profile->entry_lock_offset != 0) {
        return false;
    }
    if (profile->state_lock_offset == 0 ||
        profile->state_map_index_offset == 0 ||
        profile->state_lock_offset > UINT32_C(0xffff) ||
        profile->state_map_index_offset > UINT32_C(0xffff)) {
        return false;
    }
    if (!sptm_is_kernel_va(profile->enable_static_va) ||
        !sptm_is_kernel_va(profile->disable_static_va)) {
        return false;
    }
    if (profile->violation_string != NULL) {
        if (profile->violation_string[0] == '\0' ||
            profile->violation_class == 0) {
            return false;
        }
    } else if (profile->violation_class != 0 ||
               profile->violation_index != 0) {
        return false;
    }
    return true;
}

sptm_status_t sptm_addr_add(uint64_t base, uint64_t offset, uint64_t *out)
{
    if (out == NULL) {
        return SPTM_INVALID;
    }
    if (base > UINT64_MAX - offset) {
        return SPTM_OVERFLOW;
    }
    *out = base + offset;
    return SPTM_OK;
}

sptm_status_t sptm_addr_mul(uint64_t index, uint64_t stride, uint64_t *out)
{
    if (out == NULL) {
        return SPTM_INVALID;
    }
    if (stride != 0 && index > UINT64_MAX / stride) {
        return SPTM_OVERFLOW;
    }
    *out = index * stride;
    return SPTM_OK;
}

sptm_status_t sptm_addr_map_global(const sptm_profile *profile,
                                   uint64_t slide, uint64_t *out)
{
    uint64_t result;
    sptm_status_t st;

    if (out == NULL || !sptm_profile_is_valid(profile)) {
        return SPTM_INVALID;
    }
    if (!sptm_is_aligned(slide, UINT64_C(0x1000))) {
        return SPTM_INVALID;
    }
    st = sptm_addr_add(profile->static_map_global_va, slide, &result);
    if (st != SPTM_OK) {
        return st;
    }
    if (!sptm_is_kernel_va(result)) {
        return SPTM_INVALID;
    }
    *out = result;
    return SPTM_OK;
}

sptm_status_t sptm_addr_map_entry(const sptm_profile *profile,
                                  uint64_t map_ptr, uint32_t index,
                                  uint64_t *out)
{
    uint64_t rel;
    uint64_t result;
    sptm_status_t st;

    if (out == NULL || !sptm_profile_is_valid(profile)) {
        return SPTM_INVALID;
    }
    if (!sptm_is_kernel_va(map_ptr)) {
        return SPTM_INVALID;
    }
    if (!sptm_is_aligned(map_ptr, SPTM_KRW_ALIGNMENT)) {
        return SPTM_UNALIGNED;
    }
    if (index > SPTM_MAP_INDEX_MAX) {
        return SPTM_BAD_INDEX;
    }
    st = sptm_addr_mul((uint64_t)index, (uint64_t)profile->entry_stride,
                       &rel);
    if (st != SPTM_OK) {
        return st;
    }
    st = sptm_addr_add(map_ptr, rel, &result);
    if (st != SPTM_OK) {
        return st;
    }
    if (!sptm_is_kernel_va(result) ||
        !sptm_is_aligned(result, SPTM_KRW_ALIGNMENT)) {
        return SPTM_INVALID;
    }
    *out = result;
    return SPTM_OK;
}

static sptm_status_t sptm_addr_field_common(uint64_t base, uint32_t offset,
                                            uint32_t width, uint64_t *out)
{
    uint64_t result;
    sptm_status_t st;

    if (out == NULL) {
        return SPTM_INVALID;
    }
    if (width != 1u && width != 2u && width != 4u && width != 8u) {
        return SPTM_INVALID;
    }
    if (base == 0 || !sptm_is_kernel_va(base)) {
        return SPTM_INVALID;
    }
    if (!sptm_is_aligned(base, SPTM_KRW_ALIGNMENT)) {
        return SPTM_UNALIGNED;
    }
    st = sptm_addr_add(base, (uint64_t)offset, &result);
    if (st != SPTM_OK) {
        return st;
    }
    if (!sptm_is_kernel_va(result)) {
        return SPTM_INVALID;
    }
    if (!sptm_is_aligned(result, (uint64_t)width)) {
        return SPTM_UNALIGNED;
    }
    *out = result;
    return SPTM_OK;
}

sptm_status_t sptm_addr_state_field(const sptm_profile *profile,
                                    uint64_t state_va, uint32_t offset,
                                    uint32_t width, uint64_t *out)
{
    if (!sptm_profile_is_valid(profile)) {
        return SPTM_INVALID;
    }
    return sptm_addr_field_common(state_va, offset, width, out);
}

sptm_status_t sptm_addr_entry_field(const sptm_profile *profile,
                                    uint64_t entry_va, uint32_t offset,
                                    uint32_t width, uint64_t *out)
{
    if (!sptm_profile_is_valid(profile)) {
        return SPTM_INVALID;
    }
    return sptm_addr_field_common(entry_va, offset, width, out);
}
