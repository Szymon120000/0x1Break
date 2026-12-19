/*
 * Strict host-side tests for the SPTM GAPF static-semantics model.
 *
 * No live kernel access is performed.  All addresses in this file are
 * synthetic host-fixture addresses in a simulated memory buffer and are
 * explicitly marked as SYNTHETIC_TEST FILL values.
 */
#include "sptm_fill.h"
#include "sptm_gapf_model.h"
#include "sptm_krw.h"
#include "sptm_sim_mem.h"

#include <stdint.h>
#include <stdio.h>
#include <string.h>

#define MEM_SIZE 0x8000u
#define BASE_VA 0x40000000ULL
#define OFF_STATE_A 0x0000u
#define OFF_STATE_B 0x1000u
#define OFF_MAP_SLOT 0x2000u
#define OFF_MAP 0x2100u
#define TEST_INDEX 5u
#define TEST_TOKEN_BYTE 0x2au
#define TEST_TOKEN ((uint8_t)(1u | ((uint32_t)TEST_TOKEN_BYTE << 1)))
#define BUFSIZE 0x2000u
#define BUF_BASE 0x80000000ULL

static uint8_t g_mem[MEM_SIZE];
static int g_checks;
static int g_failures;

#define CHECK(cond, msg)                                                       \
    do {                                                                       \
        g_checks++;                                                            \
        if (!(cond)) {                                                         \
            g_failures++;                                                      \
            fprintf(stderr, "FAIL %s:%d: %s\n", __FILE__, __LINE__, (msg));    \
        }                                                                      \
    } while (0)

typedef struct fixture {
    sptm_sim_mem sim;
    sptm_gapf_config cfg;
    sptm_gapf_state state_a;
    sptm_gapf_state state_b;
    sptm_model model;
    uint64_t entry_va;
} fixture;

static uint64_t state_va_for(int which)
{
    return BASE_VA + (which ? OFF_STATE_B : OFF_STATE_A);
}

static uint64_t expected_entry_va(sptm_profile profile)
{
    return BASE_VA + OFF_MAP +
           (uint64_t)TEST_INDEX * (uint64_t)sptm_gapf_profile_stride(profile);
}

static sptm_status fixture_setup(fixture *f, sptm_profile profile,
                                 uint16_t limit, uint16_t active)
{
    uint32_t stride;
    uint64_t state_a = state_va_for(0);
    uint64_t state_b = state_va_for(1);

    memset(f, 0, sizeof(*f));
    stride = sptm_gapf_profile_stride(profile);
    if (stride == 0u) {
        return SPTM_ERR_INVALID;
    }
    sptm_sim_mem_init(&f->sim, g_mem, (uint64_t)sizeof(g_mem), BASE_VA);
    f->entry_va = expected_entry_va(profile);

    /* Synthetic test fixtures, not runtime values. */
    sptm_sim_poke64(&f->sim, BASE_VA + OFF_MAP_SLOT, BASE_VA + OFF_MAP);
    sptm_sim_poke16(&f->sim,
                    f->entry_va + (uint64_t)SPTM_GAPF_ENTRY_LIMIT_OFF, limit);
    sptm_sim_poke16(&f->sim,
                    f->entry_va + (uint64_t)SPTM_GAPF_ENTRY_ACTIVE_OFF, active);
    sptm_sim_poke8(&f->sim,
                   state_a + (uint64_t)SPTM_GAPF_STATE_CONFIG_GATE_OFF, 1u);
    sptm_sim_poke8(&f->sim,
                   state_b + (uint64_t)SPTM_GAPF_STATE_CONFIG_GATE_OFF, 1u);
    sptm_sim_poke8(&f->sim,
                   state_a + (uint64_t)SPTM_GAPF_STATE_MAP_INDEX_OFF,
                   (uint8_t)TEST_INDEX);
    sptm_sim_poke8(&f->sim,
                   state_b + (uint64_t)SPTM_GAPF_STATE_MAP_INDEX_OFF,
                   (uint8_t)TEST_INDEX);

    sptm_gapf_config_init(&f->cfg, profile);
    f->cfg.allow_synthetic_fixtures = 1;
    sptm_fill_set_test_fixture(&f->cfg.map_slot_va,
                               BASE_VA + OFF_MAP_SLOT);
    f->cfg.krw = sptm_sim_mem_krw(&f->sim);

    sptm_gapf_state_init(&f->state_a, "A");
    sptm_fill_set_test_fixture(&f->state_a.state_va, state_a);
    sptm_fill_set_test_fixture(&f->state_a.s3_6_c15_c8_0, 1u);
    sptm_fill_set_test_fixture(&f->state_a.s3_6_c15_c11_1_byte,
                               TEST_TOKEN_BYTE);

    sptm_gapf_state_init(&f->state_b, "B");
    sptm_fill_set_test_fixture(&f->state_b.state_va, state_b);
    sptm_fill_set_test_fixture(&f->state_b.s3_6_c15_c8_0, 1u);
    sptm_fill_set_test_fixture(&f->state_b.s3_6_c15_c11_1_byte,
                               TEST_TOKEN_BYTE);

    return sptm_gapf_model_init(&f->model, &f->cfg);
}

static uint16_t fixture_active(const fixture *f)
{
    return sptm_sim_peek16(&f->sim,
                           f->entry_va +
                               (uint64_t)SPTM_GAPF_ENTRY_ACTIVE_OFF);
}

/* Re-enter the model from a hook to deterministically interleave another op. */
typedef struct reenter_ctx {
    const sptm_gapf_state *other;
    sptm_gapf_op_result other_result;
    sptm_status other_status;
    sptm_hook_phase at;
    int do_disable;
    int fired;
} reenter_ctx;

static sptm_status reenter_hook(sptm_model *model, sptm_hook_phase phase,
                                void *user)
{
    reenter_ctx *ctx = (reenter_ctx *)user;

    if (phase == ctx->at && !ctx->fired) {
        ctx->fired = 1;
        if (ctx->do_disable) {
            ctx->other_status =
                sptm_gapf_disable(model, ctx->other, &ctx->other_result);
        } else {
            ctx->other_status =
                sptm_gapf_enable(model, ctx->other, &ctx->other_result);
        }
    }
    return SPTM_OK;
}

/* Poke one byte at a chosen hook phase (used for mismatch/gate tests). */
typedef struct poke_hook_ctx {
    sptm_sim_mem *sim;
    uint64_t va;
    uint8_t value;
    sptm_hook_phase at;
    int fired;
} poke_hook_ctx;

static sptm_status poke_hook(sptm_model *model, sptm_hook_phase phase,
                             void *user)
{
    poke_hook_ctx *ctx = (poke_hook_ctx *)user;

    (void)model;
    if (phase == ctx->at && !ctx->fired) {
        ctx->fired = 1;
        sptm_sim_poke8(ctx->sim, ctx->va, ctx->value);
    }
    return SPTM_OK;
}

/* Record hook order and verify lock bytes at each modeled step. */
typedef struct trace_ctx {
    sptm_sim_mem *sim;
    sptm_profile profile;
    uint64_t state_va;
    uint64_t entry_va;
    uint8_t token;
    sptm_hook_phase phases[16];
    int nphases;
    int errors;
} trace_ctx;

static sptm_status trace_hook(sptm_model *model, sptm_hook_phase phase,
                              void *user)
{
    trace_ctx *ctx = (trace_ctx *)user;
    uint8_t state_lock;
    uint8_t entry_lock = 0u;

    (void)model;
    if (ctx->nphases < (int)(sizeof(ctx->phases) / sizeof(ctx->phases[0]))) {
        ctx->phases[ctx->nphases++] = phase;
    }
    state_lock =
        sptm_sim_peek8(ctx->sim,
                       ctx->state_va + (uint64_t)SPTM_GAPF_STATE_LOCK_OFF);
    if (ctx->profile == SPTM_PROFILE_2721) {
        entry_lock =
            sptm_sim_peek8(ctx->sim,
                           ctx->entry_va +
                               (uint64_t)SPTM_GAPF_ENTRY_LOCK_OFF);
    }

    switch (phase) {
    case SPTM_HOOK_AFTER_STATE_LOCK_ACQUIRE:
        if (state_lock != ctx->token || entry_lock != 0u) {
            ctx->errors++;
        }
        break;
    case SPTM_HOOK_AFTER_ENTRY_LOCK_ACQUIRE:
        if (ctx->profile != SPTM_PROFILE_2721 ||
            state_lock != ctx->token || entry_lock != ctx->token) {
            ctx->errors++;
        }
        break;
    case SPTM_HOOK_AFTER_COUNT_LOAD:
    case SPTM_HOOK_AFTER_COUNT_STORE:
        if (state_lock != ctx->token) {
            ctx->errors++;
        }
        if (ctx->profile == SPTM_PROFILE_2721 &&
            entry_lock != ctx->token) {
            ctx->errors++;
        }
        break;
    case SPTM_HOOK_AFTER_ENTRY_LOCK_RELEASE:
        if (ctx->profile != SPTM_PROFILE_2721 ||
            state_lock != ctx->token || entry_lock != 0u) {
            ctx->errors++;
        }
        break;
    case SPTM_HOOK_BEFORE_STATE_LOCK_RELEASE:
        if (state_lock != ctx->token) {
            ctx->errors++;
        }
        if (ctx->profile == SPTM_PROFILE_2721 && entry_lock != 0u) {
            ctx->errors++;
        }
        break;
    default:
        ctx->errors++;
        break;
    }
    return SPTM_OK;
}

