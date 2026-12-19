#include "sptm_gapf_model.h"

#include <stddef.h>
#include <string.h>

typedef struct resolved_inputs {
    uint64_t state_va;
    uint64_t map_slot_va;
    uint8_t token;
} resolved_inputs;

static int add_checked(uint64_t base, uint64_t off, uint64_t *out)
{
    if (base > UINT64_MAX - off) {
        return 0;
    }
    *out = base + off;
    return 1;
}

uint32_t sptm_gapf_profile_stride(sptm_profile profile)
{
    if (profile == SPTM_PROFILE_2701) {
        return SPTM_GAPF_STRIDE_2701;
    }
    if (profile == SPTM_PROFILE_2721) {
        return SPTM_GAPF_STRIDE_2721;
    }
    return 0;
}

void sptm_gapf_config_init(sptm_gapf_config *cfg, sptm_profile profile)
{
    if (!cfg) {
        return;
    }
    memset(cfg, 0, sizeof(*cfg));
    cfg->profile = profile;
    cfg->allow_synthetic_fixtures = 0;
    sptm_fill_init_unset(&cfg->map_slot_va, "map_slot_va",
                         SPTM_FILL_DERIV_MAP_SLOT_VA);
}

void sptm_gapf_state_init(sptm_gapf_state *state, const char *label)
{
    if (!state) {
        return;
    }
    memset(state, 0, sizeof(*state));
    state->label = label;
    sptm_fill_init_unset(&state->state_va, "state_va",
                         SPTM_FILL_DERIV_STATE_VA);
    sptm_fill_init_unset(&state->s3_6_c15_c8_0, "s3_6_c15_c8_0",
                         SPTM_FILL_DERIV_S3_C8);
    sptm_fill_init_unset(&state->s3_6_c15_c11_1_byte,
                         "s3_6_c15_c11_1_byte",
                         SPTM_FILL_DERIV_S3_C11_BYTE);
}

void sptm_gapf_model_set_hook(sptm_model *model, sptm_model_hook_fn hook,
                              void *user)
{
    if (!model) {
        return;
    }
    model->hook = hook;
    model->hook_user = user;
    model->hook_depth = 0;
}

void sptm_gapf_model_clear_stats(sptm_model *model)
{
    if (!model) {
        return;
    }
    model->last_violation_code = 0;
    model->last_violation_class = 0;
    model->last_violation_index = 0;
    model->last_violation_name = NULL;
    model->violation_count = 0;
    model->panic_count = 0;
    model->config_skip_count = 0;
    model->config_inconsistency_count = 0;
    model->state_lock_busy_count = 0;
    model->counter_zero_count = 0;
    model->lock_mismatch_count = 0;
    model->underflow_count = 0;
}

sptm_status sptm_gapf_model_init(sptm_model *model, const sptm_gapf_config *cfg)
{
    if (!model || !cfg) {
        return SPTM_ERR_INVALID;
    }
    if (cfg->profile != SPTM_PROFILE_2701 &&
        cfg->profile != SPTM_PROFILE_2721) {
        return SPTM_ERR_INVALID;
    }
    if (!cfg->krw.read64 || !cfg->krw.write64) {
        return SPTM_ERR_INVALID;
    }
    memset(model, 0, sizeof(*model));
    model->cfg = *cfg;
    model->hook = NULL;
    model->hook_user = NULL;
    model->hook_depth = 0;
    sptm_gapf_model_clear_stats(model);
    return SPTM_OK;
}

static sptm_status resolve_inputs(const sptm_model *model,
                                  const sptm_gapf_state *state,
                                  resolved_inputs *resolved)
{
    uint64_t map_slot;
    uint64_t state_va;
    uint64_t c8;
    uint64_t byte_val;
    int allow_synthetic;
    sptm_status st;

    if (!model || !state || !resolved) {
        return SPTM_ERR_INVALID;
    }
    if (model->cfg.profile != SPTM_PROFILE_2701 &&
        model->cfg.profile != SPTM_PROFILE_2721) {
        return SPTM_ERR_INVALID;
    }
    if (!model->cfg.krw.read64 || !model->cfg.krw.write64) {
        return SPTM_ERR_INVALID;
    }
    allow_synthetic = model->cfg.allow_synthetic_fixtures ? 1 : 0;

    st = sptm_fill_require(&model->cfg.map_slot_va, allow_synthetic, 1,
                           &map_slot);
    if (st != SPTM_OK) {
        return st;
    }
    if ((map_slot & 7u) != 0) {
        return SPTM_ERR_FILL_INVALID;
    }

    st = sptm_fill_require(&state->state_va, allow_synthetic, 1, &state_va);
    if (st != SPTM_OK) {
        return st;
    }
    if ((state_va & 7u) != 0 || state_va > UINT64_MAX - 0xc18u) {
        return SPTM_ERR_FILL_INVALID;
    }

    st = sptm_fill_require(&state->s3_6_c15_c8_0, allow_synthetic, 1, &c8);
    if (st != SPTM_OK) {
        return st;
    }
    (void)c8;

    st = sptm_fill_require(&state->s3_6_c15_c11_1_byte, allow_synthetic, 0,
                           &byte_val);
    if (st != SPTM_OK) {
        return st;
    }
    if (byte_val > 0xffu) {
        return SPTM_ERR_FILL_INVALID;
    }

    resolved->state_va = state_va;
    resolved->map_slot_va = map_slot;
    /* ldrb at S3_6_C15_C11_1+0x14b8; token = 1 | (byte << 1), byte CAS. */
    resolved->token = (uint8_t)(1u | ((uint32_t)byte_val << 1));
    return SPTM_OK;
}

