/*
 * sptm_probe.h - read-only diagnostic plan for the T8110 DART GAPF map.
 *
 * This layer is strictly read-only.  It reads the SPTM map pointer, the map
 * index, the selected map entry's limit/active fields, the optional 27.2.1
 * per-entry lock byte, and the per-state lock byte.  It performs no writes
 * and has no exploit action.  Any live use requires a concrete validated
 * adapter and device-side validation; neither exists in this skeleton.
 */
#ifndef SPTM_PROBE_H
#define SPTM_PROBE_H

#include <stdbool.h>
#include <stdint.h>

#include "sptm_fill.h"
#include "sptm_krw.h"
#include "sptm_profile.h"

#ifdef __cplusplus
extern "C" {
#endif

typedef struct sptm_probe_plan {
    const sptm_profile *profile;

    uint64_t sptm_slide;
    uint64_t map_global_va; /* static global + validated slide */
    uint64_t state_va;
    uint64_t map_ptr;       /* expected FILL, verified against global read */
    uint32_t map_index;     /* expected FILL, verified against state byte */

    uint64_t entry_va;      /* map_ptr + index * entry_stride */
    uint16_t entry_max;     /* entry + 0xc */
    uint16_t entry_active;  /* entry + 0xe */

    bool has_entry_lock;
    uint8_t entry_lock;     /* entry + 0x10, 27.2.1 only; 0 otherwise */
    uint8_t state_lock;     /* state + 0xbf7 */
} sptm_probe_plan;

/* Build a read-only diagnostic plan.
 *
 * Order of operations:
 *   1. Validate profile structure and all required FILL fields
 *      (SPTM_FILL_MASK_READ) before any backend call.
 *   2. Validate ops callbacks.
 *   3. Read map global via kread64 at static_global + slide; verify it is
 *      canonical, nonzero, aligned, and equals FILL map pointer.
 *   4. Read state+0xc16 with read8; verify it equals FILL map index and is
 *      within the ldrb bound.
 *   5. Compute entry via checked arithmetic; read entry+0xc/+0xe, verify
 *      max != 0, index < max, active <= max.
 *   6. Read state+0xbf7 and, only if the profile has one, entry+0x10.
 *
 * On any failure the plan is zeroed and no kernel write occurs.  Backend
 * errors (SPTM_FAULT, SPTM_RANGE, ...) propagate unchanged. */
sptm_status_t sptm_probe_plan_build(const sptm_profile *profile,
                                    const sptm_fill_config *fill,
                                    const sptm_krw_ops *ops,
                                    sptm_probe_plan *plan);

#ifdef __cplusplus
}
#endif

#endif /* SPTM_PROBE_H */