static void test_static_layout_and_fill_derivations(void)
{
    CHECK(SPTM_GAPF_MAP_SLOT_STATIC_VA == 0xfffffff027101380ULL,
          "map slot static VA");
    CHECK(SPTM_GAPF_STATE_LOCK_OFF == 0xbf7u, "state lock offset");
    CHECK(SPTM_GAPF_STATE_CONFIG_GATE_OFF == 0xc10u, "gate offset");
    CHECK(SPTM_GAPF_STATE_MAP_INDEX_OFF == 0xc16u, "map index offset");
    CHECK(SPTM_GAPF_ENTRY_LIMIT_OFF == 0x0cu, "entry limit offset");
    CHECK(SPTM_GAPF_ENTRY_ACTIVE_OFF == 0x0eu, "entry active offset");
    CHECK(SPTM_GAPF_ENTRY_LOCK_OFF == 0x10u, "entry lock offset");
    CHECK(SPTM_GAPF_STRIDE_2701 == 0x10u, "2701 stride");
    CHECK(SPTM_GAPF_STRIDE_2721 == 0x18u, "2721 stride");
    CHECK(SPTM_GAPF_STATE_CONFIG_GATE_BIT == 0x01u, "gate bit");
    CHECK(sptm_gapf_profile_stride(SPTM_PROFILE_2701) == 0x10u,
          "profile 2701 stride");
    CHECK(sptm_gapf_profile_stride(SPTM_PROFILE_2721) == 0x18u,
          "profile 2721 stride");
    CHECK(sptm_gapf_profile_stride((sptm_profile)99) == 0u,
          "bad profile stride");
    CHECK((SPTM_GAPF_VIOLATION_CODE_2721 >> 24) ==
          SPTM_GAPF_VIOLATION_CLASS, "violation class bits");
    CHECK((SPTM_GAPF_VIOLATION_CODE_2721 & 0xffffffu) ==
          SPTM_GAPF_VIOLATION_INDEX_2721, "violation index bits");
    CHECK(SPTM_GAPF_VIOLATION_CLASS == 6u, "violation class 6");
    CHECK(SPTM_GAPF_VIOLATION_INDEX_2721 == 40u, "violation index 40");
    CHECK(strcmp(SPTM_GAPF_VIOLATION_NAME_2721,
                 "VIOLATION_T8110_DART_UNGANG_GAPF_RACE") == 0,
          "violation name");
    CHECK(strncmp(SPTM_FILL_DERIV_MAP_SLOT_VA, "FILL:", 5u) == 0,
          "map slot FILL derivation prefix");
    CHECK(strncmp(SPTM_FILL_DERIV_STATE_VA, "FILL:", 5u) == 0,
          "state FILL derivation prefix");
    CHECK(strncmp(SPTM_FILL_DERIV_S3_C8, "FILL:", 5u) == 0,
          "c8 FILL derivation prefix");
    CHECK(strncmp(SPTM_FILL_DERIV_S3_C11_BYTE, "FILL:", 5u) == 0,
          "c11 FILL derivation prefix");
    CHECK(strstr(SPTM_FILL_DERIV_MAP_SLOT_VA, "0xfffffff027101380") != NULL,
          "map slot derivation cites static slot VA");
}

static void test_placeholder_adapter(void)
{
    sptm_krw_ops ops;
    uint64_t out64 = 0u;
    uint32_t out32 = 0u;
    uint16_t out16 = 0u;
    uint8_t out8 = 0u;
    const uint64_t args[1] = {0u};

    memset(&ops, 0, sizeof(ops));
    CHECK(sptm_placeholder_krw_init(NULL) == SPTM_ERR_INVALID,
          "placeholder init NULL ops");
    CHECK(sptm_placeholder_krw_init(&ops) == SPTM_OK,
          "placeholder init");
    CHECK(ops.ctx == NULL, "placeholder ctx");
    CHECK(ops.read64 != NULL && ops.write64 != NULL && ops.call != NULL,
          "placeholder callbacks present");
    CHECK(ops.read64(ops.ctx, 0x1000ULL, &out64) ==
          SPTM_ERR_NOT_IMPLEMENTED, "placeholder read64");
    CHECK(ops.write64(ops.ctx, 0x1000ULL, 1ULL) ==
          SPTM_ERR_NOT_IMPLEMENTED, "placeholder write64");
    CHECK(ops.call(ops.ctx, 0x2000ULL, args, 1u, &out64) ==
          SPTM_ERR_NOT_IMPLEMENTED, "placeholder call");
    CHECK(sptm_krw_read64(&ops, 0x1000ULL, &out64) ==
          SPTM_ERR_NOT_IMPLEMENTED, "helper read64 placeholder");
    CHECK(sptm_krw_read32(&ops, 0x1000ULL, &out32) ==
          SPTM_ERR_NOT_IMPLEMENTED, "helper read32 placeholder");
    CHECK(sptm_krw_read16(&ops, 0x1000ULL, &out16) ==
          SPTM_ERR_NOT_IMPLEMENTED, "helper read16 placeholder");
    CHECK(sptm_krw_read8(&ops, 0x1000ULL, &out8) ==
          SPTM_ERR_NOT_IMPLEMENTED, "helper read8 placeholder");
    CHECK(sptm_krw_write64(&ops, 0x1000ULL, 1ULL) ==
          SPTM_ERR_NOT_IMPLEMENTED, "helper write64 placeholder");
    CHECK(sptm_krw_write32(&ops, 0x1000ULL, 1u) ==
          SPTM_ERR_NOT_IMPLEMENTED, "helper write32 placeholder");
    CHECK(sptm_krw_write16(&ops, 0x1000ULL, 1u) ==
          SPTM_ERR_NOT_IMPLEMENTED, "helper write16 placeholder");
    CHECK(sptm_krw_write8(&ops, 0x1000ULL, 1u) ==
          SPTM_ERR_NOT_IMPLEMENTED, "helper write8 placeholder");
}

static void test_fill_policy_and_fail_safe(void)
{
    sptm_fill_u64 fill;
    uint64_t out = 0u;
    fixture f;
    sptm_gapf_op_result res;
    sptm_status st;

    sptm_fill_init_unset(&fill, "x", "FILL: test derivation");
    CHECK(fill.source == SPTM_FILL_SOURCE_NONE && fill.value == 0u,
          "unset fill starts unset with zero value");
    CHECK(sptm_fill_require(&fill, 1, 1, &out) == SPTM_ERR_FILL_UNSET,
          "unset fill rejected");
    sptm_fill_set_test_fixture(&fill, 0u);
    CHECK(sptm_fill_require(&fill, 0, 1, &out) ==
          SPTM_ERR_SYNTHETIC_DISALLOWED, "synthetic disallowed in prod");
    CHECK(sptm_fill_require(&fill, 1, 1, &out) == SPTM_ERR_FILL_INVALID,
          "zero rejected when nonzero required");
    sptm_fill_set_test_fixture(&fill, 7u);
    CHECK(sptm_fill_require(&fill, 1, 1, &out) == SPTM_OK && out == 7u,
          "synthetic accepted in test mode");
    sptm_fill_set_runtime_verified(&fill, 9u);
    CHECK(sptm_fill_require(&fill, 0, 1, &out) == SPTM_OK && out == 9u,
          "runtime-verified source accepted without synthetic allowance");
    sptm_fill_clear(&fill);
    CHECK(fill.source == SPTM_FILL_SOURCE_NONE && fill.value == 0u,
          "fill_clear returns unset");
    sptm_fill_init_unset(&fill, "", "FILL: x");
    sptm_fill_set_test_fixture(&fill, 1u);
    CHECK(sptm_fill_require(&fill, 1, 0, &out) == SPTM_ERR_FILL_INVALID,
          "empty name rejected");
    sptm_fill_init_unset(&fill, "x", "");
    sptm_fill_set_test_fixture(&fill, 1u);
    CHECK(sptm_fill_require(&fill, 1, 0, &out) == SPTM_ERR_FILL_INVALID,
          "empty derivation rejected");
    CHECK(sptm_fill_require(NULL, 1, 0, &out) == SPTM_ERR_FILL_INVALID,
          "NULL fill rejected");
    sptm_fill_init_unset(&fill, "x", "FILL: x");
    sptm_fill_set_test_fixture(&fill, 1u);
    CHECK(sptm_fill_require(&fill, 1, 0, NULL) == SPTM_ERR_FILL_INVALID,
          "NULL out rejected");
    sptm_fill_init_unset(NULL, "x", "FILL: x");
    sptm_fill_set_test_fixture(NULL, 1u);
    sptm_fill_set_runtime_verified(NULL, 1u);
    sptm_fill_clear(NULL);

    /* Each required FILL unset must fail before any krw access. */
    CHECK(fixture_setup(&f, SPTM_PROFILE_2701, 4u, 0u) == SPTM_OK,
          "fixture setup");
    sptm_fill_clear(&f.cfg.map_slot_va);
    CHECK(sptm_gapf_model_init(&f.model, &f.cfg) == SPTM_OK,
          "reinit with map slot unset");
    sptm_sim_mem_reset_counts(&f.sim);
    st = sptm_gapf_enable(&f.model, &f.state_a, &res);
    CHECK(st == SPTM_ERR_FILL_UNSET, "map slot unset enable rejected");
    CHECK(f.sim.read_calls == 0u && f.sim.write_calls == 0u,
          "no krw calls when map slot unset");
    st = sptm_gapf_disable(&f.model, &f.state_a, &res);
    CHECK(st == SPTM_ERR_FILL_UNSET, "map slot unset disable rejected");
    CHECK(f.sim.read_calls == 0u && f.sim.write_calls == 0u,
          "no krw calls on disable when map slot unset");

    CHECK(fixture_setup(&f, SPTM_PROFILE_2721, 4u, 0u) == SPTM_OK,
          "fixture setup 2721");
    sptm_fill_clear(&f.state_a.state_va);
    CHECK(sptm_gapf_model_init(&f.model, &f.cfg) == SPTM_OK,
          "reinit with state VA unset");
    sptm_sim_mem_reset_counts(&f.sim);
    CHECK(sptm_gapf_enable(&f.model, &f.state_a, &res) ==
          SPTM_ERR_FILL_UNSET, "state VA unset rejected");
    CHECK(f.sim.read_calls == 0u && f.sim.write_calls == 0u,
          "no krw calls when state VA unset");

    sptm_fill_clear(&f.state_a.s3_6_c15_c8_0);
    CHECK(sptm_gapf_model_init(&f.model, &f.cfg) == SPTM_OK,
          "reinit with c8 unset");
    sptm_sim_mem_reset_counts(&f.sim);
    CHECK(sptm_gapf_enable(&f.model, &f.state_a, &res) ==
          SPTM_ERR_FILL_UNSET, "c8 unset rejected");
    CHECK(f.sim.read_calls == 0u && f.sim.write_calls == 0u,
          "no krw calls when c8 unset");

    CHECK(fixture_setup(&f, SPTM_PROFILE_2721, 4u, 0u) == SPTM_OK,
          "fixture setup c11");
    sptm_fill_clear(&f.state_a.s3_6_c15_c11_1_byte);
    CHECK(sptm_gapf_model_init(&f.model, &f.cfg) == SPTM_OK,
          "reinit with c11 byte unset");
    sptm_sim_mem_reset_counts(&f.sim);
    CHECK(sptm_gapf_disable(&f.model, &f.state_a, &res) ==
          SPTM_ERR_FILL_UNSET, "c11 byte unset rejected");
    CHECK(f.sim.read_calls == 0u && f.sim.write_calls == 0u,
          "no krw calls when c11 byte unset");

    /* Invalid FILL values fail before any krw access too. */
    CHECK(fixture_setup(&f, SPTM_PROFILE_2701, 4u, 0u) == SPTM_OK,
          "fixture setup invalid");
    sptm_fill_set_test_fixture(&f.cfg.map_slot_va,
                               BASE_VA + OFF_MAP_SLOT + 1u);
    CHECK(sptm_gapf_model_init(&f.model, &f.cfg) == SPTM_OK,
          "reinit unaligned map slot");
    sptm_sim_mem_reset_counts(&f.sim);
    CHECK(sptm_gapf_enable(&f.model, &f.state_a, &res) ==
          SPTM_ERR_FILL_INVALID, "unaligned map slot rejected");
    CHECK(f.sim.read_calls == 0u && f.sim.write_calls == 0u,
          "no krw calls on unaligned map slot");

    CHECK(fixture_setup(&f, SPTM_PROFILE_2701, 4u, 0u) == SPTM_OK,
          "fixture setup unaligned state");
    sptm_fill_set_test_fixture(&f.state_a.state_va, state_va_for(0) + 4u);
    CHECK(sptm_gapf_model_init(&f.model, &f.cfg) == SPTM_OK,
          "reinit unaligned state");
    sptm_sim_mem_reset_counts(&f.sim);
    CHECK(sptm_gapf_enable(&f.model, &f.state_a, &res) ==
          SPTM_ERR_FILL_INVALID, "unaligned state VA rejected");
    CHECK(f.sim.read_calls == 0u && f.sim.write_calls == 0u,
          "no krw calls on unaligned state VA");

    CHECK(fixture_setup(&f, SPTM_PROFILE_2701, 4u, 0u) == SPTM_OK,
          "fixture setup overflow state");
    sptm_fill_set_test_fixture(&f.state_a.state_va,
                               0xfffffffffffffff8ULL);
    CHECK(sptm_gapf_model_init(&f.model, &f.cfg) == SPTM_OK,
          "reinit near-max state");
    sptm_sim_mem_reset_counts(&f.sim);
    CHECK(sptm_gapf_enable(&f.model, &f.state_a, &res) ==
          SPTM_ERR_FILL_INVALID, "state VA with offset overflow rejected");
    CHECK(f.sim.read_calls == 0u && f.sim.write_calls == 0u,
          "no krw calls on near-max state VA");

    CHECK(fixture_setup(&f, SPTM_PROFILE_2701, 4u, 0u) == SPTM_OK,
          "fixture setup zero c8");
    sptm_fill_set_test_fixture(&f.state_a.s3_6_c15_c8_0, 0u);
    CHECK(sptm_gapf_model_init(&f.model, &f.cfg) == SPTM_OK,
          "reinit zero c8");
    sptm_sim_mem_reset_counts(&f.sim);
    CHECK(sptm_gapf_enable(&f.model, &f.state_a, &res) ==
          SPTM_ERR_FILL_INVALID, "zero c8 rejected");
    CHECK(f.sim.read_calls == 0u && f.sim.write_calls == 0u,
          "no krw calls on zero c8");

    CHECK(fixture_setup(&f, SPTM_PROFILE_2701, 4u, 0u) == SPTM_OK,
          "fixture setup bad byte");
    sptm_fill_set_test_fixture(&f.state_a.s3_6_c15_c11_1_byte, 0x100u);
    CHECK(sptm_gapf_model_init(&f.model, &f.cfg) == SPTM_OK,
          "reinit bad byte");
    sptm_sim_mem_reset_counts(&f.sim);
    CHECK(sptm_gapf_enable(&f.model, &f.state_a, &res) ==
          SPTM_ERR_FILL_INVALID, "byte > 0xff rejected");
    CHECK(f.sim.read_calls == 0u && f.sim.write_calls == 0u,
          "no krw calls on byte > 0xff");

    /* Production mode rejects synthetic values even when structurally valid. */
    CHECK(fixture_setup(&f, SPTM_PROFILE_2721, 4u, 0u) == SPTM_OK,
          "fixture setup prod");
    f.cfg.allow_synthetic_fixtures = 0;
    CHECK(sptm_gapf_model_init(&f.model, &f.cfg) == SPTM_OK,
          "reinit prod mode");
    sptm_sim_mem_reset_counts(&f.sim);
    CHECK(sptm_gapf_enable(&f.model, &f.state_a, &res) ==
          SPTM_ERR_SYNTHETIC_DISALLOWED, "production rejects synthetic FILL");
    CHECK(f.sim.read_calls == 0u && f.sim.write_calls == 0u,
          "no krw calls in production rejection");
    CHECK(sptm_gapf_disable(&f.model, &f.state_a, &res) ==
          SPTM_ERR_SYNTHETIC_DISALLOWED,
          "production rejects synthetic FILL on disable");
    CHECK(f.sim.read_calls == 0u && f.sim.write_calls == 0u,
          "no krw calls in production disable rejection");

    /* Policy-only check that non-synthetic provenance is accepted. */
    sptm_fill_set_runtime_verified(&f.cfg.map_slot_va,
                                   BASE_VA + OFF_MAP_SLOT);
    sptm_fill_set_runtime_verified(&f.state_a.state_va, state_va_for(0));
    sptm_fill_set_runtime_verified(&f.state_a.s3_6_c15_c8_0, 1u);
    sptm_fill_set_runtime_verified(&f.state_a.s3_6_c15_c11_1_byte,
                                   TEST_TOKEN_BYTE);
    CHECK(sptm_gapf_model_init(&f.model, &f.cfg) == SPTM_OK,
          "reinit runtime-verified");
    CHECK(sptm_gapf_enable(&f.model, &f.state_a, &res) == SPTM_OK,
          "runtime-verified provenance accepted");
    CHECK(fixture_active(&f) == 1u, "runtime-verified counter updated");
}