static sptm_status fire_hook(sptm_model *model, sptm_hook_phase phase)
{
    sptm_status st;

    if (!model->hook || model->hook_depth > 0u) {
        return SPTM_OK;
    }
    model->hook_depth++;
    st = model->hook(model, phase, model->hook_user);
    model->hook_depth--;
    return st;
}

static sptm_status acquire_byte_lock(const sptm_model *model, uint64_t lock_va,
                                     uint8_t token, int *busy)
{
    uint8_t current = 0;
    sptm_status st;

    if (busy) {
        *busy = 0;
    }
    st = sptm_krw_read8(&model->cfg.krw, lock_va, &current);
    if (st != SPTM_OK) {
        return st;
    }
    if (current != 0u) {
        if (busy) {
            *busy = 1;
        }
        return SPTM_ERR_LOCK_BUSY;
    }
    return sptm_krw_write8(&model->cfg.krw, lock_va, token);
}

static sptm_status release_byte_lock(sptm_model *model, uint64_t lock_va,
                                     uint8_t token)
{
    uint8_t current = 0;
    sptm_status st;

    st = sptm_krw_read8(&model->cfg.krw, lock_va, &current);
    if (st != SPTM_OK) {
        return st;
    }
    if (current != token) {
        model->lock_mismatch_count++;
        return SPTM_ERR_LOCK_MISMATCH;
    }
    return sptm_krw_write8(&model->cfg.krw, lock_va, 0u);
}

static void report_gapf_race(sptm_model *model, sptm_gapf_op_result *result)
{
    /* 27.2.1 violation path 0xfffffff0270c8004: class 6, index 40. */
    model->violation_count++;
    model->last_violation_code = SPTM_GAPF_VIOLATION_CODE_2721;
    model->last_violation_class = SPTM_GAPF_VIOLATION_CLASS;
    model->last_violation_index = SPTM_GAPF_VIOLATION_INDEX_2721;
    model->last_violation_name = SPTM_GAPF_VIOLATION_NAME_2721;
    if (result) {
        result->violation_reported = 1;
    }
}

static sptm_status cleanup_locks(sptm_model *model, uint64_t entry_lock_va,
                                 int *entry_held, uint64_t state_lock_va,
                                 int *state_held, uint8_t token,
                                 sptm_status status)
{
    if (*entry_held) {
        sptm_status rel = release_byte_lock(model, entry_lock_va, token);
        *entry_held = 0;
        if (status == SPTM_OK && rel != SPTM_OK) {
            status = rel;
        }
        if (status == SPTM_OK && rel == SPTM_OK) {
            sptm_status h = fire_hook(model, SPTM_HOOK_AFTER_ENTRY_LOCK_RELEASE);
            if (h != SPTM_OK) {
                status = h;
            }
        }
    }
    if (*state_held) {
        sptm_status h = fire_hook(model, SPTM_HOOK_BEFORE_STATE_LOCK_RELEASE);
        sptm_status rel;
        if (status == SPTM_OK && h != SPTM_OK) {
            status = h;
        }
        rel = release_byte_lock(model, state_lock_va, token);
        *state_held = 0;
        if (status == SPTM_OK && rel != SPTM_OK) {
            status = rel;
        }
    }
    return status;
}

