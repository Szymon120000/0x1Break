/*
 * sptm_profile.h - static SPTM 27.0.1 / 27.2.1 T8110 DART GAPF layout evidence.
 *
 * All values in this header are static analysis facts extracted from the
 * supplied SPTM images / disassembly.  They are link-time virtual addresses,
 * not runtime addresses.  Runtime addresses require an SPTM KASLR slide that
 * this project does NOT obtain.
 *
 * Evidence summary (see sptm/device/README.md):
 *   - T8110 DART GAPF map global static VA 0xfffffff027101380 (file value 0).
 *   - state map index byte at state+0xc16 (ldrb).
 *   - state lock byte at state+0xbf7.
 *   - 27.0.1 map entry stride 0x10; max u16 at +0xc; active u16 at +0xe;
 *     no per-entry lock.
 *   - 27.2.1 map entry stride 0x18; max u16 at +0xc; active u16 at +0xe;
 *     per-entry lock byte at +0x10.
 *   - SPTM enable/disable static function VAs as listed below.
 */
#ifndef SPTM_PROFILE_H
#define SPTM_PROFILE_H

#include <stdbool.h>
#include <stdint.h>

#include "sptm_krw.h"

#ifdef __cplusplus
extern "C" {
#endif

/* Known static constants (NOT FILL values). */
#define SPTM_T8110_GAPF_STATE_LOCK_OFFSET UINT32_C(0x0bf7)
#define SPTM_T8110_GAPF_STATE_MAP_INDEX_OFFSET UINT32_C(0x0c16)
#define SPTM_T8110_GAPF_GATE_OFFSET UINT32_C(0x0c10)
#define SPTM_T8110_GAPF_STATE_MODE_OFFSET UINT32_C(0x0bf4)
#define SPTM_T8110_GAPF_STATE_LIFECYCLE_OFFSET UINT32_C(0x0bf8)
#define SPTM_T8110_GAPF_STATE_RETENTION_OFFSET UINT32_C(0x0bfb)
#define SPTM_T8110_GAPF_STATE_NO_SLEEP_OFFSET UINT32_C(0x0bfc)
#define SPTM_T8110_GAPF_STATE_SK_IN_USE_OFFSET UINT32_C(0x0c0e)
#define SPTM_T8110_GAPF_STATE_INSTANCE_COUNT_OFFSET UINT32_C(0x0bbc)
#define SPTM_T8110_GAPF_STATE_SECONDARY_COUNT_OFFSET UINT32_C(0x0bc0)
#define SPTM_T8110_GAPF_STATE_PENDING_MASK_OFFSET UINT32_C(0x0c68)
#define SPTM_T8110_GAPF_STATE_INSERVICE_MASK_OFFSET UINT32_C(0x0c6a)
#define SPTM_T8110_GAPF_STATE_CURRENT_SLOT_OFFSET UINT32_C(0x0c6c)
#define SPTM_T8110_GAPF_ENTRY_KEY_OFFSET UINT32_C(0x0000)
#define SPTM_T8110_GAPF_ENTRY_MATCH_OFFSET UINT32_C(0x0008)
#define SPTM_T8110_GAPF_ENTRY_MAX_OFFSET UINT32_C(0x000c)
#define SPTM_T8110_GAPF_ENTRY_ACTIVE_OFFSET UINT32_C(0x000e)
#define SPTM_T8110_GAPF_ENTRY_LOCK_OFFSET UINT32_C(0x0010)
#define SPTM_T8110_GAPF_ENTRY_STRIDE_2701 UINT32_C(0x0010)
#define SPTM_T8110_GAPF_ENTRY_STRIDE_2721 UINT32_C(0x0018)

/* Link-time Mach-O __TEXT vmaddr (both supplied images). */
#define SPTM_T8110_STATIC_IMAGE_BASE UINT64_C(0xfffffff027004000)
/* Link-time VA of the T8110 DART GAPF map pointer global. */
#define SPTM_T8110_GAPF_MAP_GLOBAL_STATIC_VA UINT64_C(0xfffffff027101380)
/* static_global - static_image_base = 0xfd380. */
#define SPTM_T8110_GAPF_MAP_GLOBAL_STATIC_OFFSET UINT64_C(0x00000000000fd380)

/* Other static map-init globals, expressed as offsets from static_image_base
 * (not runtime values; file bytes are zero where noted). */
#define SPTM_T8110_GLOBAL_ARENA_BASE_OFFSET UINT64_C(0x00000000000fd358)
#define SPTM_T8110_GLOBAL_ARENA_CURSOR_OFFSET UINT64_C(0x00000000000fd360)
#define SPTM_T8110_GLOBAL_DEBUG_ENABLED_OFFSET UINT64_C(0x00000000000fd368)
#define SPTM_T8110_GLOBAL_GATE_OFFSET UINT64_C(0x00000000000fd369)
#define SPTM_T8110_GLOBAL_PS_WR_DIS_COUNT_OFFSET UINT64_C(0x00000000000fd36c)
#define SPTM_T8110_GLOBAL_COPY_PTR_OFFSET UINT64_C(0x00000000000fd370)
#define SPTM_T8110_GLOBAL_BYTE_378_OFFSET UINT64_C(0x00000000000fd378)
#define SPTM_T8110_GLOBAL_COMPLETION_OFFSET UINT64_C(0x00000000000fd379)
#define SPTM_T8110_GLOBAL_GAPF_COUNT_OFFSET UINT64_C(0x00000000000fd37c)

/* 27.2.1-only GAPF-race violation metadata from static resolver/table evidence:
 * - descriptor table 0xfffffff0270913a0 (stride 0x20), class 6 descriptor at
 *   0xfffffff027091440; word at +8 resolves (+0x60) to class-6 string table
 *   0xfffffff02701f270 (27.0.1: 0xfffffff02701f268, 41 entries, no UNGANG
 *   string, index 40 is CPUTRACE).
 * - 27.2.1 class-6 table index 40 = VIOLATION_T8110_DART_UNGANG_GAPF_RACE.
 * Caveat: descriptor flag byte [descriptor+0] checked by the resolver guard is
 * zero in both file images, so runtime flag initialization and actual runtime
 * dispatch remain unresolved; this is static mapping evidence only. */
#define SPTM_T8110_VIOLATION_CLASS_2721 UINT32_C(6)
#define SPTM_T8110_VIOLATION_INDEX_2721 UINT32_C(40)
#define SPTM_T8110_VIOLATION_STRING_2721 "VIOLATION_T8110_DART_UNGANG_GAPF_RACE"

typedef struct sptm_profile {
    const char *name;
    uint32_t ios_major;
    uint32_t ios_minor;
    uint32_t ios_patch;

    uint64_t static_image_base;
    uint64_t static_map_global_va;

    uint32_t entry_stride;
    uint32_t entry_max_offset;
    uint32_t entry_active_offset;

    bool has_entry_lock;
    uint32_t entry_lock_offset; /* 0 when has_entry_lock is false */

    uint32_t state_lock_offset;
    uint32_t state_map_index_offset;

    uint64_t enable_static_va;
    uint64_t disable_static_va;

    uint32_t violation_class;
    uint32_t violation_index;
    const char *violation_string; /* NULL when not evidenced */
} sptm_profile;

extern const sptm_profile sptm_profile_ios_27_0_1;
extern const sptm_profile sptm_profile_ios_27_2_1;

const sptm_profile *sptm_profile_by_ios(uint32_t major, uint32_t minor,
                                        uint32_t patch);
const sptm_profile *sptm_profile_by_name(const char *name);

/* Structural validation of a profile descriptor.  This does not prove the
 * static evidence; it only rejects internally inconsistent descriptors. */
bool sptm_profile_is_valid(const sptm_profile *profile);

/* Checked address arithmetic.  Overflow is SPTM_OVERFLOW, never wraparound. */
sptm_status_t sptm_addr_add(uint64_t base, uint64_t offset, uint64_t *out);
sptm_status_t sptm_addr_mul(uint64_t index, uint64_t stride, uint64_t *out);

/* runtime_map_global = static_map_global_va + slide.
 * slide must be page-aligned; result must be a canonical kernel VA. */
sptm_status_t sptm_addr_map_global(const sptm_profile *profile,
                                   uint64_t slide, uint64_t *out);

/* entry = map_ptr + index * entry_stride.
 * index is limited to SPTM_MAP_INDEX_MAX because the source byte is ldrb.
 * map_ptr must be nonzero, canonical, 8-byte aligned; result must be too. */
sptm_status_t sptm_addr_map_entry(const sptm_profile *profile,
                                  uint64_t map_ptr, uint32_t index,
                                  uint64_t *out);

/* base + offset, with width in {1,2,4,8}; base must be nonzero canonical and
 * 8-byte aligned; the resulting address must be naturally aligned for width.
 * This is how state+0xbf7 (byte) and entry+0xc/+0xe (u16) are derived. */
sptm_status_t sptm_addr_state_field(const sptm_profile *profile,
                                    uint64_t state_va, uint32_t offset,
                                    uint32_t width, uint64_t *out);
sptm_status_t sptm_addr_entry_field(const sptm_profile *profile,
                                    uint64_t entry_va, uint32_t offset,
                                    uint32_t width, uint64_t *out);

#ifdef __cplusplus
}
#endif

#endif /* SPTM_PROFILE_H */