static void test_wide_krw_helpers_and_sim_backend(void)
{
    uint8_t buf[BUFSIZE];
    sptm_sim_mem sim;
    sptm_krw_ops ops;
    sptm_krw_ops zero_ops;
    uint64_t u64 = 0u;
    uint32_t u32 = 0u;
    uint16_t u16 = 0u;
    uint8_t u8 = 0u;
    unsigned j;

    memset(buf, 0, sizeof(buf));
    memset(&zero_ops, 0, sizeof(zero_ops));
    sptm_sim_mem_init(&sim, buf, (uint64_t)sizeof(buf), BUF_BASE);
    for (j = 0u; j < 8u; j++) {
        sptm_sim_poke8(&sim, BUF_BASE + (uint64_t)j,
                       (uint8_t)(0x11u * (j + 1u)));
    }
    ops = sptm_sim_mem_krw(&sim);

    CHECK(sptm_sim_mem_va(&sim, 0x123u) == BUF_BASE + 0x123u,
          "sim va helper");
    CHECK(sptm_krw_read8(&ops, BUF_BASE, &u8) == SPTM_OK && u8 == 0x11u,
          "read8 lane 0");
    CHECK(sptm_krw_read16(&ops, BUF_BASE, &u16) == SPTM_OK &&
          u16 == 0x2211u, "read16 lane 0");
    CHECK(sptm_krw_read32(&ops, BUF_BASE, &u32) == SPTM_OK &&
          u32 == 0x44332211u, "read32 lane 0");
    CHECK(sptm_krw_read64(&ops, BUF_BASE, &u64) == SPTM_OK &&
          u64 == 0x8877665544332211ULL, "read64");
    CHECK(sptm_krw_read16(&ops, BUF_BASE + 6u, &u16) == SPTM_OK &&
          u16 == 0x8877u, "read16 lane 6 contained in word");
    CHECK(sptm_krw_read32(&ops, BUF_BASE + 4u, &u32) == SPTM_OK &&
          u32 == 0x88776655u, "read32 lane 4 contained in word");

    /* Helpers reject accesses crossing an 8-byte word before backend call. */
    sptm_sim_mem_reset_counts(&sim);
    CHECK(sptm_krw_read16(&ops, BUF_BASE + 7u, &u16) == SPTM_ERR_ALIGN,
          "read16 lane 7 crosses word");
    CHECK(sptm_krw_read32(&ops, BUF_BASE + 5u, &u32) == SPTM_ERR_ALIGN,
          "read32 lane 5 crosses word");
    CHECK(sptm_krw_write16(&ops, BUF_BASE + 7u, 0u) == SPTM_ERR_ALIGN,
          "write16 lane 7 crosses word");
    CHECK(sptm_krw_write32(&ops, BUF_BASE + 5u, 0u) == SPTM_ERR_ALIGN,
          "write32 lane 5 crosses word");
    CHECK(sim.read_calls == 0u && sim.write_calls == 0u,
          "cross-word helpers make no backend calls");

    /* Narrow writes are read-modify-write of one aligned 64-bit word. */
    sptm_sim_mem_reset_counts(&sim);
    CHECK(sptm_krw_write16(&ops, BUF_BASE + 2u, 0xbeefu) == SPTM_OK,
          "write16 lane 2");
    CHECK(sim.read_calls == 1u && sim.write_calls == 1u,
          "write16 uses one read64 and one write64");
    CHECK(sptm_sim_peek8(&sim, BUF_BASE) == 0x11u &&
          sptm_sim_peek8(&sim, BUF_BASE + 1u) == 0x22u &&
          sptm_sim_peek8(&sim, BUF_BASE + 2u) == 0xefu &&
          sptm_sim_peek8(&sim, BUF_BASE + 3u) == 0xbeu &&
          sptm_sim_peek8(&sim, BUF_BASE + 4u) == 0x55u &&
          sptm_sim_peek8(&sim, BUF_BASE + 7u) == 0x88u,
          "write16 preserves neighboring bytes");

    sptm_sim_mem_reset_counts(&sim);
    CHECK(sptm_krw_write8(&ops, BUF_BASE + 7u, 0xaau) == SPTM_OK,
          "write8 lane 7");
    CHECK(sim.read_calls == 1u && sim.write_calls == 1u,
          "write8 uses one read64 and one write64");
    CHECK(sptm_sim_peek8(&sim, BUF_BASE + 6u) == 0x77u &&
          sptm_sim_peek8(&sim, BUF_BASE + 7u) == 0xaau,
          "write8 preserves neighbor byte");

    sptm_sim_mem_reset_counts(&sim);
    CHECK(sptm_krw_write32(&ops, BUF_BASE + 4u, 0xdeadbeefu) == SPTM_OK,
          "write32 lane 4");
    CHECK(sim.read_calls == 1u && sim.write_calls == 1u,
          "write32 uses one read64 and one write64");
    CHECK(sptm_sim_peek8(&sim, BUF_BASE + 3u) == 0xbeu &&
          sptm_sim_peek8(&sim, BUF_BASE + 4u) == 0xefu &&
          sptm_sim_peek8(&sim, BUF_BASE + 5u) == 0xbeu &&
          sptm_sim_peek8(&sim, BUF_BASE + 6u) == 0xadu &&
          sptm_sim_peek8(&sim, BUF_BASE + 7u) == 0xdeu,
          "write32 preserves lower bytes");

    sptm_sim_mem_reset_counts(&sim);
    CHECK(sptm_krw_write16(&ops, BUF_BASE + (uint64_t)BUFSIZE, 1u) ==
          SPTM_ERR_RANGE, "write16 out of range read fails");
    CHECK(sim.read_calls == 1u && sim.write_calls == 0u,
          "out-of-range write16 does not write");
    sim.fail_reads = 1;
    sptm_sim_mem_reset_counts(&sim);
    CHECK(sptm_krw_write16(&ops, BUF_BASE + 2u, 0x1234u) == SPTM_ERR_IO,
          "write16 read fault propagates");
    CHECK(sim.read_calls == 1u && sim.write_calls == 0u,
          "read fault prevents write");
    sim.fail_reads = 0;
    sim.fail_writes = 1;
    sptm_sim_mem_reset_counts(&sim);
    CHECK(sptm_krw_write16(&ops, BUF_BASE + 2u, 0x1234u) == SPTM_ERR_IO,
          "write16 write fault propagates");
    CHECK(sim.read_calls == 1u && sim.write_calls == 1u,
          "write fault after read");
    CHECK(sptm_sim_peek8(&sim, BUF_BASE + 2u) == 0xefu,
          "failed write leaves memory unchanged");
    sim.fail_writes = 0;

    /* Direct sim backend checks. */
    sptm_sim_mem_reset_counts(&sim);
    CHECK(sptm_krw_read64(&ops, BUF_BASE + 1u, &u64) == SPTM_ERR_ALIGN,
          "sim read64 unaligned");
    CHECK(sim.read_calls == 1u, "sim counts unaligned reads");
    CHECK(sptm_krw_read64(&ops, BUF_BASE + (uint64_t)BUFSIZE, &u64) ==
          SPTM_ERR_RANGE, "sim read64 out of range");
    CHECK(sptm_krw_read64(&ops, BUF_BASE - 8u, &u64) == SPTM_ERR_RANGE,
          "sim read64 below range");
    sptm_sim_mem_reset_counts(&sim);
    CHECK(ops.call(ops.ctx, 0x1234ULL, NULL, 0u, NULL) ==
          SPTM_ERR_NOT_IMPLEMENTED, "sim call unsupported");
    CHECK(sim.call_calls == 1u, "sim counts calls");
    sim.fail_calls = 1;
    CHECK(ops.call(ops.ctx, 0x1234ULL, NULL, 0u, NULL) == SPTM_ERR_IO,
          "sim call fault");
    sim.fail_calls = 0;
    sptm_sim_poke8(&sim, BUF_BASE + (uint64_t)BUFSIZE, 0xaau);
    CHECK(sptm_sim_peek8(&sim, BUF_BASE + (uint64_t)BUFSIZE) == 0u,
          "sim poke/peek out of range is inert");
    sptm_sim_poke16(&sim, BUF_BASE + (uint64_t)BUFSIZE, 1u);
    sptm_sim_poke64(&sim, BUF_BASE + (uint64_t)BUFSIZE, 1u);
    CHECK(sptm_sim_peek16(&sim, BUF_BASE + (uint64_t)BUFSIZE) == 0u,
          "sim peek16 out of range returns zero");
    CHECK(sptm_sim_peek64(&sim, BUF_BASE - 8u) == 0u,
          "sim peek64 below range returns zero");

    /* Null/empty capability checks. */
    CHECK(sptm_krw_read64(NULL, BUF_BASE, &u64) == SPTM_ERR_INVALID,
          "read64 NULL ops");
    CHECK(sptm_krw_read64(&ops, BUF_BASE, NULL) == SPTM_ERR_INVALID,
          "read64 NULL out");
    CHECK(sptm_krw_read16(NULL, BUF_BASE, &u16) == SPTM_ERR_INVALID,
          "read16 NULL ops");
    CHECK(sptm_krw_read16(&ops, BUF_BASE, NULL) == SPTM_ERR_INVALID,
          "read16 NULL out");
    CHECK(sptm_krw_read8(&ops, BUF_BASE, NULL) == SPTM_ERR_INVALID,
          "read8 NULL out");
    CHECK(sptm_krw_write64(&zero_ops, BUF_BASE, 1u) == SPTM_ERR_INVALID,
          "write64 empty ops");
    CHECK(sptm_krw_write32(&zero_ops, BUF_BASE, 1u) == SPTM_ERR_INVALID,
          "write32 empty ops");
    CHECK(sptm_krw_write16(&zero_ops, BUF_BASE, 1u) == SPTM_ERR_INVALID,
          "write16 empty ops");
    CHECK(sptm_krw_write8(&zero_ops, BUF_BASE, 1u) == SPTM_ERR_INVALID,
          "write8 empty ops");
    CHECK(sptm_krw_read64(&zero_ops, BUF_BASE, &u64) == SPTM_ERR_INVALID,
          "read64 empty ops");
    CHECK(sptm_krw_read32(&zero_ops, BUF_BASE, &u32) == SPTM_ERR_INVALID,
          "read32 empty ops");
    CHECK(sptm_krw_read16(&zero_ops, BUF_BASE, &u16) == SPTM_ERR_INVALID,
          "read16 empty ops");
    CHECK(sptm_krw_read8(&zero_ops, BUF_BASE, &u8) == SPTM_ERR_INVALID,
          "read8 empty ops");
}