static sptm_status read_map_entry_addresses(const sptm_model *model,
                                            const resolved_inputs *resolved,
                                            uint64_t state_va,
                                            uint64_t *entry_va_out,
                                            uint64_t *entry_lock_va_out)
{
    uint64_t index_va;
    uint64_t map_ptr = 0;
    uint64_t entry_va;
    uint64_t entry_lock_va = 0;
    uint64_t stride;
    uint64_t entry_off;
    uint8_t index = 0;
    sptm_status st;

    if (!add_checked(state_va, SPTM_GAPF_STATE_MAP_INDEX_OFF, &index_va)) {
        return SPTM_ERR_OVERFLOW;
    }
    st = sptm_krw_read8(&model->cfg.krw, index_va, &index);
    if (st != SPTM_OK) {
        return st;
    }
    st = sptm_krw_read64(&model->cfg.krw, resolved->map_slot_va, &map_ptr);
    if (st != SPTM_OK) {
        return st;
    }
    /* The global slot holds a runtime heap pointer (FILL; zero in image). */
    if (map_ptr == 0 || (map_ptr & 7u) != 0) {
        return SPTM_ERR_INVALID;
    }
    stride = sptm_gapf_profile_stride(model->cfg.profile);
    if (stride == 0) {
        return SPTM_ERR_INVALID;
    }
    entry_off = (uint64_t)index * stride;
    if (!add_checked(map_ptr, entry_off, &entry_va)) {
        return SPTM_ERR_OVERFLOW;
    }
    if (model->cfg.profile == SPTM_PROFILE_2721) {
        if (!add_checked(entry_va, SPTM_GAPF_ENTRY_LOCK_OFF, &entry_lock_va)) {
            return SPTM_ERR_OVERFLOW;
        }
    }
    *entry_va_out = entry_va;
    *entry_lock_va_out = entry_lock_va;
    return SPTM_OK;
}