static void test_normal_counter_transitions(void)
{
    fixture f;
    sptm_gapf_op_result r;
    sptm_status st;

    /* 27.0.1 enable: store then compare; count reaches limit without panic. */
    CHECK(fixture_setup(&f, SPTM_PROFILE_2701, 3u, 0u) == SPTM_OK,
          "2701 normal setup");
    st = sptm_gapf_enable(&f.model, &f.state_a, &r);
    CHECK(st == SPTM_OK && r.counter_updated == 1 && r.new_active == 1u &&
          r.old_active == 0u && r.limit == 3u && r.gate_skipped == 0,
          "2701 enable 0->1");
    CHECK(fixture_active(&f) == 1u, "2701 active 1");
    CHECK(sptm_sim_peek8(&f.sim,
                         state_va_for(0) + SPTM_GAPF_STATE_LOCK_OFF) == 0u,
          "2701 state lock released after enable");
    CHECK(sptm_gapf_enable(&f.model, &f.state_a, &r) == SPTM_OK &&
          fixture_active(&f) == 2u, "2701 enable 1->2");
    CHECK(sptm_gapf_enable(&f.model, &f.state_a, &r) == SPTM_OK &&
          fixture_active(&f) == 3u, "2701 enable 2->3");
    st = sptm_gapf_enable(&f.model, &f.state_a, &r);
    CHECK(st == SPTM_ERR_PANIC, "2701 enable beyond limit panics");
    CHECK(r.counter_updated == 1 && r.old_active == 3u &&
          r.new_active == 4u && r.limit == 3u,
          "2701 store happens before panic check");
    CHECK(fixture_active(&f) == 4u, "2701 count left incremented after panic");
    CHECK(f.model.panic_count == 1, "2701 panic counted");
    CHECK(sptm_sim_peek8(&f.sim,
                         state_va_for(0) + SPTM_GAPF_STATE_LOCK_OFF) == 0u,
          "model releases simulated state lock on returned panic");

    /* 27.0.1 limit 0, active 0: store 1 then panic. */
    CHECK(fixture_setup(&f, SPTM_PROFILE_2701, 0u, 0u) == SPTM_OK,
          "2701 zero-limit setup");
    st = sptm_gapf_enable(&f.model, &f.state_a, &r);
    CHECK(st == SPTM_ERR_PANIC && r.counter_updated == 1 &&
          fixture_active(&f) == 1u && r.limit == 0u,
          "2701 zero-limit store-before-panic");

    /* 27.0.1 u16 wrap at 0xffff: new=0 bypasses max comparison. */
    CHECK(fixture_setup(&f, SPTM_PROFILE_2701, 0xffffu, 0xffffu) == SPTM_OK,
          "2701 wrap setup");
    st = sptm_gapf_enable(&f.model, &f.state_a, &r);
    CHECK(st == SPTM_OK && r.counter_updated == 1 &&
          r.old_active == 0xffffu && r.new_active == 0u &&
          r.limit == 0xffffu,
          "2701 u16 increment wraps to zero before check");
    CHECK(fixture_active(&f) == 0u && f.model.panic_count == 0,
          "2701 wrapped count stored without panic");

    /* 27.0.1 disable: u16 decrement with no zero check. */
    CHECK(fixture_setup(&f, SPTM_PROFILE_2701, 3u, 2u) == SPTM_OK,
          "2701 disable setup");
    st = sptm_gapf_disable(&f.model, &f.state_a, &r);
    CHECK(st == SPTM_OK && r.counter_updated == 1 && r.old_active == 2u &&
          r.new_active == 1u && r.underflow_occurred == 0 &&
          fixture_active(&f) == 1u, "2701 disable 2->1");
    st = sptm_gapf_disable(&f.model, &f.state_a, &r);
    CHECK(st == SPTM_OK && r.new_active == 0u && fixture_active(&f) == 0u,
          "2701 disable 1->0");
    st = sptm_gapf_disable(&f.model, &f.state_a, &r);
    CHECK(st == SPTM_OK && r.counter_updated == 1 &&
          r.old_active == 0u && r.new_active == 0xffffu &&
          r.underflow_occurred == 1 && fixture_active(&f) == 0xffffu,
          "2701 disable 0 underflows to 0xffff");
    CHECK(f.model.underflow_count == 1 && f.model.panic_count == 0,
          "2701 underflow counted without panic");

    /* 27.2.1 enable: compare old >= limit before storing. */
    CHECK(fixture_setup(&f, SPTM_PROFILE_2721, 3u, 0u) == SPTM_OK,
          "2721 enable setup");
    CHECK(sptm_gapf_enable(&f.model, &f.state_a, &r) == SPTM_OK &&
          fixture_active(&f) == 1u, "2721 enable 0->1");
    CHECK(sptm_sim_peek8(&f.sim,
                         f.entry_va + SPTM_GAPF_ENTRY_LOCK_OFF) == 0u,
          "2721 entry lock released after enable");
    CHECK(sptm_gapf_enable(&f.model, &f.state_a, &r) == SPTM_OK &&
          fixture_active(&f) == 2u, "2721 enable 1->2");
    CHECK(sptm_gapf_enable(&f.model, &f.state_a, &r) == SPTM_OK &&
          fixture_active(&f) == 3u, "2721 enable 2->3");
    st = sptm_gapf_enable(&f.model, &f.state_a, &r);
    CHECK(st == SPTM_ERR_PANIC && r.counter_updated == 0 &&
          r.old_active == 3u && r.new_active == 0u && r.limit == 3u,
          "2721 old >= limit panics before storing");
    CHECK(fixture_active(&f) == 3u && f.model.panic_count == 1,
          "2721 count unchanged on max panic");
    CHECK(sptm_sim_peek8(&f.sim,
                         f.entry_va + SPTM_GAPF_ENTRY_LOCK_OFF) == 0u &&
          sptm_sim_peek8(&f.sim,
                         state_va_for(0) + SPTM_GAPF_STATE_LOCK_OFF) == 0u,
          "model releases locks on returned 2721 panic");

    CHECK(fixture_setup(&f, SPTM_PROFILE_2721, 0u, 0u) == SPTM_OK,
          "2721 zero-limit setup");
    st = sptm_gapf_enable(&f.model, &f.state_a, &r);
    CHECK(st == SPTM_ERR_PANIC && r.counter_updated == 0 &&
          fixture_active(&f) == 0u, "2721 zero limit, zero active panics");

    CHECK(fixture_setup(&f, SPTM_PROFILE_2721, 0xffffu, 0xffffu) == SPTM_OK,
          "2721 max setup");
    st = sptm_gapf_enable(&f.model, &f.state_a, &r);
    CHECK(st == SPTM_ERR_PANIC && r.counter_updated == 0 &&
          r.old_active == 0xffffu && fixture_active(&f) == 0xffffu,
          "2721 max count does not wrap silently");

    /* 27.2.1 disable: zero count goes to noreturn counter log. */
    CHECK(fixture_setup(&f, SPTM_PROFILE_2721, 3u, 2u) == SPTM_OK,
          "2721 disable setup");
    st = sptm_gapf_disable(&f.model, &f.state_a, &r);
    CHECK(st == SPTM_OK && r.old_active == 2u && r.new_active == 1u &&
          fixture_active(&f) == 1u, "2721 disable 2->1");
    CHECK(sptm_gapf_disable(&f.model, &f.state_a, &r) == SPTM_OK &&
          fixture_active(&f) == 0u, "2721 disable 1->0");
    st = sptm_gapf_disable(&f.model, &f.state_a, &r);
    CHECK(st == SPTM_ERR_COUNTER_ZERO && r.counter_updated == 0 &&
          r.old_active == 0u && fixture_active(&f) == 0u,
          "2721 disable zero panics without underflow");
    CHECK(f.model.counter_zero_count == 1 && f.model.panic_count == 1,
          "2721 zero-count panic counted");
    CHECK(sptm_sim_peek8(&f.sim,
                         f.entry_va + SPTM_GAPF_ENTRY_LOCK_OFF) == 0u,
          "model releases entry lock on returned zero-count panic");
}

static int phases_match(const trace_ctx *ctx, const int *expected, int count)
{
    int i;

    if (ctx->nphases != count) {
        return 0;
    }
    for (i = 0; i < count; i++) {
        if ((int)ctx->phases[i] != expected[i]) {
            return 0;
        }
    }
    return 1;
}

static void test_lock_busy_and_scope_order(void)
{
    fixture f;
    sptm_gapf_op_result r;
    trace_ctx trace;
    static const int order_2701[4] = {
        SPTM_HOOK_AFTER_STATE_LOCK_ACQUIRE,
        SPTM_HOOK_AFTER_COUNT_LOAD,
        SPTM_HOOK_AFTER_COUNT_STORE,
        SPTM_HOOK_BEFORE_STATE_LOCK_RELEASE
    };
    static const int order_2721[6] = {
        SPTM_HOOK_AFTER_STATE_LOCK_ACQUIRE,
        SPTM_HOOK_AFTER_ENTRY_LOCK_ACQUIRE,
        SPTM_HOOK_AFTER_COUNT_LOAD,
        SPTM_HOOK_AFTER_COUNT_STORE,
        SPTM_HOOK_AFTER_ENTRY_LOCK_RELEASE,
        SPTM_HOOK_BEFORE_STATE_LOCK_RELEASE
    };

    CHECK(fixture_setup(&f, SPTM_PROFILE_2701, 4u, 0u) == SPTM_OK,
          "2701 busy setup");
    sptm_sim_poke8(&f.sim,
                   state_va_for(0) + SPTM_GAPF_STATE_LOCK_OFF, 0x7fu);
    sptm_sim_mem_reset_counts(&f.sim);
    CHECK(sptm_gapf_enable(&f.model, &f.state_a, &r) ==
          SPTM_ERR_LOCK_BUSY, "2701 state lock busy enable");
    CHECK(r.state_lock_busy == 1 && r.counter_updated == 0 &&
          f.model.state_lock_busy_count == 1,
          "2701 busy flag and count");
    CHECK(f.sim.read_calls == 1u && f.sim.write_calls == 0u &&
          fixture_active(&f) == 0u,
          "2701 busy returns before writes/counter update");
    sptm_sim_mem_reset_counts(&f.sim);
    CHECK(sptm_gapf_disable(&f.model, &f.state_a, &r) ==
          SPTM_ERR_LOCK_BUSY, "2701 state lock busy disable");
    CHECK(f.model.state_lock_busy_count == 2 &&
          f.sim.read_calls == 1u && f.sim.write_calls == 0u,
          "2701 busy disable makes no writes");

    CHECK(fixture_setup(&f, SPTM_PROFILE_2721, 4u, 0u) == SPTM_OK,
          "2721 busy setup");
    sptm_sim_poke8(&f.sim,
                   state_va_for(0) + SPTM_GAPF_STATE_LOCK_OFF, 0x7fu);
    sptm_sim_mem_reset_counts(&f.sim);
    CHECK(sptm_gapf_enable(&f.model, &f.state_a, &r) ==
          SPTM_ERR_LOCK_BUSY, "2721 state lock busy");
    CHECK(f.sim.write_calls == 0u && fixture_active(&f) == 0u &&
          sptm_sim_peek8(&f.sim,
                         f.entry_va + SPTM_GAPF_ENTRY_LOCK_OFF) == 0u,
          "2721 busy state lock touches no entry lock");

    CHECK(fixture_setup(&f, SPTM_PROFILE_2721, 4u, 0u) == SPTM_OK,
          "2721 entry busy setup");
    sptm_sim_poke8(&f.sim, f.entry_va + SPTM_GAPF_ENTRY_LOCK_OFF, 0x7eu);
    CHECK(sptm_gapf_enable(&f.model, &f.state_a, &r) ==
          SPTM_ERR_VIOLATION, "2721 busy entry lock reports violation");
    CHECK(r.violation_reported == 1 && r.counter_updated == 0 &&
          f.model.violation_count == 1 &&
          f.model.last_violation_code == 0x06000028u &&
          f.model.last_violation_class == 6u &&
          f.model.last_violation_index == 40u &&
          strcmp(f.model.last_violation_name,
                 "VIOLATION_T8110_DART_UNGANG_GAPF_RACE") == 0,
          "violation metadata class 6 index 40");
    CHECK(fixture_active(&f) == 0u &&
          sptm_sim_peek8(&f.sim,
                         f.entry_va + SPTM_GAPF_ENTRY_LOCK_OFF) == 0x7eu &&
          sptm_sim_peek8(&f.sim,
                         state_va_for(0) + SPTM_GAPF_STATE_LOCK_OFF) == 0u,
          "entry lock busy leaves count and foreign lock untouched");

    /* 27.0.1 scope: only the per-state lock is held. */
    CHECK(fixture_setup(&f, SPTM_PROFILE_2701, 4u, 0u) == SPTM_OK,
          "2701 trace setup");
    memset(&trace, 0, sizeof(trace));
    trace.sim = &f.sim;
    trace.profile = SPTM_PROFILE_2701;
    trace.state_va = state_va_for(0);
    trace.entry_va = f.entry_va;
    trace.token = TEST_TOKEN;
    sptm_gapf_model_set_hook(&f.model, trace_hook, &trace);
    CHECK(sptm_gapf_enable(&f.model, &f.state_a, &r) == SPTM_OK,
          "2701 traced enable");
    CHECK(phases_match(&trace, order_2701, 4),
          "2701 enable trace order");
    CHECK(trace.errors == 0, "2701 enable lock observations");
    trace.nphases = 0;
    trace.errors = 0;
    CHECK(sptm_gapf_disable(&f.model, &f.state_a, &r) == SPTM_OK,
          "2701 traced disable");
    CHECK(phases_match(&trace, order_2701, 4),
          "2701 disable trace order");
    CHECK(trace.errors == 0, "2701 disable lock observations");

    /* 27.2.1 scope: state lock outer, entry lock around count/max update. */
    CHECK(fixture_setup(&f, SPTM_PROFILE_2721, 4u, 0u) == SPTM_OK,
          "2721 trace setup");
    memset(&trace, 0, sizeof(trace));
    trace.sim = &f.sim;
    trace.profile = SPTM_PROFILE_2721;
    trace.state_va = state_va_for(0);
    trace.entry_va = f.entry_va;
    trace.token = TEST_TOKEN;
    sptm_gapf_model_set_hook(&f.model, trace_hook, &trace);
    CHECK(sptm_gapf_enable(&f.model, &f.state_a, &r) == SPTM_OK,
          "2721 traced enable");
    CHECK(phases_match(&trace, order_2721, 6),
          "2721 enable trace order");
    CHECK(trace.errors == 0, "2721 enable lock observations");
    trace.nphases = 0;
    trace.errors = 0;
    CHECK(sptm_gapf_disable(&f.model, &f.state_a, &r) == SPTM_OK,
          "2721 traced disable");
    CHECK(phases_match(&trace, order_2721, 6),
          "2721 disable trace order");
    CHECK(trace.errors == 0, "2721 disable lock observations");
}