sptm_status sptm_gapf_enable(sptm_model *model, const sptm_gapf_state *state,
                             sptm_gapf_op_result *result)
{
    sptm_gapf_op_result local;
    resolved_inputs resolved;
    uint64_t state_lock_va;
    uint64_t gate_va;
    uint64_t entry_va = 0;
    uint64_t entry_lock_va = 0;
    uint8_t gate = 0;
    uint8_t token;
    int state_held = 0;
    int entry_held = 0;
    int busy = 0;
    sptm_status st;

    memset(&local, 0, sizeof(local));
    if (result) {
        memset(result, 0, sizeof(*result));
    } else {
        result = &local;
    }
    if (!model || !state) {
        return SPTM_ERR_INVALID;
    }
    st = resolve_inputs(model, state, &resolved);
    if (st != SPTM_OK) {
        return st;
    }
    token = resolved.token;
    if (!add_checked(resolved.state_va, SPTM_GAPF_STATE_LOCK_OFF,
                     &state_lock_va) ||
        !add_checked(resolved.state_va, SPTM_GAPF_STATE_CONFIG_GATE_OFF,
                     &gate_va)) {
        return SPTM_ERR_OVERFLOW;
    }

    st = acquire_byte_lock(model, state_lock_va, token, &busy);
    if (st == SPTM_ERR_LOCK_BUSY) {
        model->state_lock_busy_count++;
        result->state_lock_busy = 1;
        return SPTM_ERR_LOCK_BUSY;
    }
    if (st != SPTM_OK) {
        return st;
    }
    state_held = 1;

    st = fire_hook(model, SPTM_HOOK_AFTER_STATE_LOCK_ACQUIRE);
    if (st != SPTM_OK) {
        goto cleanup;
    }

    st = sptm_krw_read8(&model->cfg.krw, gate_va, &gate);
    if (st != SPTM_OK) {
        goto cleanup;
    }
    if ((gate & SPTM_GAPF_STATE_CONFIG_GATE_BIT) == 0u) {
        model->config_skip_count++;
        result->gate_skipped = 1;
        st = SPTM_OK;
        goto cleanup;
    }

    st = read_map_entry_addresses(model, &resolved, resolved.state_va,
                                  &entry_va, &entry_lock_va);
    if (st != SPTM_OK) {
        goto cleanup;
    }

    if (model->cfg.profile == SPTM_PROFILE_2721) {
        st = acquire_byte_lock(model, entry_lock_va, token, &busy);
        if (st == SPTM_ERR_LOCK_BUSY) {
            report_gapf_race(model, result);
            st = SPTM_ERR_VIOLATION;
            goto cleanup;
        }
        if (st != SPTM_OK) {
            goto cleanup;
        }
        entry_held = 1;
        st = fire_hook(model, SPTM_HOOK_AFTER_ENTRY_LOCK_ACQUIRE);
        if (st != SPTM_OK) {
            goto cleanup;
        }
        /* 27.2.1 re-reads state+0xc10 after the entry lock (0x6c40). */
        st = sptm_krw_read8(&model->cfg.krw, gate_va, &gate);
        if (st != SPTM_OK) {
            goto cleanup;
        }
        if ((gate & SPTM_GAPF_STATE_CONFIG_GATE_BIT) == 0u) {
            /* 0x6c40..0x6c44 -> 0x7e90: inconsistency reporter is noreturn. */
            model->config_inconsistency_count++;
            model->panic_count++;
            result->config_inconsistency = 1;
            st = SPTM_ERR_PANIC;
            goto cleanup;
        }
    }

    {
        uint16_t active = 0;
        uint16_t limit = 0;

        st = sptm_krw_read16(&model->cfg.krw,
                             entry_va + SPTM_GAPF_ENTRY_ACTIVE_OFF, &active);
        if (st != SPTM_OK) {
            goto cleanup;
        }
        result->old_active = active;
        st = fire_hook(model, SPTM_HOOK_AFTER_COUNT_LOAD);
        if (st != SPTM_OK) {
            goto cleanup;
        }

        if (model->cfg.profile == SPTM_PROFILE_2701) {
            uint16_t new_active = (uint16_t)(active + 1u);
            st = sptm_krw_write16(&model->cfg.krw,
                                  entry_va + SPTM_GAPF_ENTRY_ACTIVE_OFF,
                                  new_active);
            if (st != SPTM_OK) {
                goto cleanup;
            }
            result->counter_updated = 1;
            result->new_active = new_active;
            st = fire_hook(model, SPTM_HOOK_AFTER_COUNT_STORE);
            if (st != SPTM_OK) {
                goto cleanup;
            }
            st = sptm_krw_read16(&model->cfg.krw,
                                 entry_va + SPTM_GAPF_ENTRY_LIMIT_OFF,
                                 &limit);
            if (st != SPTM_OK) {
                goto cleanup;
            }
            result->limit = limit;
            /* 27.0.1 stores first then compares max < new (0x6044..0x6058). */
            if (limit < new_active) {
                model->panic_count++;
                st = SPTM_ERR_PANIC;
                goto cleanup;
            }
            st = SPTM_OK;
        } else {
            st = sptm_krw_read16(&model->cfg.krw,
                                 entry_va + SPTM_GAPF_ENTRY_LIMIT_OFF,
                                 &limit);
            if (st != SPTM_OK) {
                goto cleanup;
            }
            result->limit = limit;
            /* 27.2.1 checks old >= max before storing (0x6c5c..0x6c70). */
            if (active >= limit) {
                model->panic_count++;
                st = SPTM_ERR_PANIC;
                goto cleanup;
            }
            {
                uint16_t new_active = (uint16_t)(active + 1u);
                st = sptm_krw_write16(&model->cfg.krw,
                                      entry_va + SPTM_GAPF_ENTRY_ACTIVE_OFF,
                                      new_active);
                if (st != SPTM_OK) {
                    goto cleanup;
                }
                result->counter_updated = 1;
                result->new_active = new_active;
            }
            st = fire_hook(model, SPTM_HOOK_AFTER_COUNT_STORE);
            if (st != SPTM_OK) {
                goto cleanup;
            }
            st = SPTM_OK;
        }
    }

cleanup:
    st = cleanup_locks(model, entry_lock_va, &entry_held, state_lock_va,
                       &state_held, token, st);
    return st;
}