static void test_lock_release_mismatch(void)
{
    fixture f;
    sptm_gapf_op_result r;
    poke_hook_ctx poke;
    uint8_t bad = (uint8_t)(TEST_TOKEN ^ 0x80u);

    CHECK(fixture_setup(&f, SPTM_PROFILE_2701, 4u, 0u) == SPTM_OK,
          "2701 mismatch setup");
    memset(&poke, 0, sizeof(poke));
    poke.sim = &f.sim;
    poke.va = state_va_for(0) + SPTM_GAPF_STATE_LOCK_OFF;
    poke.value = bad;
    poke.at = SPTM_HOOK_BEFORE_STATE_LOCK_RELEASE;
    sptm_gapf_model_set_hook(&f.model, poke_hook, &poke);
    CHECK(sptm_gapf_enable(&f.model, &f.state_a, &r) ==
          SPTM_ERR_LOCK_MISMATCH, "2701 state lock mismatch surfaced");
    CHECK(poke.fired == 1 && r.counter_updated == 1 &&
          fixture_active(&f) == 1u && f.model.lock_mismatch_count == 1,
          "2701 mismatch after counter update");
    CHECK(sptm_sim_peek8(&f.sim, poke.va) == bad,
          "2701 mismatched lock is not cleared");

    CHECK(fixture_setup(&f, SPTM_PROFILE_2721, 4u, 0u) == SPTM_OK,
          "2721 entry mismatch setup");
    memset(&poke, 0, sizeof(poke));
    poke.sim = &f.sim;
    poke.va = f.entry_va + SPTM_GAPF_ENTRY_LOCK_OFF;
    poke.value = bad;
    poke.at = SPTM_HOOK_AFTER_COUNT_STORE;
    sptm_gapf_model_set_hook(&f.model, poke_hook, &poke);
    CHECK(sptm_gapf_enable(&f.model, &f.state_a, &r) ==
          SPTM_ERR_LOCK_MISMATCH, "2721 entry lock mismatch surfaced");
    CHECK(poke.fired == 1 && r.counter_updated == 1 &&
          fixture_active(&f) == 1u && f.model.lock_mismatch_count == 1,
          "2721 entry mismatch after counter update");
    CHECK(sptm_sim_peek8(&f.sim, poke.va) == bad &&
          sptm_sim_peek8(&f.sim,
                         state_va_for(0) + SPTM_GAPF_STATE_LOCK_OFF) == 0u,
          "2721 entry mismatch still releases outer state lock");

    CHECK(fixture_setup(&f, SPTM_PROFILE_2721, 4u, 0u) == SPTM_OK,
          "2721 state mismatch setup");
    memset(&poke, 0, sizeof(poke));
    poke.sim = &f.sim;
    poke.va = state_va_for(0) + SPTM_GAPF_STATE_LOCK_OFF;
    poke.value = bad;
    poke.at = SPTM_HOOK_BEFORE_STATE_LOCK_RELEASE;
    sptm_gapf_model_set_hook(&f.model, poke_hook, &poke);
    CHECK(sptm_gapf_enable(&f.model, &f.state_a, &r) ==
          SPTM_ERR_LOCK_MISMATCH, "2721 state lock mismatch surfaced");
    CHECK(poke.fired == 1 && fixture_active(&f) == 1u &&
          f.model.lock_mismatch_count == 1,
          "2721 state mismatch after entry lock released");
    CHECK(sptm_sim_peek8(&f.sim,
                         f.entry_va + SPTM_GAPF_ENTRY_LOCK_OFF) == 0u &&
          sptm_sim_peek8(&f.sim, poke.va) == bad,
          "2721 state mismatch leaves bad state lock only");
}

static void test_gate_skip_and_config_inconsistency(void)
{
    fixture f;
    sptm_gapf_op_result r;
    poke_hook_ctx poke;
    uint64_t gate_a = state_va_for(0) + SPTM_GAPF_STATE_CONFIG_GATE_OFF;

    /* 27.0.1 gate bit clear skips counter update under state lock. */
    CHECK(fixture_setup(&f, SPTM_PROFILE_2701, 4u, 0u) == SPTM_OK,
          "2701 gate setup");
    sptm_sim_poke8(&f.sim, gate_a, 0u);
    CHECK(sptm_gapf_enable(&f.model, &f.state_a, &r) == SPTM_OK,
          "2701 gate-clear enable returns OK");
    CHECK(r.gate_skipped == 1 && r.counter_updated == 0 &&
          fixture_active(&f) == 0u && f.model.config_skip_count == 1,
          "2701 gate-clear enable skips update");
    CHECK(sptm_gapf_disable(&f.model, &f.state_a, &r) == SPTM_OK,
          "2701 gate-clear disable returns OK");
    CHECK(r.gate_skipped == 1 && r.counter_updated == 0 &&
          fixture_active(&f) == 0u && f.model.config_skip_count == 2,
          "2701 gate-clear disable skips update");

    /* 27.2.1 pre-entry gate clear is a clean skip. */
    CHECK(fixture_setup(&f, SPTM_PROFILE_2721, 4u, 0u) == SPTM_OK,
          "2721 gate setup");
    sptm_sim_poke8(&f.sim, gate_a, 0u);
    CHECK(sptm_gapf_enable(&f.model, &f.state_a, &r) == SPTM_OK,
          "2721 early gate-clear enable returns OK");
    CHECK(r.gate_skipped == 1 && r.config_inconsistency == 0 &&
          fixture_active(&f) == 0u && f.model.config_skip_count == 1 &&
          f.model.config_inconsistency_count == 0,
          "2721 early gate-clear enable skips");
    CHECK(sptm_sim_peek8(&f.sim,
                         f.entry_va + SPTM_GAPF_ENTRY_LOCK_OFF) == 0u,
          "2721 early gate-clear does not hold entry lock");
    CHECK(sptm_gapf_disable(&f.model, &f.state_a, &r) == SPTM_OK,
          "2721 early gate-clear disable returns OK");
    CHECK(r.gate_skipped == 1 && r.config_inconsistency == 0 &&
          fixture_active(&f) == 0u && f.model.config_skip_count == 2,
          "2721 early gate-clear disable skips");

    /* 27.2.1 gate cleared only while entry lock held is inconsistent. */
    CHECK(fixture_setup(&f, SPTM_PROFILE_2721, 4u, 0u) == SPTM_OK,
          "2721 late gate enable setup");
    memset(&poke, 0, sizeof(poke));
    poke.sim = &f.sim;
    poke.va = gate_a;
    poke.value = 0u;
    poke.at = SPTM_HOOK_AFTER_ENTRY_LOCK_ACQUIRE;
    sptm_gapf_model_set_hook(&f.model, poke_hook, &poke);
    CHECK(sptm_gapf_enable(&f.model, &f.state_a, &r) == SPTM_ERR_PANIC,
          "2721 post-entry gate-clear enable panics");
    CHECK(poke.fired == 1 && r.config_inconsistency == 1 &&
          r.gate_skipped == 0 && r.counter_updated == 0 &&
          fixture_active(&f) == 0u &&
          f.model.config_inconsistency_count == 1 &&
          f.model.panic_count == 1,
          "2721 late gate-clear enable inconsistency metadata");
    CHECK(sptm_sim_peek8(&f.sim,
                         f.entry_va + SPTM_GAPF_ENTRY_LOCK_OFF) == 0u &&
          sptm_sim_peek8(&f.sim,
                         state_va_for(0) + SPTM_GAPF_STATE_LOCK_OFF) == 0u,
          "model releases locks after returned config panic");

    CHECK(fixture_setup(&f, SPTM_PROFILE_2721, 4u, 3u) == SPTM_OK,
          "2721 late gate disable setup");
    memset(&poke, 0, sizeof(poke));
    poke.sim = &f.sim;
    poke.va = gate_a;
    poke.value = 0u;
    poke.at = SPTM_HOOK_AFTER_ENTRY_LOCK_ACQUIRE;
    sptm_gapf_model_set_hook(&f.model, poke_hook, &poke);
    CHECK(sptm_gapf_disable(&f.model, &f.state_a, &r) == SPTM_ERR_PANIC,
          "2721 post-entry gate-clear disable panics");
    CHECK(poke.fired == 1 && r.config_inconsistency == 1 &&
          r.gate_skipped == 0 && r.counter_updated == 0 &&
          fixture_active(&f) == 3u &&
          f.model.config_inconsistency_count == 1 &&
          f.model.panic_count == 1,
          "2721 late gate-clear disable inconsistency metadata");
    CHECK(sptm_sim_peek8(&f.sim,
                         f.entry_va + SPTM_GAPF_ENTRY_LOCK_OFF) == 0u,
          "model releases entry lock after config panic");
}

static void test_2701_lost_update_enable_race(void)
{
    fixture f;
    reenter_ctx ctx;
    sptm_gapf_op_result ra;
    sptm_status sa;

    CHECK(fixture_setup(&f, SPTM_PROFILE_2701, 2u, 0u) == SPTM_OK,
          "2701 race setup");
    memset(&ctx, 0, sizeof(ctx));
    ctx.other = &f.state_b;
    ctx.at = SPTM_HOOK_AFTER_COUNT_LOAD;
    sptm_gapf_model_set_hook(&f.model, reenter_hook, &ctx);

    sa = sptm_gapf_enable(&f.model, &f.state_a, &ra);
    CHECK(ctx.fired == 1, "2701 enable race interleaving fired");
    CHECK(sa == SPTM_OK && ra.counter_updated == 1 &&
          ra.old_active == 0u && ra.new_active == 1u,
          "2701 outer enable succeeds with stale load");
    CHECK(ctx.other_status == SPTM_OK &&
          ctx.other_result.counter_updated == 1 &&
          ctx.other_result.old_active == 0u &&
          ctx.other_result.new_active == 1u,
          "2701 inner enable succeeds from same old value");
    CHECK(fixture_active(&f) == 1u,
          "2701 two enables lost one increment (final count 1, not 2)");
    CHECK(f.model.panic_count == 0 && f.model.violation_count == 0,
          "2701 race completes without panic or violation");
    CHECK(sptm_sim_peek8(&f.sim,
                         state_va_for(0) + SPTM_GAPF_STATE_LOCK_OFF) == 0u &&
          sptm_sim_peek8(&f.sim,
                         state_va_for(1) + SPTM_GAPF_STATE_LOCK_OFF) == 0u,
          "2701 both per-state locks released");
}

static void test_2701_limit_bypass_race_vs_sequential(void)
{
    fixture f;
    reenter_ctx ctx;
    sptm_gapf_op_result ra;
    sptm_gapf_op_result r;

    CHECK(fixture_setup(&f, SPTM_PROFILE_2701, 1u, 0u) == SPTM_OK,
          "2701 limit race setup");
    memset(&ctx, 0, sizeof(ctx));
    ctx.other = &f.state_b;
    ctx.at = SPTM_HOOK_AFTER_COUNT_LOAD;
    sptm_gapf_model_set_hook(&f.model, reenter_hook, &ctx);
    CHECK(sptm_gapf_enable(&f.model, &f.state_a, &ra) == SPTM_OK &&
          ctx.fired == 1, "2701 raced enable outer OK");
    CHECK(ctx.other_status == SPTM_OK &&
          ctx.other_result.new_active == 1u,
          "2701 raced enable inner OK");
    CHECK(fixture_active(&f) == 1u && f.model.panic_count == 0,
          "2701 raced enables both succeed below max check");

    CHECK(fixture_setup(&f, SPTM_PROFILE_2701, 1u, 0u) == SPTM_OK,
          "2701 sequential control setup");
    CHECK(sptm_gapf_enable(&f.model, &f.state_a, &r) == SPTM_OK &&
          fixture_active(&f) == 1u,
          "2701 sequential first enable OK");
    CHECK(sptm_gapf_enable(&f.model, &f.state_a, &r) == SPTM_ERR_PANIC,
          "2701 sequential second enable hits panic");
    CHECK(r.counter_updated == 1 && fixture_active(&f) == 2u &&
          f.model.panic_count == 1,
          "2701 sequential second enable stored before panic");
}

static void test_2701_disable_race_and_underflow(void)
{
    fixture f;
    reenter_ctx ctx;
    sptm_gapf_op_result ra;

    CHECK(fixture_setup(&f, SPTM_PROFILE_2701, 2u, 1u) == SPTM_OK,
          "2701 disable race setup");
    memset(&ctx, 0, sizeof(ctx));
    ctx.other = &f.state_b;
    ctx.at = SPTM_HOOK_AFTER_COUNT_LOAD;
    ctx.do_disable = 1;
    sptm_gapf_model_set_hook(&f.model, reenter_hook, &ctx);
    CHECK(sptm_gapf_disable(&f.model, &f.state_a, &ra) == SPTM_OK &&
          ctx.fired == 1,
          "2701 raced disable outer OK");
    CHECK(ctx.other_status == SPTM_OK &&
          ctx.other_result.old_active == 1u &&
          ctx.other_result.new_active == 0u &&
          ctx.other_result.underflow_occurred == 0,
          "2701 raced disable inner sees same old count");
    CHECK(ra.old_active == 1u && ra.new_active == 0u &&
          ra.underflow_occurred == 0,
          "2701 raced disable outer commits same result");
    CHECK(fixture_active(&f) == 0u && f.model.underflow_count == 0,
          "2701 two disables lost one decrement (final 0)");

    CHECK(fixture_setup(&f, SPTM_PROFILE_2701, 2u, 0u) == SPTM_OK,
          "2701 underflow race setup");
    memset(&ctx, 0, sizeof(ctx));
    ctx.other = &f.state_b;
    ctx.at = SPTM_HOOK_AFTER_COUNT_LOAD;
    ctx.do_disable = 1;
    sptm_gapf_model_set_hook(&f.model, reenter_hook, &ctx);
    CHECK(sptm_gapf_disable(&f.model, &f.state_a, &ra) == SPTM_OK &&
          ctx.fired == 1,
          "2701 raced zero disable outer OK");
    CHECK(ctx.other_status == SPTM_OK &&
          ctx.other_result.underflow_occurred == 1 &&
          ctx.other_result.new_active == 0xffffu,
          "2701 raced zero disable inner underflows");
    CHECK(ra.underflow_occurred == 1 && ra.new_active == 0xffffu &&
          fixture_active(&f) == 0xffffu,
          "2701 raced zero disable stores 0xffff wrap");
    CHECK(f.model.underflow_count == 2 && f.model.panic_count == 0,
          "2701 both concurrent zero disables underflow");
}

static void test_2721_entry_lock_serializes_and_violation(void)
{
    fixture f;
    reenter_ctx ctx;
    sptm_gapf_op_result ra;

    CHECK(fixture_setup(&f, SPTM_PROFILE_2721, 2u, 0u) == SPTM_OK,
          "2721 race setup");
    memset(&ctx, 0, sizeof(ctx));
    ctx.other = &f.state_b;
    ctx.at = SPTM_HOOK_AFTER_COUNT_LOAD;
    sptm_gapf_model_set_hook(&f.model, reenter_hook, &ctx);

    CHECK(sptm_gapf_enable(&f.model, &f.state_a, &ra) == SPTM_OK &&
          ctx.fired == 1,
          "2721 outer enable OK while holding entry lock");
    CHECK(ra.counter_updated == 1 && ra.old_active == 0u &&
          ra.new_active == 1u,
          "2721 outer enable updates count");
    CHECK(ctx.other_status == SPTM_ERR_VIOLATION &&
          ctx.other_result.violation_reported == 1 &&
          ctx.other_result.counter_updated == 0,
          "2721 reentrant enable reports violation");
    CHECK(fixture_active(&f) == 1u,
          "2721 entry lock prevents lost update");
    CHECK(f.model.violation_count == 1 && f.model.panic_count == 0 &&
          f.model.last_violation_code == 0x06000028u &&
          f.model.last_violation_class == 6u &&
          f.model.last_violation_index == 40u &&
          strcmp(f.model.last_violation_name,
                 "VIOLATION_T8110_DART_UNGANG_GAPF_RACE") == 0,
          "2721 violation is class 6 index 40");
    CHECK(sptm_sim_peek8(&f.sim,
                         f.entry_va + SPTM_GAPF_ENTRY_LOCK_OFF) == 0u &&
          sptm_sim_peek8(&f.sim,
                         state_va_for(0) + SPTM_GAPF_STATE_LOCK_OFF) == 0u &&
          sptm_sim_peek8(&f.sim,
                         state_va_for(1) + SPTM_GAPF_STATE_LOCK_OFF) == 0u,
          "2721 entry and both state locks clear after race");
}

static void test_2721_disable_race_violation(void)
{
    fixture f;
    reenter_ctx ctx;
    sptm_gapf_op_result ra;

    CHECK(fixture_setup(&f, SPTM_PROFILE_2721, 2u, 1u) == SPTM_OK,
          "2721 disable race setup");
    memset(&ctx, 0, sizeof(ctx));
    ctx.other = &f.state_b;
    ctx.at = SPTM_HOOK_AFTER_COUNT_LOAD;
    ctx.do_disable = 1;
    sptm_gapf_model_set_hook(&f.model, reenter_hook, &ctx);

    CHECK(sptm_gapf_disable(&f.model, &f.state_a, &ra) == SPTM_OK &&
          ctx.fired == 1,
          "2721 outer disable OK");
    CHECK(ra.counter_updated == 1 && ra.old_active == 1u &&
          ra.new_active == 0u,
          "2721 outer disable decrements");
    CHECK(ctx.other_status == SPTM_ERR_VIOLATION &&
          ctx.other_result.violation_reported == 1 &&
          ctx.other_result.counter_updated == 0,
          "2721 reentrant disable reports violation");
    CHECK(fixture_active(&f) == 0u && f.model.violation_count == 1 &&
          f.model.panic_count == 0 && f.model.underflow_count == 0,
          "2721 disable race has no lost decrement");
    CHECK(sptm_sim_peek8(&f.sim,
                         f.entry_va + SPTM_GAPF_ENTRY_LOCK_OFF) == 0u,
          "2721 entry lock clear after disable race");
}

static void test_same_state_contention_blocked(void)
{
    static const sptm_profile profiles[2] = {
        SPTM_PROFILE_2701, SPTM_PROFILE_2721
    };
    int i;

    for (i = 0; i < 2; i++) {
        fixture f;
        reenter_ctx ctx;
        sptm_gapf_op_result ra;
        uint32_t stride = sptm_gapf_profile_stride(profiles[i]);

        CHECK(fixture_setup(&f, profiles[i], 4u, 0u) == SPTM_OK,
              "same-state setup");
        memset(&ctx, 0, sizeof(ctx));
        ctx.other = &f.state_a;
        ctx.at = SPTM_HOOK_AFTER_STATE_LOCK_ACQUIRE;
        sptm_gapf_model_set_hook(&f.model, reenter_hook, &ctx);
        CHECK(sptm_gapf_enable(&f.model, &f.state_a, &ra) == SPTM_OK &&
              ctx.fired == 1,
              "same-state outer enable OK");
        CHECK(ctx.other_status == SPTM_ERR_LOCK_BUSY &&
              ctx.other_result.state_lock_busy == 1,
              "same-state reentrant enable blocked by state lock");
        CHECK(ra.counter_updated == 1 && fixture_active(&f) == 1u &&
              f.model.state_lock_busy_count == 1,
              "same-state per-state lock serializes update");
        CHECK(sptm_sim_peek8(&f.sim,
                             state_va_for(0) +
                                 SPTM_GAPF_STATE_LOCK_OFF) == 0u,
              "same-state state lock released");
        if (stride == SPTM_GAPF_STRIDE_2721) {
            CHECK(sptm_sim_peek8(&f.sim,
                                 f.entry_va +
                                     SPTM_GAPF_ENTRY_LOCK_OFF) == 0u,
                  "same-state entry lock released");
        }
    }
}