sptm_status sptm_gapf_disable(sptm_model *model, const sptm_gapf_state *state,
                              sptm_gapf_op_result *result)
{
    sptm_gapf_op_result local;
    resolved_inputs resolved;
    uint64_t state_lock_va;
    uint64_t gate_va;
    uint64_t entry_va = 0;
    uint64_t entry_lock_va = 0;
    uint8_t gate = 0;
    uint8_t token;
    int state_held = 0;
    int entry_held = 0;
    int busy = 0;
    sptm_status st;

    memset(&local, 0, sizeof(local));
    if (result) {
        memset(result, 0, sizeof(*result));
    } else {
        result = &local;
    }
    if (!model || !state) {
        return SPTM_ERR_INVALID;
    }
    st = resolve_inputs(model, state, &resolved);
    if (st != SPTM_OK) {
        return st;
    }
    token = resolved.token;
    if (!add_checked(resolved.state_va, SPTM_GAPF_STATE_LOCK_OFF,
                     &state_lock_va) ||
        !add_checked(resolved.state_va, SPTM_GAPF_STATE_CONFIG_GATE_OFF,
                     &gate_va)) {
        return SPTM_ERR_OVERFLOW;
    }

    st = acquire_byte_lock(model, state_lock_va, token, &busy);
    if (st == SPTM_ERR_LOCK_BUSY) {
        model->state_lock_busy_count++;
        result->state_lock_busy = 1;
        return SPTM_ERR_LOCK_BUSY;
    }
    if (st != SPTM_OK) {
        return st;
    }
    state_held = 1;

    st = fire_hook(model, SPTM_HOOK_AFTER_STATE_LOCK_ACQUIRE);
    if (st != SPTM_OK) {
        goto cleanup;
    }

    st = sptm_krw_read8(&model->cfg.krw, gate_va, &gate);
    if (st != SPTM_OK) {
        goto cleanup;
    }
    if ((gate & SPTM_GAPF_STATE_CONFIG_GATE_BIT) == 0u) {
        model->config_skip_count++;
        result->gate_skipped = 1;
        st = SPTM_OK;
        goto cleanup;
    }

    st = read_map_entry_addresses(model, &resolved, resolved.state_va,
                                  &entry_va, &entry_lock_va);
    if (st != SPTM_OK) {
        goto cleanup;
    }

    if (model->cfg.profile == SPTM_PROFILE_2721) {
        st = acquire_byte_lock(model, entry_lock_va, token, &busy);
        if (st == SPTM_ERR_LOCK_BUSY) {
            report_gapf_race(model, result);
            st = SPTM_ERR_VIOLATION;
            goto cleanup;
        }
        if (st != SPTM_OK) {
            goto cleanup;
        }
        entry_held = 1;
        st = fire_hook(model, SPTM_HOOK_AFTER_ENTRY_LOCK_ACQUIRE);
        if (st != SPTM_OK) {
            goto cleanup;
        }
        /* 27.2.1 disable gate re-check at 0x8918 -> 0x8e54. */
        st = sptm_krw_read8(&model->cfg.krw, gate_va, &gate);
        if (st != SPTM_OK) {
            goto cleanup;
        }
        if ((gate & SPTM_GAPF_STATE_CONFIG_GATE_BIT) == 0u) {
            /* 0x8918..0x891c -> 0x8e54: inconsistency reporter is noreturn. */
            model->config_inconsistency_count++;
            model->panic_count++;
            result->config_inconsistency = 1;
            st = SPTM_ERR_PANIC;
            goto cleanup;
        }
    }

    {
        uint16_t active = 0;

        st = sptm_krw_read16(&model->cfg.krw,
                             entry_va + SPTM_GAPF_ENTRY_ACTIVE_OFF, &active);
        if (st != SPTM_OK) {
            goto cleanup;
        }
        result->old_active = active;

        if (model->cfg.profile == SPTM_PROFILE_2701) {
            uint16_t new_active;
            st = fire_hook(model, SPTM_HOOK_AFTER_COUNT_LOAD);
            if (st != SPTM_OK) {
                goto cleanup;
            }
            /* 27.0.1 ldrh/sub/strh with no zero check (0x7b9c..0x7ba4). */
            if (active == 0u) {
                model->underflow_count++;
                result->underflow_occurred = 1;
            }
            new_active = (uint16_t)(active - 1u);
            st = sptm_krw_write16(&model->cfg.krw,
                                  entry_va + SPTM_GAPF_ENTRY_ACTIVE_OFF,
                                  new_active);
            if (st != SPTM_OK) {
                goto cleanup;
            }
            result->counter_updated = 1;
            result->new_active = new_active;
            st = fire_hook(model, SPTM_HOOK_AFTER_COUNT_STORE);
            if (st != SPTM_OK) {
                goto cleanup;
            }
            st = SPTM_OK;
        } else {
            /* 27.2.1 checks count==0 before subtracting (0x8934 -> 0x8e78). */
            if (active == 0u) {
                model->counter_zero_count++;
                model->panic_count++;
                st = SPTM_ERR_COUNTER_ZERO;
                goto cleanup;
            }
            st = fire_hook(model, SPTM_HOOK_AFTER_COUNT_LOAD);
            if (st != SPTM_OK) {
                goto cleanup;
            }
            {
                uint16_t new_active = (uint16_t)(active - 1u);
                st = sptm_krw_write16(&model->cfg.krw,
                                      entry_va + SPTM_GAPF_ENTRY_ACTIVE_OFF,
                                      new_active);
                if (st != SPTM_OK) {
                    goto cleanup;
                }
                result->counter_updated = 1;
                result->new_active = new_active;
            }
            st = fire_hook(model, SPTM_HOOK_AFTER_COUNT_STORE);
            if (st != SPTM_OK) {
                goto cleanup;
            }
            st = SPTM_OK;
        }
    }

cleanup:
    st = cleanup_locks(model, entry_lock_va, &entry_held, state_lock_va,
                       &state_held, token, st);
    return st;
}