static void test_backend_and_validation_errors(void)
{
    fixture f;
    sptm_gapf_op_result r;
    sptm_gapf_config cfg;
    sptm_model model;
    uint8_t small[16];
    sptm_sim_mem sim;
    sptm_krw_ops ops;

    CHECK(fixture_setup(&f, SPTM_PROFILE_2701, 4u, 0u) == SPTM_OK,
          "2701 read fault setup");
    f.sim.fail_reads = 1;
    sptm_sim_mem_reset_counts(&f.sim);
    CHECK(sptm_gapf_enable(&f.model, &f.state_a, &r) == SPTM_ERR_IO,
          "2701 read fault propagates");
    CHECK(f.sim.read_calls == 1u && f.sim.write_calls == 0u &&
          fixture_active(&f) == 0u &&
          sptm_sim_peek8(&f.sim,
                         state_va_for(0) + SPTM_GAPF_STATE_LOCK_OFF) == 0u,
          "read fault leaves memory untouched");

    CHECK(fixture_setup(&f, SPTM_PROFILE_2701, 4u, 0u) == SPTM_OK,
          "2701 write fault setup");
    f.sim.fail_writes = 1;
    sptm_sim_mem_reset_counts(&f.sim);
    CHECK(sptm_gapf_enable(&f.model, &f.state_a, &r) == SPTM_ERR_IO,
          "2701 write fault propagates");
    CHECK(f.sim.read_calls == 2u && f.sim.write_calls == 1u &&
          fixture_active(&f) == 0u &&
          sptm_sim_peek8(&f.sim,
                         state_va_for(0) + SPTM_GAPF_STATE_LOCK_OFF) == 0u,
          "write fault leaves state lock clear");

    CHECK(fixture_setup(&f, SPTM_PROFILE_2721, 4u, 0u) == SPTM_OK,
          "2721 read fault setup");
    f.sim.fail_reads = 1;
    sptm_sim_mem_reset_counts(&f.sim);
    CHECK(sptm_gapf_disable(&f.model, &f.state_a, &r) == SPTM_ERR_IO,
          "2721 read fault propagates on disable");
    CHECK(f.sim.write_calls == 0u && fixture_active(&f) == 0u,
          "2721 read fault makes no writes");

    memset(&cfg, 0, sizeof(cfg));
    memset(&model, 0, sizeof(model));
    memset(small, 0, sizeof(small));
    sptm_sim_mem_init(&sim, small, (uint64_t)sizeof(small), 0x1000ULL);
    ops = sptm_sim_mem_krw(&sim);
    CHECK(sptm_gapf_model_init(NULL, &cfg) == SPTM_ERR_INVALID,
          "model init NULL model");
    CHECK(sptm_gapf_model_init(&model, NULL) == SPTM_ERR_INVALID,
          "model init NULL cfg");
    sptm_gapf_config_init(&cfg, SPTM_PROFILE_2701);
    CHECK(sptm_gapf_model_init(&model, &cfg) == SPTM_ERR_INVALID,
          "model init missing krw callbacks");
    cfg.krw = ops;
    cfg.krw.read64 = NULL;
    CHECK(sptm_gapf_model_init(&model, &cfg) == SPTM_ERR_INVALID,
          "model init missing read64");
    cfg.krw = ops;
    cfg.krw.write64 = NULL;
    CHECK(sptm_gapf_model_init(&model, &cfg) == SPTM_ERR_INVALID,
          "model init missing write64");
    cfg.krw = ops;
    cfg.profile = (sptm_profile)0;
    CHECK(sptm_gapf_model_init(&model, &cfg) == SPTM_ERR_INVALID,
          "model init profile 0 rejected");
    cfg.profile = (sptm_profile)3;
    CHECK(sptm_gapf_model_init(&model, &cfg) == SPTM_ERR_INVALID,
          "model init profile 3 rejected");
    cfg.profile = SPTM_PROFILE_2701;
    CHECK(sptm_gapf_model_init(&model, &cfg) == SPTM_OK,
          "model init valid cfg");

    CHECK(sptm_gapf_enable(NULL, &f.state_a, &r) == SPTM_ERR_INVALID,
          "enable NULL model");
    CHECK(sptm_gapf_enable(&f.model, NULL, &r) == SPTM_ERR_INVALID,
          "enable NULL state");
    CHECK(sptm_gapf_disable(NULL, &f.state_a, &r) == SPTM_ERR_INVALID,
          "disable NULL model");
    CHECK(sptm_gapf_disable(&f.model, NULL, &r) == SPTM_ERR_INVALID,
          "disable NULL state");

    CHECK(fixture_setup(&f, SPTM_PROFILE_2721, 4u, 0u) == SPTM_OK,
          "NULL result setup");
    CHECK(sptm_gapf_enable(&f.model, &f.state_a, NULL) == SPTM_OK &&
          fixture_active(&f) == 1u,
          "enable accepts NULL result");
    CHECK(sptm_gapf_disable(&f.model, &f.state_a, NULL) == SPTM_OK &&
          fixture_active(&f) == 0u,
          "disable accepts NULL result");

    sptm_gapf_config_init(NULL, SPTM_PROFILE_2701);
    sptm_gapf_state_init(NULL, "X");
    sptm_gapf_model_set_hook(NULL, NULL, NULL);
    sptm_gapf_model_clear_stats(NULL);
    sptm_gapf_model_clear_stats(&f.model);
    CHECK(f.model.violation_count == 0 && f.model.panic_count == 0 &&
          f.model.last_violation_code == 0u &&
          f.model.last_violation_class == 0u &&
          f.model.last_violation_index == 0u &&
          f.model.last_violation_name == NULL &&
          f.model.config_skip_count == 0 &&
          f.model.config_inconsistency_count == 0 &&
          f.model.state_lock_busy_count == 0 &&
          f.model.counter_zero_count == 0 &&
          f.model.lock_mismatch_count == 0 &&
          f.model.underflow_count == 0,
          "clear_stats resets counters only");
    CHECK(sptm_status_str(SPTM_OK) != NULL &&
          sptm_status_str(SPTM_ERR_VIOLATION) != NULL &&
          sptm_status_str((sptm_status)999) != NULL,
          "status string helper");
}

static void test_index_and_pointer_validation(void)
{
    static const sptm_profile profiles[2] = {
        SPTM_PROFILE_2701, SPTM_PROFILE_2721
    };
    fixture f;
    sptm_gapf_op_result r;
    int i;

    for (i = 0; i < 2; i++) {
        uint64_t stride = (uint64_t)sptm_gapf_profile_stride(profiles[i]);
        uint64_t entry255 = BASE_VA + OFF_MAP + 255u * stride;

        CHECK(fixture_setup(&f, profiles[i], 2u, 0u) == SPTM_OK,
              "index 255 setup");
        sptm_sim_poke16(&f.sim,
                        entry255 + SPTM_GAPF_ENTRY_LIMIT_OFF, 2u);
        sptm_sim_poke16(&f.sim,
                        entry255 + SPTM_GAPF_ENTRY_ACTIVE_OFF, 0u);
        sptm_sim_poke8(&f.sim,
                       state_va_for(0) + SPTM_GAPF_STATE_MAP_INDEX_OFF, 255u);
        sptm_sim_poke8(&f.sim,
                       state_va_for(1) + SPTM_GAPF_STATE_MAP_INDEX_OFF, 255u);
        CHECK(sptm_gapf_enable(&f.model, &f.state_a, &r) == SPTM_OK,
              "index 255 enable OK");
        CHECK(sptm_sim_peek16(&f.sim,
                              entry255 +
                                  SPTM_GAPF_ENTRY_ACTIVE_OFF) == 1u &&
              fixture_active(&f) == 0u,
              "index 255 addressed correct map entry");
    }

    CHECK(fixture_setup(&f, SPTM_PROFILE_2701, 4u, 0u) == SPTM_OK,
          "zero map ptr setup");
    sptm_sim_poke64(&f.sim, BASE_VA + OFF_MAP_SLOT, 0u);
    CHECK(sptm_gapf_enable(&f.model, &f.state_a, &r) == SPTM_ERR_INVALID,
          "zero runtime map pointer rejected");
    CHECK(fixture_active(&f) == 0u &&
          sptm_sim_peek8(&f.sim,
                         state_va_for(0) + SPTM_GAPF_STATE_LOCK_OFF) == 0u,
          "zero map pointer leaves count unchanged and unlocks");

    CHECK(fixture_setup(&f, SPTM_PROFILE_2701, 4u, 0u) == SPTM_OK,
          "unaligned map ptr setup");
    sptm_sim_poke64(&f.sim, BASE_VA + OFF_MAP_SLOT, BASE_VA + OFF_MAP + 1u);
    CHECK(sptm_gapf_enable(&f.model, &f.state_a, &r) == SPTM_ERR_INVALID,
          "unaligned runtime map pointer rejected");
    CHECK(fixture_active(&f) == 0u, "unaligned map pointer no update");

    CHECK(fixture_setup(&f, SPTM_PROFILE_2701, 4u, 0u) == SPTM_OK,
          "map slot range setup");
    sptm_fill_set_test_fixture(&f.cfg.map_slot_va,
                               BASE_VA + (uint64_t)MEM_SIZE);
    CHECK(sptm_gapf_model_init(&f.model, &f.cfg) == SPTM_OK,
          "reinit map slot out of range");
    CHECK(sptm_gapf_enable(&f.model, &f.state_a, &r) == SPTM_ERR_RANGE,
          "map slot read range error propagates");
    CHECK(fixture_active(&f) == 0u &&
          sptm_sim_peek8(&f.sim,
                         state_va_for(0) + SPTM_GAPF_STATE_LOCK_OFF) == 0u,
          "map slot range error releases state lock");

    for (i = 0; i < 2; i++) {
        CHECK(fixture_setup(&f, profiles[i], 4u, 0u) == SPTM_OK,
              "entry range setup");
        sptm_sim_poke8(&f.sim,
                       state_va_for(0) + SPTM_GAPF_STATE_MAP_INDEX_OFF, 1u);
        sptm_sim_poke64(&f.sim, BASE_VA + OFF_MAP_SLOT, BASE_VA + 0x7ff8u);
        CHECK(sptm_gapf_enable(&f.model, &f.state_a, &r) == SPTM_ERR_RANGE,
              "entry access beyond simulated memory fails range");
        CHECK(fixture_active(&f) == 0u &&
              sptm_sim_peek8(&f.sim,
                             state_va_for(0) +
                                 SPTM_GAPF_STATE_LOCK_OFF) == 0u,
              "entry range error releases state lock");

        CHECK(fixture_setup(&f, profiles[i], 4u, 0u) == SPTM_OK,
              "overflow setup");
        sptm_sim_poke8(&f.sim,
                       state_va_for(0) + SPTM_GAPF_STATE_MAP_INDEX_OFF, 1u);
        sptm_sim_poke64(&f.sim, BASE_VA + OFF_MAP_SLOT,
                        0xfffffffffffffff8ULL);
        CHECK(sptm_gapf_enable(&f.model, &f.state_a, &r) ==
              SPTM_ERR_OVERFLOW,
              "checked arithmetic rejects entry address overflow");
        CHECK(fixture_active(&f) == 0u &&
              sptm_sim_peek8(&f.sim,
                             state_va_for(0) +
                                 SPTM_GAPF_STATE_LOCK_OFF) == 0u,
              "overflow error releases state lock");
    }
}

#define RUN_TEST(fn)                                                           \
    do {                                                                       \
        int before = g_failures;                                               \
        fn();                                                                  \
        printf("%s %s\n", g_failures == before ? "PASS" : "FAIL", #fn);        \
    } while (0)

int main(void)
{
    RUN_TEST(test_static_layout_and_fill_derivations);
    RUN_TEST(test_placeholder_adapter);
    RUN_TEST(test_fill_policy_and_fail_safe);
    RUN_TEST(test_wide_krw_helpers_and_sim_backend);
    RUN_TEST(test_normal_counter_transitions);
    RUN_TEST(test_lock_busy_and_scope_order);
    RUN_TEST(test_lock_release_mismatch);
    RUN_TEST(test_gate_skip_and_config_inconsistency);
    RUN_TEST(test_2701_lost_update_enable_race);
    RUN_TEST(test_2701_limit_bypass_race_vs_sequential);
    RUN_TEST(test_2701_disable_race_and_underflow);
    RUN_TEST(test_2721_entry_lock_serializes_and_violation);
    RUN_TEST(test_2721_disable_race_violation);
    RUN_TEST(test_same_state_contention_blocked);
    RUN_TEST(test_backend_and_validation_errors);
    RUN_TEST(test_index_and_pointer_validation);

    printf("SUMMARY checks=%d failures=%d\n", g_checks, g_failures);
    if (g_failures != 0) {
        fprintf(stderr, "FAIL: %d of %d checks failed\n", g_failures,
                g_checks);
        return 1;
    }
    printf("PASS: all %d checks passed\n", g_checks);
    return 0;
}

