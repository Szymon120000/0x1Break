/*
 * Host-compilable strict tests for the SPTM device-side C skeleton.
 *
 * All addresses and values below are SYNTHETIC test fixtures backed by a fake
 * memory region array.  Nothing here accesses a live kernel or device.
 */
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>

#include "sptm_adapter_0x1break.h"
#include "sptm_exploit.h"
#include "sptm_fill.h"
#include "sptm_krw.h"
#include "sptm_profile.h"
#include "sptm_probe.h"

/* Static evidence constants: compile-time checks against the documented
 * layout.  Additional descriptor checks happen at runtime below. */
_Static_assert(SPTM_T8110_GAPF_STATE_LOCK_OFFSET == 0x0bf7u,
               "state lock offset must be 0xbf7");
_Static_assert(SPTM_T8110_GAPF_STATE_MAP_INDEX_OFFSET == 0x0c16u,
               "state map index offset must be 0xc16");
_Static_assert(SPTM_T8110_GAPF_ENTRY_MAX_OFFSET == 0x000cu,
               "entry max offset must be 0xc");
_Static_assert(SPTM_T8110_GAPF_ENTRY_ACTIVE_OFFSET == 0x000eu,
               "entry active offset must be 0xe");
_Static_assert(SPTM_T8110_GAPF_ENTRY_LOCK_OFFSET == 0x0010u,
               "entry lock offset must be 0x10");
_Static_assert(SPTM_T8110_GAPF_ENTRY_STRIDE_2701 == 0x0010u,
               "27.0.1 entry stride must be 0x10");
_Static_assert(SPTM_T8110_GAPF_ENTRY_STRIDE_2721 == 0x0018u,
               "27.2.1 entry stride must be 0x18");
_Static_assert(SPTM_T8110_GAPF_MAP_GLOBAL_STATIC_VA ==
                   UINT64_C(0xfffffff027101380),
               "map global static VA must match evidence");
_Static_assert(SPTM_T8110_GAPF_MAP_GLOBAL_STATIC_OFFSET == UINT64_C(0xfd380),
               "map global offset from static image base must match");
_Static_assert(SPTM_MAP_INDEX_MAX == 255u,
               "map index is loaded with ldrb (0..255)");
_Static_assert(SPTM_T8110_GLOBAL_GATE_OFFSET == UINT64_C(0xfd369),
               "global gate offset must be 0xfd369");
_Static_assert(SPTM_T8110_GLOBAL_COMPLETION_OFFSET == UINT64_C(0xfd379),
               "global completion offset must be 0xfd379");
_Static_assert(SPTM_T8110_GLOBAL_BYTE_378_OFFSET == UINT64_C(0xfd378),
               "global CAS lock offset must be 0xfd378");
_Static_assert(SPTM_T8110_GAPF_STATE_LIFECYCLE_OFFSET == 0xbf8u,
               "state lifecycle offset must be 0xbf8");
_Static_assert(SPTM_T8110_GAPF_GATE_OFFSET == 0xc10u,
               "state gate offset must be 0xc10");
_Static_assert(SPTM_EXPLOIT_MAX_ATTEMPTS == 8u,
               "exploit attempts bound must stay 8");

/* ------------------------------------------------------------------ */
/* Test harness                                                        */
/* ------------------------------------------------------------------ */

static int g_checks;
static int g_failures;

#define CHECK(cond)                                                           \
    do {                                                                      \
        ++g_checks;                                                           \
        if (!(cond)) {                                                        \
            printf("  FAIL %s:%d: %s\n", __FILE__, __LINE__, #cond);          \
            ++g_failures;                                                     \
        }                                                                     \
    } while (0)

#define CHECK_U64(actual, expected)                                           \
    do {                                                                      \
        uint64_t a_ = (uint64_t)(actual);                                     \
        uint64_t e_ = (uint64_t)(expected);                                   \
        ++g_checks;                                                           \
        if (a_ != e_) {                                                       \
            printf("  FAIL %s:%d: %s (0x%llx) != %s (0x%llx)\n", __FILE__,    \
                   __LINE__, #actual, (unsigned long long)a_, #expected,      \
                   (unsigned long long)e_);                                   \
            ++g_failures;                                                     \
        }                                                                     \
    } while (0)

#define CHECK_STATUS(expr, expected)                                          \
    do {                                                                      \
        sptm_status_t s_ = (expr);                                            \
        sptm_status_t e_ = (expected);                                        \
        ++g_checks;                                                           \
        if (s_ != e_) {                                                       \
            printf("  FAIL %s:%d: %s -> %s, expected %s\n", __FILE__,         \
                   __LINE__, #expr, sptm_status_name(s_),                     \
                   sptm_status_name(e_));                                     \
            ++g_failures;                                                     \
        }                                                                     \
    } while (0)

static void run_test(const char *name, void (*fn)(void))
{
    int before_failures = g_failures;
    int before_checks = g_checks;

    fn();
    printf("%s %s (%d checks)\n",
           g_failures == before_failures ? "PASS" : "FAIL", name,
           g_checks - before_checks);
}

/* ------------------------------------------------------------------ */
/* Little-endian byte helpers for synthetic memory                     */
/* ------------------------------------------------------------------ */

static void put_u16(uint8_t *p, uint16_t v)
{
    p[0] = (uint8_t)(v & 0xffu);
    p[1] = (uint8_t)((v >> 8) & 0xffu);
}

static uint16_t get_u16(const uint8_t *p)
{
    return (uint16_t)((uint16_t)p[0] | ((uint16_t)p[1] << 8));
}

static void put_u64(uint8_t *p, uint64_t v)
{
    unsigned int i;

    for (i = 0; i < 8u; ++i) {
        p[i] = (uint8_t)((v >> (8u * i)) & UINT64_C(0xff));
    }
}

static uint64_t get_u64(const uint8_t *p)
{
    uint64_t v = 0;
    unsigned int i;

    for (i = 0; i < 8u; ++i) {
        v |= ((uint64_t)p[i]) << (8u * i);
    }
    return v;
}

/* ------------------------------------------------------------------ */
/* Fake 8-byte R/W backend                                             */
/* ------------------------------------------------------------------ */

#define FAKE_MAX_REGIONS 8

typedef struct fake_region {
    uint64_t base;
    size_t size;
    uint8_t *data;
    bool fault_reads;
    bool fault_writes;
} fake_region;

typedef struct fake_backend {
    fake_region regions[FAKE_MAX_REGIONS];
    size_t region_count;

    uint64_t kread_calls;
    uint64_t kwrite_calls;
    uint64_t kcall_calls;
    uint64_t bytes_read;
    uint64_t bytes_written;
    uint64_t unaligned_reads;
    uint64_t unaligned_writes;
    uint64_t out_of_range_reads;
    uint64_t out_of_range_writes;
    uint64_t last_read_addr;
    uint64_t last_write_addr;
    uint64_t fail_read_call;  /* 1-based; 0 disables */
    uint64_t fail_write_call; /* 1-based; 0 disables */
} fake_backend;

static void fake_init(fake_backend *fake)
{
    memset(fake, 0, sizeof(*fake));
}

static bool fake_add_region(fake_backend *fake, uint64_t base, uint8_t *data,
                            size_t size)
{
    fake_region *r;

    if (fake == NULL || data == NULL || size == 0 ||
        fake->region_count >= FAKE_MAX_REGIONS) {
        return false;
    }
    r = &fake->regions[fake->region_count++];
    r->base = base;
    r->size = size;
    r->data = data;
    r->fault_reads = false;
    r->fault_writes = false;
    return true;
}

static void fake_reset_stats(fake_backend *fake)
{
    fake->kread_calls = 0;
    fake->kwrite_calls = 0;
    fake->kcall_calls = 0;
    fake->bytes_read = 0;
    fake->bytes_written = 0;
    fake->unaligned_reads = 0;
    fake->unaligned_writes = 0;
    fake->out_of_range_reads = 0;
    fake->out_of_range_writes = 0;
    fake->last_read_addr = 0;
    fake->last_write_addr = 0;
    fake->fail_read_call = 0;
    fake->fail_write_call = 0;
}

static fake_region *fake_find_region(fake_backend *fake, uint64_t addr,
                                     size_t len)
{
    size_t i;

    for (i = 0; i < fake->region_count; ++i) {
        fake_region *r = &fake->regions[i];
        if (addr >= r->base) {
            uint64_t off = addr - r->base;
            if (off <= (uint64_t)r->size &&
                (uint64_t)len <= (uint64_t)r->size - off) {
                return r;
            }
        }
    }
    return NULL;
}

static sptm_status_t fake_kread64(void *ctx, uint64_t addr, uint64_t *out)
{
    fake_backend *fake = (fake_backend *)ctx;
    fake_region *r;

    if (fake == NULL || out == NULL) {
        return SPTM_INVALID;
    }
    ++fake->kread_calls;
    fake->last_read_addr = addr;
    if (!sptm_is_aligned(addr, 8u)) {
        ++fake->unaligned_reads;
        return SPTM_UNALIGNED;
    }
    if (fake->fail_read_call != 0 &&
        fake->kread_calls == fake->fail_read_call) {
        return SPTM_FAULT;
    }
    r = fake_find_region(fake, addr, 8u);
    if (r == NULL) {
        ++fake->out_of_range_reads;
        return SPTM_RANGE;
    }
    if (r->fault_reads) {
        return SPTM_FAULT;
    }
    memcpy(out, r->data + (size_t)(addr - r->base), 8u);
    fake->bytes_read += 8u;
    return SPTM_OK;
}

static sptm_status_t fake_kwrite64(void *ctx, uint64_t addr, uint64_t value)
{
    fake_backend *fake = (fake_backend *)ctx;
    fake_region *r;

    if (fake == NULL) {
        return SPTM_INVALID;
    }
    ++fake->kwrite_calls;
    fake->last_write_addr = addr;
    if (!sptm_is_aligned(addr, 8u)) {
        ++fake->unaligned_writes;
        return SPTM_UNALIGNED;
    }
    if (fake->fail_write_call != 0 &&
        fake->kwrite_calls == fake->fail_write_call) {
        return SPTM_FAULT;
    }
    r = fake_find_region(fake, addr, 8u);
    if (r == NULL) {
        ++fake->out_of_range_writes;
        return SPTM_RANGE;
    }
    if (r->fault_writes) {
        return SPTM_FAULT;
    }
    memcpy(r->data + (size_t)(addr - r->base), &value, 8u);
    fake->bytes_written += 8u;
    return SPTM_OK;
}

static sptm_status_t fake_kcall(void *ctx, uint64_t fn_addr,
                                const uint64_t *args, size_t nargs,
                                uint64_t *ret)
{
    fake_backend *fake = (fake_backend *)ctx;

    (void)fn_addr;
    (void)args;
    (void)nargs;
    (void)ret;
    if (fake == NULL) {
        return SPTM_INVALID;
    }
    ++fake->kcall_calls;
    return SPTM_UNSUPPORTED;
}

static void fake_ops_init(fake_backend *fake, sptm_krw_ops *ops)
{
    memset(ops, 0, sizeof(*ops));
    ops->ctx = fake;
    ops->kread64 = fake_kread64;
    ops->kwrite64 = fake_kwrite64;
    ops->kcall = fake_kcall;
}

/* ------------------------------------------------------------------ */
/* Synthetic probe fixture                                             */
/* ------------------------------------------------------------------ */

#define TEST_SLIDE UINT64_C(0x0000000001000000)
#define TEST_STATE_VA UINT64_C(0xfffffff000200000)
#define TEST_MAP_PTR UINT64_C(0xfffffff000300000)
#define TEST_INDEX UINT32_C(3)
#define TEST_ENTRY_MAX UINT16_C(8)
#define TEST_ENTRY_ACTIVE UINT16_C(2)
#define TEST_STATE_LOCK UINT8_C(0xa5)
#define TEST_ENTRY_LOCK UINT8_C(0x5a)
#define FIXTURE_STATE_SIZE 0x0c18u
#define FIXTURE_MAP_MAX_BYTES 0x2000u

typedef struct fixture {
    const sptm_profile *profile;
    sptm_fill_config fill;
    uint64_t slide;
    uint64_t state_va;
    uint64_t map_ptr;
    uint32_t index;
    uint64_t map_global_va;
    uint8_t global_mem[8];
    uint8_t state_mem[FIXTURE_STATE_SIZE];
    uint8_t map_mem[FIXTURE_MAP_MAX_BYTES];
    size_t map_region_size;
    fake_backend fake;
    sptm_krw_ops ops;
} fixture;

static void fixture_set_entry(fixture *f, uint32_t index, uint16_t max,
                              uint16_t active, uint8_t lock)
{
    size_t off = (size_t)index * (size_t)f->profile->entry_stride;

    if (off + (size_t)f->profile->entry_max_offset + 2u >
            FIXTURE_MAP_MAX_BYTES ||
        off + (size_t)f->profile->entry_active_offset + 2u >
            FIXTURE_MAP_MAX_BYTES) {
        return;
    }
    put_u16(f->map_mem + off + f->profile->entry_max_offset, max);
    put_u16(f->map_mem + off + f->profile->entry_active_offset, active);
    if (f->profile->has_entry_lock &&
        off + (size_t)f->profile->entry_lock_offset <
            FIXTURE_MAP_MAX_BYTES) {
        f->map_mem[off + f->profile->entry_lock_offset] = lock;
    }
}

static void fixture_init(fixture *f, const sptm_profile *profile)
{
    bool ok;

    memset(f, 0, sizeof(*f));
    f->profile = profile;
    f->slide = TEST_SLIDE;
    f->state_va = TEST_STATE_VA;
    f->map_ptr = TEST_MAP_PTR;
    f->index = TEST_INDEX;
    f->map_global_va = profile->static_map_global_va + f->slide;

    sptm_fill_config_init_test(&f->fill);
    CHECK_STATUS(sptm_fill_set_synthetic(&f->fill, SPTM_FILL_SPTM_SLIDE,
                                         f->slide),
                 SPTM_OK);
    CHECK_STATUS(sptm_fill_set_synthetic(&f->fill, SPTM_FILL_STATE_VA,
                                         f->state_va),
                 SPTM_OK);
    CHECK_STATUS(sptm_fill_set_synthetic(&f->fill, SPTM_FILL_MAP_PTR,
                                         f->map_ptr),
                 SPTM_OK);
    CHECK_STATUS(sptm_fill_set_synthetic(&f->fill, SPTM_FILL_MAP_INDEX,
                                         (uint64_t)f->index),
                 SPTM_OK);

    put_u64(f->global_mem, f->map_ptr);
    f->state_mem[profile->state_map_index_offset] = (uint8_t)f->index;
    f->state_mem[profile->state_lock_offset] = TEST_STATE_LOCK;

    f->map_region_size =
        ((size_t)f->index + 2u) * (size_t)profile->entry_stride;

    fake_init(&f->fake);
    ok = fake_add_region(&f->fake, f->map_global_va, f->global_mem,
                         sizeof(f->global_mem));
    CHECK(ok);
    ok = fake_add_region(&f->fake, f->state_va, f->state_mem,
                         sizeof(f->state_mem));
    CHECK(ok);
    ok = fake_add_region(&f->fake, f->map_ptr, f->map_mem,
                         f->map_region_size);
    CHECK(ok);
    fake_ops_init(&f->fake, &f->ops);
}

static void fixture_default_setup(fixture *f, const sptm_profile *profile)
{
    fixture_init(f, profile);
    fixture_set_entry(f, f->index, TEST_ENTRY_MAX, TEST_ENTRY_ACTIVE,
                      TEST_ENTRY_LOCK);
    /* Sentinels with different values in neighboring entries. */
    fixture_set_entry(f, f->index - 1u, 1u, 0u, 0x11u);
    fixture_set_entry(f, f->index + 1u, 9u, 9u, 0x22u);
}

static void fill_config_full_test(sptm_fill_config *cfg)
{
    sptm_fill_config_init_test(cfg);
    CHECK_STATUS(sptm_fill_set_synthetic(cfg, SPTM_FILL_SPTM_SLIDE,
                                         TEST_SLIDE),
                 SPTM_OK);
    CHECK_STATUS(sptm_fill_set_synthetic(cfg, SPTM_FILL_STATE_VA,
                                         TEST_STATE_VA),
                 SPTM_OK);
    CHECK_STATUS(sptm_fill_set_synthetic(cfg, SPTM_FILL_MAP_PTR,
                                         TEST_MAP_PTR),
                 SPTM_OK);
    CHECK_STATUS(sptm_fill_set_synthetic(cfg, SPTM_FILL_MAP_INDEX,
                                         (uint64_t)TEST_INDEX),
                 SPTM_OK);
}

static void fill_config_full_production_set(sptm_fill_config *cfg)
{
    sptm_fill_config_init(cfg);
    CHECK_STATUS(sptm_fill_set(cfg, SPTM_FILL_SPTM_SLIDE, TEST_SLIDE),
                 SPTM_OK);
    CHECK_STATUS(sptm_fill_set(cfg, SPTM_FILL_STATE_VA, TEST_STATE_VA),
                 SPTM_OK);
    CHECK_STATUS(sptm_fill_set(cfg, SPTM_FILL_MAP_PTR, TEST_MAP_PTR),
                 SPTM_OK);
    CHECK_STATUS(sptm_fill_set(cfg, SPTM_FILL_MAP_INDEX,
                               (uint64_t)TEST_INDEX),
                 SPTM_OK);
}

/* ------------------------------------------------------------------ */
/* Tests                                                               */
/* ------------------------------------------------------------------ */

static void test_profiles_and_static_evidence(void)
{
    const sptm_profile *p2701 = &sptm_profile_ios_27_0_1;
    const sptm_profile *p2721 = &sptm_profile_ios_27_2_1;
    sptm_profile bad;

    CHECK(p2701->ios_major == 27 && p2701->ios_minor == 0 &&
          p2701->ios_patch == 1);
    CHECK(p2721->ios_major == 27 && p2721->ios_minor == 2 &&
          p2721->ios_patch == 1);

    CHECK_U64(p2701->static_image_base, 0xfffffff027004000u);
    CHECK_U64(p2721->static_image_base, 0xfffffff027004000u);
    CHECK_U64(p2701->static_map_global_va, 0xfffffff027101380u);
    CHECK_U64(p2721->static_map_global_va, 0xfffffff027101380u);
    CHECK_U64(p2701->static_map_global_va - p2701->static_image_base,
              SPTM_T8110_GAPF_MAP_GLOBAL_STATIC_OFFSET);

    CHECK_U64(p2701->entry_stride, 0x10u);
    CHECK_U64(p2701->entry_max_offset, 0xcu);
    CHECK_U64(p2701->entry_active_offset, 0xeu);
    CHECK(!p2701->has_entry_lock);
    CHECK_U64(p2701->entry_lock_offset, 0u);
    CHECK_U64(p2701->state_lock_offset, 0xbf7u);
    CHECK_U64(p2701->state_map_index_offset, 0xc16u);
    CHECK_U64(p2701->enable_static_va, 0xfffffff0270c5d34u);
    CHECK_U64(p2701->disable_static_va, 0xfffffff0270c7620u);
    CHECK(p2701->violation_string == NULL);
    CHECK_U64(p2701->violation_class, 0u);
    CHECK_U64(p2701->violation_index, 0u);

    CHECK_U64(p2721->entry_stride, 0x18u);
    CHECK_U64(p2721->entry_max_offset, 0xcu);
    CHECK_U64(p2721->entry_active_offset, 0xeu);
    CHECK(p2721->has_entry_lock);
    CHECK_U64(p2721->entry_lock_offset, 0x10u);
    CHECK_U64(p2721->state_lock_offset, 0xbf7u);
    CHECK_U64(p2721->state_map_index_offset, 0xc16u);
    CHECK_U64(p2721->enable_static_va, 0xfffffff0270c68f8u);
    CHECK_U64(p2721->disable_static_va, 0xfffffff0270c8364u);
    CHECK(p2721->violation_string != NULL);
    CHECK(p2721->violation_string != NULL &&
          strcmp(p2721->violation_string,
                 "VIOLATION_T8110_DART_UNGANG_GAPF_RACE") == 0);
    CHECK_U64(p2721->violation_class, 6u);
    CHECK_U64(p2721->violation_index, 40u);

    CHECK(sptm_profile_is_valid(p2701));
    CHECK(sptm_profile_is_valid(p2721));
    CHECK(sptm_profile_by_ios(27, 0, 1) == p2701);
    CHECK(sptm_profile_by_ios(27, 2, 1) == p2721);
    CHECK(sptm_profile_by_ios(27, 0, 2) == NULL);
    CHECK(sptm_profile_by_ios(26, 0, 1) == NULL);
    CHECK(sptm_profile_by_name(p2701->name) == p2701);
    CHECK(sptm_profile_by_name(p2721->name) == p2721);
    CHECK(sptm_profile_by_name("not a profile") == NULL);
    CHECK(sptm_profile_by_name(NULL) == NULL);
    CHECK(!sptm_profile_is_valid(NULL));

    bad = *p2721;
    bad.entry_stride = 0x10u;
    bad.has_entry_lock = true;
    bad.entry_lock_offset = 0x10u;
    CHECK(!sptm_profile_is_valid(&bad));

    bad = *p2721;
    bad.has_entry_lock = false;
    bad.entry_lock_offset = 0x10u;
    CHECK(!sptm_profile_is_valid(&bad));

    bad = *p2721;
    bad.has_entry_lock = true;
    bad.entry_lock_offset = 0u;
    CHECK(!sptm_profile_is_valid(&bad));

    bad = *p2721;
    bad.static_map_global_va += 8u;
    CHECK(!sptm_profile_is_valid(&bad));

    bad = *p2721;
    bad.violation_class = 0u;
    CHECK(!sptm_profile_is_valid(&bad));

    CHECK(sptm_status_name(SPTM_OK) != NULL);
    CHECK(sptm_status_name(SPTM_FILL_UNSET) != NULL);
    CHECK(sptm_status_name(SPTM_INVALID) != NULL);
    CHECK(sptm_status_name(SPTM_UNALIGNED) != NULL);
    CHECK(sptm_status_name(SPTM_RANGE) != NULL);
    CHECK(sptm_status_name(SPTM_OVERFLOW) != NULL);
    CHECK(sptm_status_name(SPTM_UNSUPPORTED) != NULL);
    CHECK(sptm_status_name(SPTM_NOT_IMPLEMENTED) != NULL);
    CHECK(sptm_status_name(SPTM_SYNTHETIC_FORBIDDEN) != NULL);
    CHECK(sptm_status_name(SPTM_FAULT) != NULL);
    CHECK(sptm_status_name(SPTM_BAD_INDEX) != NULL);
    CHECK(sptm_status_name((sptm_status_t)9999) != NULL);
}

static void test_adapter_placeholder(void)
{
    sptm_krw_ops ops;
    sptm_krw_ops selected;
    uint64_t out = UINT64_C(0xdeadbeefcafef00d);
    uint64_t arg = 1;
    uint64_t fn = UINT64_C(0xfffffff000500000);

    memset(&ops, 0xaa, sizeof(ops));
    CHECK_STATUS(sptm_0x1break_ops_init(&ops), SPTM_OK);
    CHECK(ops.ctx == NULL);
    CHECK(ops.kread64 != NULL);
    CHECK(ops.kwrite64 != NULL);
    CHECK(ops.kcall != NULL);
    CHECK_STATUS(sptm_krw_validate(&ops), SPTM_OK);

    CHECK_STATUS(sptm_kread64(&ops, TEST_STATE_VA, &out),
                 SPTM_NOT_IMPLEMENTED);
    CHECK_U64(out, 0xdeadbeefcafef00du);
    CHECK_STATUS(sptm_kwrite64(&ops, TEST_STATE_VA, 0), SPTM_NOT_IMPLEMENTED);
    CHECK_STATUS(sptm_kcall(&ops, fn, &arg, 1u, &out),
                 SPTM_NOT_IMPLEMENTED);
    CHECK_U64(out, 0xdeadbeefcafef00du);
    CHECK_STATUS(sptm_kcall(&ops, fn, NULL, 0, NULL), SPTM_NOT_IMPLEMENTED);

    CHECK_STATUS(sptm_0x1break_ops_init(NULL), SPTM_INVALID);
    CHECK_STATUS(sptm_adapter_select(SPTM_ADAPTER_0X1BREAK_PLACEHOLDER,
                                     &selected),
                 SPTM_OK);
    CHECK(selected.ctx == NULL);
    CHECK(selected.kread64 != NULL && selected.kwrite64 != NULL &&
          selected.kcall != NULL);

    CHECK_STATUS(sptm_adapter_select(SPTM_ADAPTER_0X1BREAK_LIVE, &selected),
                 SPTM_UNSUPPORTED);
    CHECK(selected.ctx == NULL && selected.kread64 == NULL &&
          selected.kwrite64 == NULL && selected.kcall == NULL);

    CHECK_STATUS(sptm_adapter_select(SPTM_ADAPTER_NONE, &selected),
                 SPTM_UNSUPPORTED);
    CHECK(selected.kread64 == NULL && selected.kwrite64 == NULL &&
          selected.kcall == NULL);

    CHECK_STATUS(sptm_adapter_select((sptm_adapter_kind)99, &selected),
                 SPTM_INVALID);
    CHECK(selected.kread64 == NULL);
    CHECK_STATUS(sptm_adapter_select(SPTM_ADAPTER_0X1BREAK_PLACEHOLDER,
                                     NULL),
                 SPTM_INVALID);

    CHECK(sptm_adapter_kind_name(SPTM_ADAPTER_NONE) != NULL);
    CHECK(sptm_adapter_kind_name(SPTM_ADAPTER_0X1BREAK_PLACEHOLDER) != NULL);
    CHECK(sptm_adapter_kind_name(SPTM_ADAPTER_0X1BREAK_LIVE) != NULL);
    CHECK(sptm_adapter_kind_name((sptm_adapter_kind)99) != NULL);
}

static void test_fill_gating(void)
{
    sptm_fill_config cfg;
    sptm_fill_report report;
    fake_backend spy;
    sptm_krw_ops spy_ops;
    sptm_probe_plan plan;
    uint32_t i;

    fake_init(&spy);
    fake_ops_init(&spy, &spy_ops);

    sptm_fill_config_init(&cfg);
    CHECK(cfg.mode == SPTM_MODE_PRODUCTION);
    for (i = 0; i < (uint32_t)SPTM_FILL_COUNT; ++i) {
        CHECK(cfg.fields[i].state == SPTM_FIELD_UNSET);
        CHECK_U64(cfg.fields[i].value, 0u);
    }
    memset(&report, 0, sizeof(report));
    CHECK_STATUS(sptm_fill_validate(&cfg, SPTM_FILL_MASK_READ, &report),
                 SPTM_FILL_UNSET);
    CHECK_U64(report.missing_mask, SPTM_FILL_MASK_READ);
    CHECK_U64(report.invalid_mask, 0u);
    CHECK_U64(report.synthetic_mask, 0u);
    CHECK(report.first_bad == SPTM_FILL_SPTM_SLIDE);
    CHECK_STATUS(sptm_fill_validate(&cfg, SPTM_FILL_MASK_LOCK_WRITE,
                                    &report),
                 SPTM_FILL_UNSET);
    CHECK_U64(report.missing_mask, SPTM_FILL_MASK_LOCK_WRITE);

    sptm_fill_config_init_test(&cfg);
    CHECK(cfg.mode == SPTM_MODE_TEST_SYNTHETIC);
    CHECK_STATUS(sptm_fill_validate(&cfg, SPTM_FILL_MASK_READ, &report),
                 SPTM_FILL_UNSET);

    /* Production-set path (non-synthetic bindings). */
    fill_config_full_production_set(&cfg);
    CHECK_STATUS(sptm_fill_validate(&cfg, SPTM_FILL_MASK_READ, &report),
                 SPTM_OK);
    CHECK_U64(report.missing_mask, 0u);
    CHECK_U64(report.invalid_mask, 0u);
    CHECK_U64(report.synthetic_mask, 0u);
    CHECK(report.first_bad == SPTM_FILL_COUNT);

    /* Synthetic accepted only in test mode. */
    sptm_fill_config_init_test(&cfg);
    CHECK_STATUS(sptm_fill_set_synthetic(&cfg, SPTM_FILL_SPTM_SLIDE,
                                         TEST_SLIDE),
                 SPTM_OK);
    CHECK_STATUS(sptm_fill_set_synthetic(&cfg, SPTM_FILL_STATE_VA,
                                         TEST_STATE_VA),
                 SPTM_OK);
    CHECK_STATUS(sptm_fill_set_synthetic(&cfg, SPTM_FILL_MAP_PTR,
                                         TEST_MAP_PTR),
                 SPTM_OK);
    CHECK_STATUS(sptm_fill_set_synthetic(&cfg, SPTM_FILL_MAP_INDEX,
                                         (uint64_t)TEST_INDEX),
                 SPTM_OK);
    CHECK_STATUS(sptm_fill_validate(&cfg, SPTM_FILL_MASK_READ, &report),
                 SPTM_OK);
    CHECK_U64(report.synthetic_mask, SPTM_FILL_MASK_READ);
    CHECK(report.first_bad == SPTM_FILL_COUNT);

    /* Production rejects synthetic fields and makes zero backend calls. */
    cfg.mode = SPTM_MODE_PRODUCTION;
    CHECK_STATUS(sptm_fill_validate(&cfg, SPTM_FILL_MASK_READ, &report),
                 SPTM_SYNTHETIC_FORBIDDEN);
    CHECK_U64(report.synthetic_mask, SPTM_FILL_MASK_READ);
    fake_reset_stats(&spy);
    memset(&plan, 0x55, sizeof(plan));
    CHECK_STATUS(sptm_probe_plan_build(&sptm_profile_ios_27_0_1, &cfg,
                                       &spy_ops, &plan),
                 SPTM_SYNTHETIC_FORBIDDEN);
    CHECK_U64(spy.kread_calls, 0u);
    CHECK_U64(spy.kwrite_calls, 0u);
    CHECK_U64(spy.kcall_calls, 0u);
    CHECK(plan.profile == NULL);

    /* Production cannot bind synthetic values at all. */
    sptm_fill_config_init(&cfg);
    CHECK_STATUS(sptm_fill_set_synthetic(&cfg, SPTM_FILL_SPTM_SLIDE, 0),
                 SPTM_SYNTHETIC_FORBIDDEN);
    CHECK(cfg.fields[SPTM_FILL_SPTM_SLIDE].state == SPTM_FIELD_UNSET);

    /* Each required FILL missing rejects before any backend call. */
    for (i = 0; i < (uint32_t)SPTM_FILL_COUNT; ++i) {
        uint32_t bit = SPTM_FILL_BIT(i);
        bool required = (SPTM_FILL_MASK_READ & bit) != 0;

        fill_config_full_test(&cfg);
        sptm_fill_clear(&cfg, (sptm_fill_id)i);
        CHECK(cfg.fields[i].state == SPTM_FIELD_UNSET);
        CHECK_U64(cfg.fields[i].value, 0u);
        if (!required) {
            CHECK_STATUS(sptm_fill_validate(&cfg, SPTM_FILL_MASK_READ,
                                            &report),
                         SPTM_OK);
            continue;
        }
        CHECK_STATUS(sptm_fill_validate(&cfg, SPTM_FILL_MASK_READ, &report),
                     SPTM_FILL_UNSET);
        CHECK_U64(report.missing_mask, bit);
        CHECK(report.first_bad == (sptm_fill_id)i);

        fake_reset_stats(&spy);
        memset(&plan, 0x77, sizeof(plan));
        CHECK_STATUS(sptm_probe_plan_build(&sptm_profile_ios_27_0_1, &cfg,
                                           &spy_ops, &plan),
                     SPTM_FILL_UNSET);
        CHECK_U64(spy.kread_calls, 0u);
        CHECK_U64(spy.kwrite_calls, 0u);
        CHECK_U64(spy.kcall_calls, 0u);
        CHECK(plan.profile == NULL);
    }

    /* Missing optional fields fail only when the lock-write mask requires
     * them; the read-only mask ignores them. */
    fill_config_full_test(&cfg);
    CHECK_STATUS(sptm_fill_validate(&cfg, SPTM_FILL_MASK_LOCK_WRITE,
                                    &report),
                 SPTM_FILL_UNSET);
    CHECK_U64(report.missing_mask,
              SPTM_FILL_BIT(SPTM_FILL_S3_6_C15_C8_0_NONCE) |
                  SPTM_FILL_BIT(SPTM_FILL_S3_6_C15_C11_1_14B8_BYTE));
    CHECK_STATUS(sptm_fill_set_synthetic(&cfg,
                                         SPTM_FILL_S3_6_C15_C8_0_NONCE,
                                         UINT64_C(0x1122334455667788)),
                 SPTM_OK);
    CHECK_STATUS(sptm_fill_set_synthetic(&cfg,
                                         SPTM_FILL_S3_6_C15_C11_1_14B8_BYTE,
                                         0x5au),
                 SPTM_OK);
    CHECK_STATUS(sptm_fill_validate(&cfg, SPTM_FILL_MASK_LOCK_WRITE,
                                    &report),
                 SPTM_OK);
    CHECK_U64(report.synthetic_mask, SPTM_FILL_MASK_LOCK_WRITE);

    /* Invalid required values are rejected before any backend call. */
    {
        struct {
            sptm_fill_id id;
            uint64_t value;
            bool lock_mask;
        } cases[] = {
            {SPTM_FILL_SPTM_SLIDE, 0x1001u, false},
            {SPTM_FILL_STATE_VA, 0x0000100000000000u, false},
            {SPTM_FILL_STATE_VA, 0xfffffff000200004u, false},
            {SPTM_FILL_MAP_PTR, 0u, false},
            {SPTM_FILL_MAP_PTR, 0xfffffff000300004u, false},
            {SPTM_FILL_MAP_INDEX, 256u, false},
            {SPTM_FILL_S3_6_C15_C8_0_NONCE, 0u, true},
            {SPTM_FILL_S3_6_C15_C11_1_14B8_BYTE, 0x100u, true},
        };
        size_t c;

        for (c = 0; c < sizeof(cases) / sizeof(cases[0]); ++c) {
            uint32_t mask =
                cases[c].lock_mask ? SPTM_FILL_MASK_LOCK_WRITE
                                   : SPTM_FILL_MASK_READ;
            fill_config_full_test(&cfg);
            if (cases[c].lock_mask) {
                CHECK_STATUS(
                    sptm_fill_set_synthetic(&cfg,
                                            SPTM_FILL_S3_6_C15_C8_0_NONCE,
                                            UINT64_C(0x1122334455667788)),
                    SPTM_OK);
                CHECK_STATUS(
                    sptm_fill_set_synthetic(
                        &cfg, SPTM_FILL_S3_6_C15_C11_1_14B8_BYTE, 0x5au),
                    SPTM_OK);
            }
            CHECK_STATUS(sptm_fill_set_synthetic(&cfg, cases[c].id,
                                                 cases[c].value),
                         SPTM_OK);
            CHECK_STATUS(sptm_fill_validate(&cfg, mask, &report),
                         SPTM_INVALID);
            CHECK((report.invalid_mask & SPTM_FILL_BIT(cases[c].id)) != 0);

            if (!cases[c].lock_mask) {
                fake_reset_stats(&spy);
                memset(&plan, 0x33, sizeof(plan));
                CHECK_STATUS(sptm_probe_plan_build(
                                 &sptm_profile_ios_27_0_1, &cfg, &spy_ops,
                                 &plan),
                             SPTM_INVALID);
                CHECK_U64(spy.kread_calls, 0u);
                CHECK_U64(spy.kwrite_calls, 0u);
                CHECK_U64(spy.kcall_calls, 0u);
            }
        }
    }

    /* Validation/setter argument checks and descriptor table. */
    CHECK_STATUS(sptm_fill_validate(NULL, SPTM_FILL_MASK_READ, &report),
                 SPTM_INVALID);
    CHECK_STATUS(sptm_fill_set(NULL, SPTM_FILL_SPTM_SLIDE, 0),
                 SPTM_INVALID);
    CHECK_STATUS(sptm_fill_set(&cfg, (sptm_fill_id)99, 0), SPTM_INVALID);
    CHECK_STATUS(sptm_fill_set_synthetic(&cfg, (sptm_fill_id)99, 0),
                 SPTM_INVALID);
    CHECK(sptm_fill_descriptor((sptm_fill_id)SPTM_FILL_COUNT) == NULL);
    for (i = 0; i < (uint32_t)SPTM_FILL_COUNT; ++i) {
        const sptm_fill_desc *d = sptm_fill_descriptor((sptm_fill_id)i);
        CHECK(d != NULL);
        if (d != NULL) {
            CHECK(d->name != NULL && d->name[0] != '\0');
            CHECK(d->derivation != NULL && d->derivation[0] != '\0');
        }
    }
    {
        const sptm_fill_desc *slide_d =
            sptm_fill_descriptor(SPTM_FILL_SPTM_SLIDE);
        const sptm_fill_desc *state_d =
            sptm_fill_descriptor(SPTM_FILL_STATE_VA);
        const sptm_fill_desc *index_d =
            sptm_fill_descriptor(SPTM_FILL_MAP_INDEX);
        CHECK(slide_d != NULL &&
              strstr(slide_d->derivation, "0xfffffff027101380") != NULL);
        CHECK(slide_d != NULL &&
              strstr(slide_d->derivation, "KASLR") != NULL);
        CHECK(state_d != NULL &&
              strstr(state_d->derivation, "0xbf7") != NULL);
        CHECK(state_d != NULL &&
              strstr(state_d->derivation, "0xc16") != NULL);
        CHECK(index_d != NULL &&
              strstr(index_d->derivation, "0xc16") != NULL);
    }
}

static void test_address_derivation(void)
{
    const sptm_profile *p2701 = &sptm_profile_ios_27_0_1;
    const sptm_profile *p2721 = &sptm_profile_ios_27_2_1;
    uint64_t out = UINT64_C(0x123456789abcdef0);
    uint64_t expected;

    CHECK_STATUS(sptm_addr_add(UINT64_C(0x1000), UINT64_C(0x234), &out),
                 SPTM_OK);
    CHECK_U64(out, 0x1234u);
    CHECK_STATUS(sptm_addr_add(UINT64_MAX, 1u, &out), SPTM_OVERFLOW);
    CHECK_U64(out, 0x1234u);

    CHECK_STATUS(sptm_addr_mul(3u, 0x10u, &out), SPTM_OK);
    CHECK_U64(out, 0x30u);
    CHECK_STATUS(sptm_addr_mul(3u, 0x18u, &out), SPTM_OK);
    CHECK_U64(out, 0x48u);
    CHECK_STATUS(sptm_addr_mul(UINT64_MAX, 2u, &out), SPTM_OVERFLOW);
    CHECK_STATUS(sptm_addr_mul(0u, UINT64_MAX, &out), SPTM_OK);
    CHECK_U64(out, 0u);

    expected = p2701->static_map_global_va + TEST_SLIDE;
    CHECK_U64(expected, 0xfffffff028101380u);
    CHECK_STATUS(sptm_addr_map_global(p2701, TEST_SLIDE, &out), SPTM_OK);
    CHECK_U64(out, expected);
    CHECK_STATUS(sptm_addr_map_global(p2721, TEST_SLIDE, &out), SPTM_OK);
    CHECK_U64(out, expected);
    CHECK_STATUS(sptm_addr_map_global(p2701, 0x1001u, &out), SPTM_INVALID);
    CHECK_STATUS(sptm_addr_map_global(p2701, 0u, &out), SPTM_OK);
    CHECK_U64(out, 0xfffffff027101380u);
    CHECK_STATUS(sptm_addr_map_global(p2701, UINT64_C(0xfffffffffffff000),
                                      &out),
                 SPTM_OVERFLOW);
    CHECK_STATUS(sptm_addr_map_global(NULL, TEST_SLIDE, &out), SPTM_INVALID);
    CHECK_STATUS(sptm_addr_map_global(p2701, TEST_SLIDE, NULL),
                 SPTM_INVALID);

    CHECK_STATUS(sptm_addr_map_entry(p2701, TEST_MAP_PTR, 3u, &out),
                 SPTM_OK);
    CHECK_U64(out, TEST_MAP_PTR + 0x30u);
    CHECK_STATUS(sptm_addr_map_entry(p2721, TEST_MAP_PTR, 3u, &out),
                 SPTM_OK);
    CHECK_U64(out, TEST_MAP_PTR + 0x48u);

    CHECK_STATUS(sptm_addr_map_entry(p2701, TEST_MAP_PTR, 255u, &out),
                 SPTM_OK);
    CHECK_U64(out, TEST_MAP_PTR + 0xff0u);
    CHECK_STATUS(sptm_addr_map_entry(p2721, TEST_MAP_PTR, 255u, &out),
                 SPTM_OK);
    CHECK_U64(out, TEST_MAP_PTR + 0x17e8u);
    CHECK_STATUS(sptm_addr_map_entry(p2701, TEST_MAP_PTR, 256u, &out),
                 SPTM_BAD_INDEX);
    CHECK_STATUS(sptm_addr_map_entry(p2701, 0x0000100000000000u, 0u, &out),
                 SPTM_INVALID);
    CHECK_STATUS(sptm_addr_map_entry(p2701, TEST_MAP_PTR + 4u, 0u, &out),
                 SPTM_UNALIGNED);
    CHECK_STATUS(sptm_addr_map_entry(p2701, UINT64_C(0xfffffffffffffff0), 1u,
                                     &out),
                 SPTM_OVERFLOW);
    CHECK_STATUS(sptm_addr_map_entry(p2721, UINT64_C(0xfffffffffffffff0), 1u,
                                     &out),
                 SPTM_OVERFLOW);

    /* State fields and alignment policy. */
    CHECK_STATUS(sptm_addr_state_field(p2701, TEST_STATE_VA, 0xbf7u, 1u, &out),
                 SPTM_OK);
    CHECK_U64(out, TEST_STATE_VA + 0xbf7u);
    CHECK_STATUS(sptm_addr_state_field(p2701, TEST_STATE_VA, 0xbf7u, 2u, &out),
                 SPTM_UNALIGNED);
    CHECK_STATUS(sptm_addr_state_field(p2701, TEST_STATE_VA, 0xc16u, 1u, &out),
                 SPTM_OK);
    CHECK_U64(out, TEST_STATE_VA + 0xc16u);
    CHECK_STATUS(sptm_addr_state_field(p2701, TEST_STATE_VA, 0xc16u, 2u, &out),
                 SPTM_OK);
    CHECK_U64(out, TEST_STATE_VA + 0xc16u);
    CHECK_STATUS(sptm_addr_state_field(p2701, TEST_STATE_VA + 4u, 0xbf7u, 1u,
                                       &out),
                 SPTM_UNALIGNED);
    CHECK_STATUS(sptm_addr_state_field(p2701, 0x1000u, 0xbf7u, 1u, &out),
                 SPTM_INVALID);
    CHECK_STATUS(sptm_addr_state_field(p2701, UINT64_C(0xfffffffffffffff8),
                                       0x10u, 1u, &out),
                 SPTM_OVERFLOW);
    CHECK_STATUS(sptm_addr_state_field(p2701, TEST_STATE_VA, 0xbf7u, 3u, &out),
                 SPTM_INVALID);
    CHECK_STATUS(sptm_addr_state_field(p2701, TEST_STATE_VA, 0xbf8u, 8u, &out),
                 SPTM_OK);
    CHECK_STATUS(sptm_addr_state_field(p2701, TEST_STATE_VA, 0xbf7u, 8u, &out),
                 SPTM_UNALIGNED);

    /* Entry fields: +0xc/+0xe u16 and +0x10 byte lock. */
    {
        uint64_t entry = TEST_MAP_PTR + 0x30u;
        CHECK_STATUS(sptm_addr_entry_field(p2701, entry, 0xcu, 2u, &out),
                     SPTM_OK);
        CHECK_U64(out, entry + 0xcu);
        CHECK_STATUS(sptm_addr_entry_field(p2701, entry, 0xeu, 2u, &out),
                     SPTM_OK);
        CHECK_U64(out, entry + 0xeu);
        CHECK_STATUS(sptm_addr_entry_field(p2701, entry, 0x10u, 1u, &out),
                     SPTM_OK);
        CHECK_U64(out, entry + 0x10u);
        CHECK_STATUS(sptm_addr_entry_field(p2701, entry, 0xcu, 8u, &out),
                     SPTM_UNALIGNED);
        CHECK_STATUS(sptm_addr_entry_field(p2701, entry + 4u, 0xcu, 2u, &out),
                     SPTM_UNALIGNED);
    }
    {
        uint64_t entry = TEST_MAP_PTR + 0x48u;
        CHECK_STATUS(sptm_addr_entry_field(p2721, entry, 0x10u, 1u, &out),
                     SPTM_OK);
        CHECK_U64(out, entry + 0x10u);
    }
}

static void check_plan_2701(const fixture *f, const sptm_probe_plan *plan)
{
    CHECK(plan->profile == f->profile);
    CHECK_U64(plan->sptm_slide, f->slide);
    CHECK_U64(plan->map_global_va, f->map_global_va);
    CHECK_U64(plan->state_va, f->state_va);
    CHECK_U64(plan->map_ptr, f->map_ptr);
    CHECK_U64(plan->map_index, f->index);
    CHECK_U64(plan->entry_va, f->map_ptr + 3u * 0x10u);
    CHECK_U64(plan->entry_max, TEST_ENTRY_MAX);
    CHECK_U64(plan->entry_active, TEST_ENTRY_ACTIVE);
    CHECK(!plan->has_entry_lock);
    CHECK_U64(plan->entry_lock, 0u);
    CHECK_U64(plan->state_lock, TEST_STATE_LOCK);
}

static void test_probe_2701(void)
{
    fixture f;
    sptm_probe_plan plan;
    uint64_t value = 0;
    uint16_t v16 = 0;
    uint8_t v8 = 0;

    fixture_default_setup(&f, &sptm_profile_ios_27_0_1);
    CHECK_STATUS(sptm_fill_validate(&f.fill, SPTM_FILL_MASK_READ, NULL),
                 SPTM_OK);

    memset(&plan, 0xaa, sizeof(plan));
    CHECK_STATUS(sptm_probe_plan_build(&sptm_profile_ios_27_0_1, &f.fill,
                                       &f.ops, &plan),
                 SPTM_OK);
    check_plan_2701(&f, &plan);
    CHECK_U64(f.fake.kread_calls, 5u);
    CHECK_U64(f.fake.kwrite_calls, 0u);
    CHECK_U64(f.fake.kcall_calls, 0u);
    CHECK_U64(f.fake.unaligned_reads, 0u);
    CHECK_U64(f.fake.unaligned_writes, 0u);
    CHECK_U64(f.fake.out_of_range_reads, 0u);
    CHECK_U64(f.fake.out_of_range_writes, 0u);
    CHECK_U64(f.fake.bytes_read, 40u);
    CHECK_U64(f.fake.bytes_written, 0u);
    CHECK_U64(f.fake.last_read_addr, f.state_va + 0xbf0u);
    CHECK((f.fake.last_read_addr % 8u) == 0u);
    CHECK(f.map_mem[f.index * f.profile->entry_stride +
                    f.profile->entry_max_offset] ==
          (uint8_t)(TEST_ENTRY_MAX & 0xffu));
    CHECK(f.map_mem[f.index * f.profile->entry_stride +
                    f.profile->entry_active_offset] ==
          (uint8_t)(TEST_ENTRY_ACTIVE & 0xffu));

    /* Mismatch between FILL and the read map pointer. */
    {
        fixture g;
        fixture_init(&g, &sptm_profile_ios_27_0_1);
        fixture_set_entry(&g, g.index, TEST_ENTRY_MAX, TEST_ENTRY_ACTIVE, 0);
        put_u64(g.global_mem, TEST_MAP_PTR + 0x100u);
        fake_reset_stats(&g.fake);
        memset(&plan, 0xaa, sizeof(plan));
        CHECK_STATUS(sptm_probe_plan_build(&sptm_profile_ios_27_0_1, &g.fill,
                                           &g.ops, &plan),
                     SPTM_INVALID);
        CHECK_U64(g.fake.kread_calls, 1u);
        CHECK_U64(g.fake.kwrite_calls, 0u);
        CHECK(plan.profile == NULL);
    }

    /* Zero/noncanonical map pointer in global. */
    {
        fixture g;
        fixture_init(&g, &sptm_profile_ios_27_0_1);
        put_u64(g.global_mem, 0u);
        fake_reset_stats(&g.fake);
        CHECK_STATUS(sptm_probe_plan_build(&sptm_profile_ios_27_0_1, &g.fill,
                                           &g.ops, &plan),
                     SPTM_INVALID);
        CHECK_U64(g.fake.kread_calls, 1u);
    }
    {
        fixture g;
        fixture_init(&g, &sptm_profile_ios_27_0_1);
        put_u64(g.global_mem, UINT64_C(0x12345678));
        fake_reset_stats(&g.fake);
        CHECK_STATUS(sptm_probe_plan_build(&sptm_profile_ios_27_0_1, &g.fill,
                                           &g.ops, &plan),
                     SPTM_INVALID);
        CHECK_U64(g.fake.kread_calls, 1u);
    }

    /* Mismatch between FILL index and state+0xc16. */
    {
        fixture g;
        fixture_default_setup(&g, &sptm_profile_ios_27_0_1);
        g.state_mem[g.profile->state_map_index_offset] = 4u;
        fake_reset_stats(&g.fake);
        CHECK_STATUS(sptm_probe_plan_build(&sptm_profile_ios_27_0_1, &g.fill,
                                           &g.ops, &plan),
                     SPTM_INVALID);
        CHECK_U64(g.fake.kread_calls, 2u);
        CHECK_U64(g.fake.kwrite_calls, 0u);
    }

    /* Max = 0, index >= max, active > max. */
    {
        fixture g;
        fixture_init(&g, &sptm_profile_ios_27_0_1);
        g.index = 0;
        g.fill.fields[SPTM_FILL_MAP_INDEX].value = 0;
        g.state_mem[g.profile->state_map_index_offset] = 0;
        fixture_set_entry(&g, 0u, 0u, 0u, 0);
        fake_reset_stats(&g.fake);
        CHECK_STATUS(sptm_probe_plan_build(&sptm_profile_ios_27_0_1, &g.fill,
                                           &g.ops, &plan),
                     SPTM_RANGE);
        CHECK_U64(g.fake.kread_calls, 3u);
        CHECK_U64(g.fake.kwrite_calls, 0u);
    }
    {
        fixture g;
        fixture_default_setup(&g, &sptm_profile_ios_27_0_1);
        fixture_set_entry(&g, g.index, 3u, 2u, 0);
        fake_reset_stats(&g.fake);
        CHECK_STATUS(sptm_probe_plan_build(&sptm_profile_ios_27_0_1, &g.fill,
                                           &g.ops, &plan),
                     SPTM_BAD_INDEX);
        CHECK_U64(g.fake.kread_calls, 3u);
    }
    {
        fixture g;
        fixture_default_setup(&g, &sptm_profile_ios_27_0_1);
        fixture_set_entry(&g, g.index, 8u, 9u, 0);
        fake_reset_stats(&g.fake);
        CHECK_STATUS(sptm_probe_plan_build(&sptm_profile_ios_27_0_1, &g.fill,
                                           &g.ops, &plan),
                     SPTM_INVALID);
        CHECK_U64(g.fake.kread_calls, 4u);
    }

    /* Out-of-range map entry / backend size truncation. */
    {
        fixture g;
        fixture_default_setup(&g, &sptm_profile_ios_27_0_1);
        g.fake.regions[2].size = 4u;
        fake_reset_stats(&g.fake);
        CHECK_STATUS(sptm_probe_plan_build(&sptm_profile_ios_27_0_1, &g.fill,
                                           &g.ops, &plan),
                     SPTM_RANGE);
        CHECK_U64(g.fake.kread_calls, 3u);
        CHECK_U64(g.fake.out_of_range_reads, 1u);
        CHECK_U64(g.fake.kwrite_calls, 0u);
    }
    {
        fixture g;
        fixture_init(&g, &sptm_profile_ios_27_0_1);
        g.index = 255u;
        g.fill.fields[SPTM_FILL_MAP_INDEX].value = 255u;
        g.state_mem[g.profile->state_map_index_offset] = 255u;
        g.map_region_size = 0x100u;
        g.fake.regions[2].size = g.map_region_size;
        fake_reset_stats(&g.fake);
        CHECK_STATUS(sptm_probe_plan_build(&sptm_profile_ios_27_0_1, &g.fill,
                                           &g.ops, &plan),
                     SPTM_RANGE);
        CHECK_U64(g.fake.kread_calls, 3u);
        CHECK_U64(g.fake.kwrite_calls, 0u);
        CHECK_U64(g.fake.unaligned_reads, 0u);
    }

    /* Error propagation: injected read faults at first, middle, and region. */
    {
        fixture g;
        fixture_default_setup(&g, &sptm_profile_ios_27_0_1);
        fake_reset_stats(&g.fake);
        g.fake.fail_read_call = 1u;
        CHECK_STATUS(sptm_probe_plan_build(&sptm_profile_ios_27_0_1, &g.fill,
                                           &g.ops, &plan),
                     SPTM_FAULT);
        CHECK_U64(g.fake.kread_calls, 1u);
        CHECK_U64(g.fake.kwrite_calls, 0u);
    }
    {
        fixture g;
        fixture_default_setup(&g, &sptm_profile_ios_27_0_1);
        fake_reset_stats(&g.fake);
        g.fake.fail_read_call = 4u; /* active field read */
        CHECK_STATUS(sptm_probe_plan_build(&sptm_profile_ios_27_0_1, &g.fill,
                                           &g.ops, &plan),
                     SPTM_FAULT);
        CHECK_U64(g.fake.kread_calls, 4u);
        CHECK_U64(g.fake.kwrite_calls, 0u);
    }
    {
        fixture g;
        fixture_default_setup(&g, &sptm_profile_ios_27_0_1);
        fake_reset_stats(&g.fake);
        g.fake.regions[1].fault_reads = true; /* state region */
        CHECK_STATUS(sptm_probe_plan_build(&sptm_profile_ios_27_0_1, &g.fill,
                                           &g.ops, &plan),
                     SPTM_FAULT);
        CHECK_U64(g.fake.kread_calls, 2u);
    }

    /* Unaligned policy on direct and wide helpers. */
    {
        fixture g;
        fixture_default_setup(&g, &sptm_profile_ios_27_0_1);
        fake_reset_stats(&g.fake);
        CHECK_STATUS(sptm_kread64(&g.ops, g.state_va + 1u, &value),
                     SPTM_UNALIGNED);
        CHECK_U64(g.fake.kread_calls, 0u);
        CHECK_STATUS(sptm_kwrite64(&g.ops, g.state_va + 1u, 0),
                     SPTM_UNALIGNED);
        CHECK_U64(g.fake.kwrite_calls, 0u);

        CHECK_STATUS(sptm_read8(&g.ops, g.state_va + 0xbf7u, &v8), SPTM_OK);
        CHECK_U64(v8, TEST_STATE_LOCK);
        CHECK_U64(g.fake.kread_calls, 1u);
        CHECK_U64(g.fake.unaligned_reads, 0u);
        CHECK_U64(g.fake.last_read_addr, g.state_va + 0xbf0u);

        CHECK_STATUS(sptm_read16(&g.ops, g.state_va + 0xc17u, &v16),
                     SPTM_UNALIGNED);
        CHECK_U64(g.fake.kread_calls, 1u);
        CHECK_STATUS(sptm_read16(&g.ops, g.state_va + 0xc16u, &v16), SPTM_OK);
        CHECK_U64(v16, TEST_INDEX);
        CHECK_U64(g.fake.kread_calls, 2u);
        CHECK_U64(g.fake.unaligned_reads, 0u);
    }

    /* Production mode rejects synthetic fixture before any call. */
    {
        fixture g;
        fixture_default_setup(&g, &sptm_profile_ios_27_0_1);
        g.fill.mode = SPTM_MODE_PRODUCTION;
        fake_reset_stats(&g.fake);
        memset(&plan, 0xaa, sizeof(plan));
        CHECK_STATUS(sptm_probe_plan_build(&sptm_profile_ios_27_0_1, &g.fill,
                                           &g.ops, &plan),
                     SPTM_SYNTHETIC_FORBIDDEN);
        CHECK_U64(g.fake.kread_calls, 0u);
        CHECK_U64(g.fake.kwrite_calls, 0u);
        CHECK(plan.profile == NULL);
    }
}

static void test_probe_2721(void)
{
    fixture f;
    sptm_probe_plan plan;

    fixture_default_setup(&f, &sptm_profile_ios_27_2_1);
    memset(&plan, 0xaa, sizeof(plan));
    CHECK_STATUS(sptm_probe_plan_build(&sptm_profile_ios_27_2_1, &f.fill,
                                       &f.ops, &plan),
                 SPTM_OK);
    CHECK(plan.profile == &sptm_profile_ios_27_2_1);
    CHECK_U64(plan.sptm_slide, TEST_SLIDE);
    CHECK_U64(plan.map_global_va, f.map_global_va);
    CHECK_U64(plan.state_va, TEST_STATE_VA);
    CHECK_U64(plan.map_ptr, TEST_MAP_PTR);
    CHECK_U64(plan.map_index, TEST_INDEX);
    CHECK_U64(plan.entry_va, TEST_MAP_PTR + 3u * 0x18u);
    CHECK_U64(plan.entry_max, TEST_ENTRY_MAX);
    CHECK_U64(plan.entry_active, TEST_ENTRY_ACTIVE);
    CHECK(plan.has_entry_lock);
    CHECK_U64(plan.entry_lock, TEST_ENTRY_LOCK);
    CHECK_U64(plan.state_lock, TEST_STATE_LOCK);

    CHECK_U64(f.fake.kread_calls, 6u);
    CHECK_U64(f.fake.kwrite_calls, 0u);
    CHECK_U64(f.fake.kcall_calls, 0u);
    CHECK_U64(f.fake.unaligned_reads, 0u);
    CHECK_U64(f.fake.out_of_range_reads, 0u);
    CHECK_U64(f.fake.bytes_read, 48u);
    CHECK_U64(f.fake.bytes_written, 0u);
    CHECK_U64(f.fake.last_read_addr, plan.entry_va + 0x10u);
    CHECK((f.fake.last_read_addr % 8u) == 0u);

    /* Lock byte 0 is a valid read value, not an error. */
    fixture_set_entry(&f, f.index, TEST_ENTRY_MAX, TEST_ENTRY_ACTIVE, 0u);
    fake_reset_stats(&f.fake);
    CHECK_STATUS(sptm_probe_plan_build(&sptm_profile_ios_27_2_1, &f.fill,
                                       &f.ops, &plan),
                 SPTM_OK);
    CHECK(plan.has_entry_lock);
    CHECK_U64(plan.entry_lock, 0u);
    CHECK_U64(f.fake.kread_calls, 6u);
    CHECK_U64(f.fake.kwrite_calls, 0u);

    /* Neighboring 27.2.1 entries must not be read as target fields. */
    fixture_set_entry(&f, f.index - 1u, 0x44u, 0x33u, 0x77u);
    fixture_set_entry(&f, f.index + 1u, 0x99u, 0x88u, 0x66u);
    fixture_set_entry(&f, f.index, 0x21u, 0x11u, 0x42u);
    fake_reset_stats(&f.fake);
    CHECK_STATUS(sptm_probe_plan_build(&sptm_profile_ios_27_2_1, &f.fill,
                                       &f.ops, &plan),
                 SPTM_OK);
    CHECK_U64(plan.entry_max, 0x21u);
    CHECK_U64(plan.entry_active, 0x11u);
    CHECK_U64(plan.entry_lock, 0x42u);
    CHECK_U64(plan.entry_va, TEST_MAP_PTR + 3u * 0x18u);
    CHECK_U64(f.fake.kwrite_calls, 0u);
}

static bool only_range_changed(const uint8_t *before, const uint8_t *after,
                               size_t n, size_t off, size_t len)
{
    size_t i;

    for (i = 0; i < n; ++i) {
        if (i >= off && i < off + len) {
            continue;
        }
        if (before[i] != after[i]) {
            return false;
        }
    }
    return true;
}

static void test_wide_rmw_helpers(void)
{
    static uint8_t mem[32];
    static uint8_t small[30];
    fake_backend fake;
    sptm_krw_ops ops;
    const uint64_t base = UINT64_C(0xfffffff000400000);
    const uint64_t small_base = UINT64_C(0xfffffff000500000);
    uint8_t before[32];
    uint64_t v64 = 0;
    uint16_t v16 = 0;
    uint8_t v8 = 0;
    size_t i;

    for (i = 0; i < sizeof(mem); ++i) {
        mem[i] = (uint8_t)(0x10u + i);
    }
    for (i = 0; i < sizeof(small); ++i) {
        small[i] = (uint8_t)(0x60u + i);
    }
    fake_init(&fake);
    CHECK(fake_add_region(&fake, base, mem, sizeof(mem)));
    CHECK(fake_add_region(&fake, small_base, small, sizeof(small)));
    fake_ops_init(&fake, &ops);

    /* write16 at +2: one aligned read and one aligned write, neighbors kept. */
    memcpy(before, mem, sizeof(mem));
    fake_reset_stats(&fake);
    CHECK_STATUS(sptm_write16(&ops, base + 2u, 0xbeefu), SPTM_OK);
    CHECK_U64(get_u16(mem + 2), 0xbeefu);
    CHECK(only_range_changed(before, mem, sizeof(mem), 2u, 2u));
    CHECK_U64(fake.kread_calls, 1u);
    CHECK_U64(fake.kwrite_calls, 1u);
    CHECK_U64(fake.unaligned_reads, 0u);
    CHECK_U64(fake.unaligned_writes, 0u);
    CHECK_U64(fake.last_read_addr, base);
    CHECK_U64(fake.last_write_addr, base);

    /* write8 at +7. */
    memcpy(before, mem, sizeof(mem));
    fake_reset_stats(&fake);
    CHECK_STATUS(sptm_write8(&ops, base + 7u, 0xaau), SPTM_OK);
    CHECK_U64(mem[7], 0xaau);
    CHECK(only_range_changed(before, mem, sizeof(mem), 7u, 1u));
    CHECK_U64(fake.kread_calls, 1u);
    CHECK_U64(fake.kwrite_calls, 1u);
    CHECK_U64(fake.last_read_addr, base);
    CHECK_U64(fake.last_write_addr, base);

    /* write16 at +6 stays in word 0. */
    memcpy(before, mem, sizeof(mem));
    fake_reset_stats(&fake);
    CHECK_STATUS(sptm_write16(&ops, base + 6u, 0x5566u), SPTM_OK);
    CHECK_U64(get_u16(mem + 6), 0x5566u);
    CHECK(only_range_changed(before, mem, sizeof(mem), 6u, 2u));
    CHECK_U64(fake.kread_calls, 1u);
    CHECK_U64(fake.kwrite_calls, 1u);
    CHECK_U64(fake.last_read_addr, base);
    CHECK_U64(fake.last_write_addr, base);

    /* write32 at +8. */
    memcpy(before, mem, sizeof(mem));
    fake_reset_stats(&fake);
    CHECK_STATUS(sptm_write32(&ops, base + 8u, 0x11223344u), SPTM_OK);
    CHECK_U64(get_u64(mem + 8) & UINT64_C(0xffffffff), 0x11223344u);
    CHECK(only_range_changed(before, mem, sizeof(mem), 8u, 4u));
    CHECK_U64(fake.kread_calls, 1u);
    CHECK_U64(fake.kwrite_calls, 1u);
    CHECK_U64(fake.last_read_addr, base + 8u);
    CHECK_U64(fake.last_write_addr, base + 8u);

    /* write32 at +4 (same 8-byte word, upper half). */
    memcpy(before, mem, sizeof(mem));
    fake_reset_stats(&fake);
    CHECK_STATUS(sptm_write32(&ops, base + 4u, 0xa1b2c3d4u), SPTM_OK);
    CHECK_U64(get_u64(mem + 4) & UINT64_C(0xffffffff), 0xa1b2c3d4u);
    CHECK(only_range_changed(before, mem, sizeof(mem), 4u, 4u));
    CHECK_U64(fake.kread_calls, 1u);
    CHECK_U64(fake.kwrite_calls, 1u);
    CHECK_U64(fake.last_read_addr, base);
    CHECK_U64(fake.last_write_addr, base);

    /* Direct aligned 64-bit write and read use one call each. */
    fake_reset_stats(&fake);
    CHECK_STATUS(sptm_kwrite64(&ops, base + 16u, UINT64_C(0x0102030405060708)),
                 SPTM_OK);
    CHECK_U64(get_u64(mem + 16), 0x0102030405060708u);
    CHECK_U64(fake.kwrite_calls, 1u);
    CHECK_U64(fake.last_write_addr, base + 16u);
    CHECK_STATUS(sptm_kread64(&ops, base + 16u, &v64), SPTM_OK);
    CHECK_U64(v64, 0x0102030405060708u);
    CHECK_U64(fake.kread_calls, 1u);

    /* Generic byte write: unaligned byte range +9..+11 uses aligned RMW. */
    memcpy(before, mem, sizeof(mem));
    fake_reset_stats(&fake);
    {
        const uint8_t bytes[3] = {0xdeu, 0xadu, 0xbeu};
        CHECK_STATUS(sptm_kwrite_bytes(&ops, base + 9u, bytes, sizeof(bytes)),
                     SPTM_OK);
        CHECK_U64(mem[9], 0xdeu);
        CHECK_U64(mem[10], 0xadu);
        CHECK_U64(mem[11], 0xbeu);
        CHECK(only_range_changed(before, mem, sizeof(mem), 9u, 3u));
        CHECK_U64(fake.kread_calls, 1u);
        CHECK_U64(fake.kwrite_calls, 1u);
        CHECK_U64(fake.last_read_addr, base + 8u);
        CHECK_U64(fake.last_write_addr, base + 8u);
        CHECK_U64(fake.unaligned_reads, 0u);
        CHECK_U64(fake.unaligned_writes, 0u);
    }

    /* Unaligned typed helpers and direct ops are rejected with no call. */
    memcpy(before, mem, sizeof(mem));
    fake_reset_stats(&fake);
    CHECK_STATUS(sptm_write16(&ops, base + 1u, 0x1234u), SPTM_UNALIGNED);
    CHECK_STATUS(sptm_write32(&ops, base + 2u, 0u), SPTM_UNALIGNED);
    CHECK_STATUS(sptm_kwrite64(&ops, base + 1u, 0u), SPTM_UNALIGNED);
    CHECK_STATUS(sptm_write8(&ops, base + 1u, mem[1]), SPTM_OK); /* byte wide */
    CHECK_U64(fake.kwrite_calls, 1u);
    CHECK_U64(fake.kread_calls, 1u);
    CHECK_U64(fake.unaligned_reads, 0u);
    CHECK_U64(fake.unaligned_writes, 0u);
    CHECK(memcmp(before, mem, sizeof(mem)) == 0);

    /* Out-of-range typed write: read fails before any write is issued. */
    fake_reset_stats(&fake);
    CHECK_STATUS(sptm_write16(&ops, base + 32u, 0x1111u), SPTM_RANGE);
    CHECK_U64(fake.kread_calls, 1u);
    CHECK_U64(fake.kwrite_calls, 0u);
    CHECK_U64(fake.out_of_range_reads, 1u);
    CHECK_U64(fake.out_of_range_writes, 0u);

    /* Truncated 30-byte region: write32 at +28 needs bytes 24..31, so the
     * aligned read fails with RANGE and no write occurs. */
    {
        fake_backend fake2;
        sptm_krw_ops ops2;
        uint8_t before_small[30];
        memcpy(before_small, small, sizeof(small));
        fake_init(&fake2);
        CHECK(fake_add_region(&fake2, small_base, small, sizeof(small)));
        fake_ops_init(&fake2, &ops2);
        CHECK_STATUS(sptm_write32(&ops2, small_base + 28u, 0xdeadbeefu),
                     SPTM_RANGE);
        CHECK_U64(fake2.kread_calls, 1u);
        CHECK_U64(fake2.kwrite_calls, 0u);
        CHECK_U64(fake2.out_of_range_reads, 1u);
        CHECK(memcmp(before_small, small, sizeof(small)) == 0);
    }

    /* Null/high-address checks. */
    CHECK_STATUS(sptm_write16(NULL, base, 0), SPTM_INVALID);
    CHECK_STATUS(sptm_read16(&ops, base, NULL), SPTM_INVALID);
    CHECK_STATUS(sptm_read16(NULL, base, &v16), SPTM_INVALID);
    fake_reset_stats(&fake);
    CHECK_STATUS(sptm_read8(&ops, base + 31u, &v8), SPTM_OK);
    CHECK_U64(v8, mem[31]);
    CHECK_U64(fake.kread_calls, 1u);
    CHECK_U64(fake.unaligned_reads, 0u);
    CHECK_U64(fake.last_read_addr, base + 24u);
}

static void test_read_helpers_and_fake_kcall(void)
{
    static uint8_t mem[16];
    fake_backend fake;
    sptm_krw_ops ops;
    const uint64_t base = UINT64_C(0xfffffff000600000);
    uint8_t b = 0;
    uint16_t v16 = 0;
    uint32_t v32 = 0;
    uint64_t v64 = 0;
    size_t i;

    for (i = 0; i < sizeof(mem); ++i) {
        mem[i] = (uint8_t)(0xa0u + i);
    }
    fake_init(&fake);
    CHECK(fake_add_region(&fake, base, mem, sizeof(mem)));
    fake_ops_init(&fake, &ops);

    CHECK_STATUS(sptm_read8(&ops, base, &b), SPTM_OK);
    CHECK_U64(b, 0xa0u);
    CHECK_STATUS(sptm_read8(&ops, base + 15u, &b), SPTM_OK);
    CHECK_U64(b, 0xafu);
    CHECK_STATUS(sptm_read16(&ops, base + 2u, &v16), SPTM_OK);
    CHECK_U64(v16, 0xa3a2u);
    CHECK_STATUS(sptm_read32(&ops, base + 4u, &v32), SPTM_OK);
    CHECK_U64(v32, 0xa7a6a5a4u);
    CHECK_STATUS(sptm_kread64(&ops, base + 8u, &v64), SPTM_OK);
    CHECK_U64(v64, get_u64(mem + 8));
    CHECK_U64(fake.kread_calls, 5u);
    CHECK_U64(fake.unaligned_reads, 0u);
    CHECK_U64(fake.out_of_range_reads, 0u);
    CHECK_U64(fake.bytes_read, 40u);
    CHECK((fake.last_read_addr % 8u) == 0u);

    fake_reset_stats(&fake);
    {
        uint8_t buf[6];
        size_t j;

        CHECK_STATUS(sptm_kread_bytes(&ops, base + 3u, buf, sizeof(buf)),
                     SPTM_OK);
        for (j = 0; j < sizeof(buf); ++j) {
            CHECK_U64(buf[j], mem[3u + j]);
        }
        CHECK_U64(fake.kread_calls, 2u);
        CHECK_U64(fake.unaligned_reads, 0u);
        CHECK_U64(fake.bytes_read, 16u);
    }

    fake_reset_stats(&fake);
    CHECK_STATUS(sptm_read16(&ops, base + 1u, &v16), SPTM_UNALIGNED);
    CHECK_STATUS(sptm_read32(&ops, base + 2u, &v32), SPTM_UNALIGNED);
    CHECK_STATUS(sptm_kread64(&ops, base + 4u, &v64), SPTM_UNALIGNED);
    CHECK_U64(fake.kread_calls, 0u);

    CHECK_STATUS(sptm_read8(&ops, base + 15u, &b), SPTM_OK);
    CHECK_U64(fake.kread_calls, 1u);
    CHECK_STATUS(sptm_read8(&ops, base + 16u, &b), SPTM_RANGE);
    CHECK_U64(fake.kread_calls, 2u);
    CHECK_U64(fake.out_of_range_reads, 1u);
    CHECK_U64(fake.unaligned_reads, 0u);
    fake_reset_stats(&fake);
    CHECK_STATUS(sptm_kread_bytes(&ops, UINT64_MAX, &b, 2u), SPTM_OVERFLOW);
    CHECK_U64(fake.kread_calls, 0u);
    CHECK_STATUS(sptm_kwrite_bytes(&ops, UINT64_MAX, &b, 2u), SPTM_OVERFLOW);
    CHECK_U64(fake.kwrite_calls, 0u);
    CHECK_STATUS(sptm_kread_bytes(&ops, base, NULL, 0u), SPTM_OK);
    CHECK_U64(fake.kread_calls, 0u);
    CHECK_STATUS(sptm_kread_bytes(&ops, base, NULL, 1u), SPTM_INVALID);
    CHECK_STATUS(sptm_kread_bytes(NULL, base, &b, 1u), SPTM_INVALID);

    /* Fake backend kcall returns UNSUPPORTED and touches no memory. */
    fake_reset_stats(&fake);
    CHECK_STATUS(sptm_kcall(&ops, UINT64_C(0xfffffff000500000), NULL, 0, NULL),
                 SPTM_UNSUPPORTED);
    CHECK_U64(fake.kcall_calls, 1u);
    CHECK_U64(fake.kread_calls, 0u);
    CHECK_U64(fake.kwrite_calls, 0u);
    {
        uint64_t args[2] = {1u, 2u};
        CHECK_STATUS(sptm_kcall(&ops, UINT64_C(0xfffffff000500000), args, 2u,
                                &v64),
                     SPTM_UNSUPPORTED);
        CHECK_U64(fake.kcall_calls, 2u);
        CHECK_U64(fake.kread_calls, 0u);
        CHECK_U64(fake.kwrite_calls, 0u);
    }
    CHECK_STATUS(sptm_kcall(&ops, 0, NULL, 1u, NULL), SPTM_INVALID);
    CHECK_STATUS(sptm_kcall(NULL, 0, NULL, 0, NULL), SPTM_INVALID);

    /* Ops validation rejects incomplete callback tables. */
    {
        sptm_krw_ops incomplete = ops;
        incomplete.kcall = NULL;
        CHECK_STATUS(sptm_krw_validate(&incomplete), SPTM_INVALID);
        CHECK_STATUS(sptm_krw_validate(NULL), SPTM_INVALID);
        CHECK_STATUS(sptm_kread64(&incomplete, base, &v64), SPTM_INVALID);
    }
}


/* ------------------------------------------------------------------ */
/* Exploit driver synthetic fixture and fake trigger                  */
/* ------------------------------------------------------------------ */

#define TEST_PEER_STATE_VA UINT64_C(0xfffffff000210000)
#define TEST_GLOBAL_ARENA_OFFSET UINT64_C(0xfd350)
#define TEST_GLOBAL_SIZE 0x40u
#define TEST_GLOBAL_GATE_OFFSET 0x19u
#define TEST_GLOBAL_COMPLETION_OFFSET 0x29u
#define TEST_GLOBAL_MAP_OFFSET 0x30u
#define TEST_ENTRY_KEY UINT64_C(0x1122334455667788)
#define TEST_ENTRY_MATCH UINT32_C(0x88776655)
#define TEST_INITIAL_ACTIVE UINT16_C(2)
#define TEST_PEER_INDEX UINT32_C(3)
#define TEST_EXPLOIT_GATE UINT8_C(1)
#define TEST_GLOBAL_GATE UINT8_C(1)
#define TEST_GLOBAL_COMPLETION UINT8_C(0)

typedef struct exploit_fixture {
    const sptm_profile *profile;
    sptm_fill_config fill;
    uint64_t slide;
    uint64_t target_state_va;
    uint64_t peer_state_va;
    uint64_t map_ptr;
    uint64_t map_global_va;
    uint64_t global_base_va;
    uint64_t entry_va;
    uint32_t target_index;
    uint32_t peer_index;
    uint8_t global_mem[TEST_GLOBAL_SIZE];
    uint8_t target_mem[FIXTURE_STATE_SIZE];
    uint8_t peer_mem[FIXTURE_STATE_SIZE];
    uint8_t map_mem[FIXTURE_MAP_MAX_BYTES];
    size_t map_region_size;
    fake_backend fake;
    sptm_krw_ops ops;
} exploit_fixture;

static void exploit_set_state(exploit_fixture *f, uint8_t *mem,
                              uint8_t index, uint8_t lifecycle,
                              uint8_t lock, uint8_t gate)
{
    mem[f->profile->state_map_index_offset] = index;
    mem[SPTM_T8110_GAPF_STATE_LIFECYCLE_OFFSET] = lifecycle;
    mem[f->profile->state_lock_offset] = lock;
    mem[SPTM_T8110_GAPF_GATE_OFFSET] = gate;
}

static void exploit_set_entry(exploit_fixture *f, uint32_t index,
                              uint16_t max, uint16_t active)
{
    size_t off = (size_t)index * (size_t)f->profile->entry_stride;

    put_u64(f->map_mem + off + SPTM_T8110_GAPF_ENTRY_KEY_OFFSET,
            TEST_ENTRY_KEY);
    {
        uint8_t *m = f->map_mem + off + SPTM_T8110_GAPF_ENTRY_MATCH_OFFSET;
        m[0] = (uint8_t)(TEST_ENTRY_MATCH & 0xffu);
        m[1] = (uint8_t)((TEST_ENTRY_MATCH >> 8) & 0xffu);
        m[2] = (uint8_t)((TEST_ENTRY_MATCH >> 16) & 0xffu);
        m[3] = (uint8_t)((TEST_ENTRY_MATCH >> 24) & 0xffu);
    }
    put_u16(f->map_mem + off + f->profile->entry_max_offset, max);
    put_u16(f->map_mem + off + f->profile->entry_active_offset, active);
}

static void exploit_fixture_init(exploit_fixture *f, const sptm_profile *p)
{
    bool ok;

    memset(f, 0, sizeof(*f));
    f->profile = p;
    f->slide = TEST_SLIDE;
    f->target_state_va = TEST_STATE_VA;
    f->peer_state_va = TEST_PEER_STATE_VA;
    f->map_ptr = TEST_MAP_PTR;
    f->target_index = TEST_INDEX;
    f->peer_index = TEST_PEER_INDEX;
    f->map_global_va = p->static_map_global_va + f->slide;
    f->global_base_va = p->static_image_base +
                        TEST_GLOBAL_ARENA_OFFSET + f->slide;
    f->entry_va = f->map_ptr +
                  (uint64_t)f->target_index * p->entry_stride;

    sptm_fill_config_init_test(&f->fill);
    CHECK_STATUS(sptm_fill_set_synthetic(&f->fill, SPTM_FILL_SPTM_SLIDE,
                                         f->slide),
                 SPTM_OK);
    CHECK_STATUS(sptm_fill_set_synthetic(&f->fill, SPTM_FILL_STATE_VA,
                                         f->target_state_va),
                 SPTM_OK);
    CHECK_STATUS(sptm_fill_set_synthetic(&f->fill, SPTM_FILL_MAP_PTR,
                                         f->map_ptr),
                 SPTM_OK);
    CHECK_STATUS(sptm_fill_set_synthetic(&f->fill, SPTM_FILL_MAP_INDEX,
                                         f->target_index),
                 SPTM_OK);
    CHECK_STATUS(sptm_fill_set_synthetic(&f->fill,
                                         SPTM_FILL_PEER_STATE_VA,
                                         f->peer_state_va),
                 SPTM_OK);
    CHECK_STATUS(sptm_fill_set_synthetic(&f->fill,
                                         SPTM_FILL_PEER_MAP_INDEX,
                                         f->peer_index),
                 SPTM_OK);
    CHECK_STATUS(sptm_fill_set_synthetic(&f->fill,
                                         SPTM_FILL_GLOBAL_GATE_BYTE,
                                         TEST_GLOBAL_GATE),
                 SPTM_OK);
    CHECK_STATUS(sptm_fill_set_synthetic(&f->fill,
                                         SPTM_FILL_GLOBAL_COMPLETION_BYTE,
                                         TEST_GLOBAL_COMPLETION),
                 SPTM_OK);
    CHECK_STATUS(sptm_fill_set_synthetic(&f->fill,
                                         SPTM_FILL_TARGET_STATE_GATE,
                                         TEST_EXPLOIT_GATE),
                 SPTM_OK);
    CHECK_STATUS(sptm_fill_set_synthetic(&f->fill,
                                         SPTM_FILL_PEER_STATE_GATE,
                                         TEST_EXPLOIT_GATE),
                 SPTM_OK);

    put_u64(f->global_mem + TEST_GLOBAL_MAP_OFFSET, f->map_ptr);
    f->global_mem[TEST_GLOBAL_GATE_OFFSET] = TEST_GLOBAL_GATE;
    f->global_mem[TEST_GLOBAL_COMPLETION_OFFSET] = TEST_GLOBAL_COMPLETION;

    exploit_set_state(f, f->target_mem, (uint8_t)f->target_index,
                      SPTM_EXPLOIT_LIFECYCLE_READY, 0u,
                      TEST_EXPLOIT_GATE);
    exploit_set_state(f, f->peer_mem, (uint8_t)f->peer_index,
                      SPTM_EXPLOIT_LIFECYCLE_READY, 0u,
                      TEST_EXPLOIT_GATE);
    exploit_set_entry(f, f->target_index, TEST_ENTRY_MAX,
                      TEST_INITIAL_ACTIVE);
    f->map_region_size = FIXTURE_MAP_MAX_BYTES;

    fake_init(&f->fake);
    ok = fake_add_region(&f->fake, f->global_base_va, f->global_mem,
                         sizeof(f->global_mem));
    CHECK(ok);
    ok = fake_add_region(&f->fake, f->target_state_va, f->target_mem,
                         sizeof(f->target_mem));
    CHECK(ok);
    ok = fake_add_region(&f->fake, f->peer_state_va, f->peer_mem,
                         sizeof(f->peer_mem));
    CHECK(ok);
    ok = fake_add_region(&f->fake, f->map_ptr, f->map_mem,
                         f->map_region_size);
    CHECK(ok);
    fake_ops_init(&f->fake, &f->ops);
}

typedef struct fake_trigger {
    fake_backend *fake;
    uint8_t *target_mem;
    uint8_t *peer_mem;
    uint8_t *map_mem;
    uint8_t *global_mem;
    uint64_t target_va;
    uint64_t peer_va;
    uint64_t map_ptr;
    uint64_t slide;
    const sptm_profile *profile;

    uint64_t validate_calls;
    uint64_t invoke_calls;
    uint64_t single_calls;
    uint64_t concurrent_calls;
    uint64_t kread_at_validate;
    uint64_t kread_at_invoke;

    bool lost_update;
    bool suppress_counter_change;
    bool report_no_overlap;
    bool force_single_overlap;
    bool same_cpu_overlap;
    bool fatal_reported;
    bool wrong_lifecycle;
    bool drift_key;
    bool drift_max;
    bool leak_lock;
    bool wrong_gate;
    bool wrong_global_gate;
    bool wrong_completion;
    bool drift_map_ptr;
    bool override_masks;
    uint32_t started_override;
    uint32_t completed_override;

    bool bad_contract;
    bool bad_name;
    bool no_single;
    bool no_pair;
    bool no_distinct;
    bool low_calls;

    sptm_status_t validate_status;
    sptm_status_t invoke_status;
} fake_trigger;

static uint8_t *fake_trigger_state(fake_trigger *t, uint64_t state_va)
{
    if (state_va == t->target_va) {
        return t->target_mem;
    }
    if (state_va == t->peer_va) {
        return t->peer_mem;
    }
    return NULL;
}

static sptm_status_t fake_trigger_validate(
    void *ctx, const sptm_profile *profile,
    const sptm_exploit_snapshot *snapshot, sptm_exploit_trigger_caps *caps)
{
    fake_trigger *t = (fake_trigger *)ctx;

    if (t == NULL || snapshot == NULL || caps == NULL) {
        return SPTM_INVALID;
    }
    ++t->validate_calls;
    t->kread_at_validate = t->fake->kread_calls;
    if (t->validate_status != SPTM_OK) {
        return t->validate_status;
    }
    if (profile != t->profile || snapshot->profile != t->profile ||
        snapshot->target.state_va != t->target_va ||
        snapshot->peer.state_va != t->peer_va ||
        snapshot->entry.entry_va !=
            t->map_ptr +
                (uint64_t)snapshot->target.map_index *
                    profile->entry_stride) {
        return SPTM_INVALID;
    }
    caps->contract_version = SPTM_EXPLOIT_TRIGGER_CONTRACT_VERSION;
    caps->mechanism_name = "fake-validated-trigger";
    caps->supports_single = true;
    caps->supports_concurrent_pair = true;
    caps->supports_distinct_cpus = true;
    caps->max_calls = 2u;
    if (t->bad_contract) {
        caps->contract_version = SPTM_EXPLOIT_TRIGGER_CONTRACT_VERSION + 1u;
    }
    if (t->bad_name) {
        caps->mechanism_name = NULL;
    }
    if (t->no_single) {
        caps->supports_single = false;
    }
    if (t->no_pair) {
        caps->supports_concurrent_pair = false;
    }
    if (t->no_distinct) {
        caps->supports_distinct_cpus = false;
    }
    if (t->low_calls) {
        caps->max_calls = 1u;
    }
    return SPTM_OK;
}

static sptm_status_t fake_trigger_apply_call(
    fake_trigger *t, const sptm_exploit_trigger_call *call,
    bool concurrent, bool second_in_pair)
{
    uint8_t *state_mem;
    uint8_t *other_mem = NULL;
    size_t entry_off;
    uint16_t active;
    uint16_t new_active;
    uint8_t expected_lifecycle;
    uint8_t lifecycle_value;

    state_mem = fake_trigger_state(t, call->state_va);
    if (state_mem == NULL ||
        state_mem[t->profile->state_map_index_offset] !=
            (uint8_t)call->map_index) {
        return SPTM_INVALID;
    }
    entry_off = (size_t)call->map_index *
                (size_t)t->profile->entry_stride;
    if (t->map_ptr + (uint64_t)entry_off != call->expected_entry_va) {
        return SPTM_INVALID;
    }
    if (concurrent) {
        if (!second_in_pair) {
            other_mem = fake_trigger_state(
                t, call->state_va == t->target_va ? t->peer_va
                                                  : t->target_va);
            if (other_mem == NULL) {
                return SPTM_INVALID;
            }
        }
    }

    active = get_u16(t->map_mem + entry_off +
                     t->profile->entry_active_offset);
    expected_lifecycle =
        call->action == SPTM_EXPLOIT_ACTION_ENABLE
            ? SPTM_EXPLOIT_LIFECYCLE_READY
            : SPTM_EXPLOIT_LIFECYCLE_DISABLED;
    lifecycle_value = t->wrong_lifecycle ? UINT8_C(1) : expected_lifecycle;

    if (concurrent) {
        if (!second_in_pair && !t->suppress_counter_change) {
            if (call->action == SPTM_EXPLOIT_ACTION_ENABLE) {
                if (active > UINT16_MAX - 2u) {
                    return SPTM_FAULT;
                }
                new_active = (uint16_t)(active +
                                        (t->lost_update ? 1u : 2u));
            } else {
                if (active < 2u) {
                    return SPTM_FAULT;
                }
                new_active = (uint16_t)(active -
                                        (t->lost_update ? 1u : 2u));
            }
            put_u16(t->map_mem + entry_off +
                        t->profile->entry_active_offset,
                    new_active);
        }
        if (second_in_pair && !t->suppress_counter_change) {
            /* First pair call must have already mutated the shared active
             * count and both lifecycle bytes. */
        }
        state_mem[SPTM_T8110_GAPF_STATE_LIFECYCLE_OFFSET] =
            lifecycle_value;
        if (other_mem != NULL) {
            other_mem[SPTM_T8110_GAPF_STATE_LIFECYCLE_OFFSET] =
                lifecycle_value;
        }
    } else {
        if (!t->suppress_counter_change) {
            if (call->action == SPTM_EXPLOIT_ACTION_ENABLE) {
                if (active >= UINT16_MAX) {
                    return SPTM_FAULT;
                }
                new_active = (uint16_t)(active + 1u);
            } else {
                if (active == 0u) {
                    new_active = UINT16_C(0xffff);
                } else {
                    new_active = (uint16_t)(active - 1u);
                }
            }
            put_u16(t->map_mem + entry_off +
                        t->profile->entry_active_offset,
                    new_active);
        }
        state_mem[SPTM_T8110_GAPF_STATE_LIFECYCLE_OFFSET] =
            lifecycle_value;
    }

    if (t->leak_lock) {
        state_mem[t->profile->state_lock_offset] = UINT8_C(0x77);
        if (other_mem != NULL) {
            other_mem[t->profile->state_lock_offset] = UINT8_C(0x77);
        }
    }
    if (t->wrong_gate && (!concurrent || second_in_pair)) {
        state_mem[SPTM_T8110_GAPF_GATE_OFFSET] ^= UINT8_C(1);
    }
    if (!second_in_pair) {
        if (t->drift_key) {
            uint64_t key = get_u64(t->map_mem + entry_off);
            put_u64(t->map_mem + entry_off, key ^ UINT64_C(1));
        }
        if (t->drift_max) {
            uint16_t max = get_u16(t->map_mem + entry_off +
                                   t->profile->entry_max_offset);
            put_u16(t->map_mem + entry_off +
                        t->profile->entry_max_offset,
                    (uint16_t)(max + 1u));
        }
        if (t->wrong_global_gate) {
            t->global_mem[TEST_GLOBAL_GATE_OFFSET] ^= UINT8_C(1);
        }
        if (t->wrong_completion) {
            t->global_mem[TEST_GLOBAL_COMPLETION_OFFSET] ^= UINT8_C(1);
        }
        if (t->drift_map_ptr) {
            put_u64(t->global_mem + TEST_GLOBAL_MAP_OFFSET,
                    t->map_ptr + UINT64_C(0x100));
        }
    }
    return SPTM_OK;
}

static sptm_status_t fake_trigger_invoke(
    void *ctx, const sptm_exploit_trigger_call *calls, uint32_t call_count,
    bool concurrent, sptm_exploit_trigger_result *result)
{
    fake_trigger *t = (fake_trigger *)ctx;
    uint32_t masks;
    sptm_status_t st;

    if (t == NULL || calls == NULL || result == NULL) {
        return SPTM_INVALID;
    }
    ++t->invoke_calls;
    t->kread_at_invoke = t->fake->kread_calls;
    if (concurrent) {
        ++t->concurrent_calls;
    } else {
        ++t->single_calls;
    }
    if (t->invoke_status != SPTM_OK) {
        return t->invoke_status;
    }
    if ((call_count != 1u && call_count != 2u) ||
        (concurrent && call_count != 2u) ||
        (!concurrent && call_count != 1u)) {
        return SPTM_INVALID;
    }
    if (calls[0].action != SPTM_EXPLOIT_ACTION_ENABLE &&
        calls[0].action != SPTM_EXPLOIT_ACTION_DISABLE) {
        return SPTM_INVALID;
    }
    if (call_count == 2u && calls[1].action != calls[0].action) {
        return SPTM_INVALID;
    }

    memset(result, 0, sizeof(*result));
    masks = (UINT32_C(1) << call_count) - UINT32_C(1);
    result->started_mask = masks;
    result->completed_mask = masks;
    result->cpu_first = 0u;
    result->cpu_second = concurrent ? 1u : 0u;
    result->concurrent_overlap =
        (concurrent && !t->report_no_overlap) ||
        (!concurrent && t->force_single_overlap);
    result->fatal_or_noreturn = t->fatal_reported;
    if (t->same_cpu_overlap) {
        result->cpu_second = result->cpu_first;
    }
    if (t->override_masks) {
        result->started_mask = t->started_override;
        result->completed_mask = t->completed_override;
    }
    if (t->fatal_reported) {
        return SPTM_OK;
    }

    st = fake_trigger_apply_call(t, &calls[0], concurrent, false);
    if (st != SPTM_OK) {
        return st;
    }
    if (call_count == 2u) {
        st = fake_trigger_apply_call(t, &calls[1], concurrent, true);
        if (st != SPTM_OK) {
            return st;
        }
    }
    return SPTM_OK;
}

static void fake_trigger_init(fake_trigger *t, exploit_fixture *f,
                              sptm_exploit_trigger_ops *ops)
{
    memset(t, 0, sizeof(*t));
    t->fake = &f->fake;
    t->target_mem = f->target_mem;
    t->peer_mem = f->peer_mem;
    t->map_mem = f->map_mem;
    t->global_mem = f->global_mem;
    t->target_va = f->target_state_va;
    t->peer_va = f->peer_state_va;
    t->map_ptr = f->map_ptr;
    t->slide = f->slide;
    t->profile = f->profile;
    t->validate_status = SPTM_OK;
    t->invoke_status = SPTM_OK;

    memset(ops, 0, sizeof(*ops));
    ops->ctx = t;
    ops->validate = fake_trigger_validate;
    ops->invoke = fake_trigger_invoke;
}

static void exploit_config_set(sptm_exploit_config *config,
                               sptm_exploit_experiment experiment,
                               sptm_exploit_action action)
{
    config->experiment = experiment;
    config->action = action;
    config->attempts = 1u;
}

static void check_snapshot_matches_fixture(const exploit_fixture *f,
                                           const sptm_exploit_snapshot *snap)
{
    CHECK(snap->profile == f->profile);
    CHECK_U64(snap->sptm_slide, f->slide);
    CHECK_U64(snap->map_global_va, f->map_global_va);
    CHECK_U64(snap->map_ptr, f->map_ptr);
    CHECK_U64(snap->global_gate_va,
              f->global_base_va + TEST_GLOBAL_GATE_OFFSET);
    CHECK_U64(snap->global_completion_va,
              f->global_base_va + TEST_GLOBAL_COMPLETION_OFFSET);
    CHECK_U64(snap->global_gate, TEST_GLOBAL_GATE);
    CHECK_U64(snap->global_completion, TEST_GLOBAL_COMPLETION);
    CHECK_U64(snap->target.state_va, f->target_state_va);
    CHECK_U64(snap->peer.state_va, f->peer_state_va);
    CHECK_U64(snap->target.entry_va, f->entry_va);
    CHECK_U64(snap->peer.entry_va, f->entry_va);
    CHECK_U64(snap->target.map_index, f->target_index);
    CHECK_U64(snap->peer.map_index, f->peer_index);
    CHECK_U64(snap->target.lifecycle, SPTM_EXPLOIT_LIFECYCLE_READY);
    CHECK_U64(snap->peer.lifecycle, SPTM_EXPLOIT_LIFECYCLE_READY);
    CHECK_U64(snap->target.lock, 0u);
    CHECK_U64(snap->peer.lock, 0u);
    CHECK_U64(snap->target.gate, TEST_EXPLOIT_GATE);
    CHECK_U64(snap->peer.gate, TEST_EXPLOIT_GATE);
    CHECK_U64(snap->entry.entry_va, f->entry_va);
    CHECK_U64(snap->entry.key, TEST_ENTRY_KEY);
    CHECK_U64(snap->entry.match, TEST_ENTRY_MATCH);
    CHECK_U64(snap->entry.max, TEST_ENTRY_MAX);
}

static void test_exploit_fill_validation(void)
{
    static const struct {
        sptm_fill_id id;
        const char *derivation_token;
        uint64_t invalid_value;
    } new_fields[] = {
        {SPTM_FILL_PEER_STATE_VA, "0xc16", UINT64_C(0x1000)},
        {SPTM_FILL_PEER_MAP_INDEX, "0x10", 256u},
        {SPTM_FILL_GLOBAL_GATE_BYTE, "0xfffffff027101369", 256u},
        {SPTM_FILL_GLOBAL_COMPLETION_BYTE, "0xfffffff027101379", 256u},
        {SPTM_FILL_TARGET_STATE_GATE, "0xc10", 256u},
        {SPTM_FILL_PEER_STATE_GATE, "peer_state_va + 0xc10", 256u},
    };
    static const sptm_fill_id exploit_fields[] = {
        SPTM_FILL_SPTM_SLIDE,
        SPTM_FILL_STATE_VA,
        SPTM_FILL_MAP_PTR,
        SPTM_FILL_MAP_INDEX,
        SPTM_FILL_PEER_STATE_VA,
        SPTM_FILL_PEER_MAP_INDEX,
        SPTM_FILL_GLOBAL_GATE_BYTE,
        SPTM_FILL_GLOBAL_COMPLETION_BYTE,
        SPTM_FILL_TARGET_STATE_GATE,
        SPTM_FILL_PEER_STATE_GATE,
    };
    sptm_fill_report report;
    exploit_fixture f;
    fake_trigger trigger;
    sptm_exploit_trigger_ops tops;
    sptm_exploit_config config;
    sptm_exploit_snapshot snap;
    sptm_exploit_result result;
    uint32_t expected_mask = 0;
    size_t i;

    for (i = 0; i < sizeof(exploit_fields) / sizeof(exploit_fields[0]); ++i) {
        const sptm_fill_desc *d = sptm_fill_descriptor(exploit_fields[i]);
        expected_mask |= SPTM_FILL_BIT(exploit_fields[i]);
        CHECK(d != NULL);
        if (d != NULL) {
            CHECK(d->required_for_exploit);
        }
    }
    CHECK_U64(expected_mask, SPTM_FILL_MASK_EXPLOIT);
    CHECK_U64(SPTM_FILL_MASK_EXPLOIT,
              SPTM_FILL_MASK_READ |
                  SPTM_FILL_BIT(SPTM_FILL_PEER_STATE_VA) |
                  SPTM_FILL_BIT(SPTM_FILL_PEER_MAP_INDEX) |
                  SPTM_FILL_BIT(SPTM_FILL_GLOBAL_GATE_BYTE) |
                  SPTM_FILL_BIT(SPTM_FILL_GLOBAL_COMPLETION_BYTE) |
                  SPTM_FILL_BIT(SPTM_FILL_TARGET_STATE_GATE) |
                  SPTM_FILL_BIT(SPTM_FILL_PEER_STATE_GATE));

    CHECK(sptm_fill_descriptor(SPTM_FILL_SPTM_SLIDE)->required_for_lock_write);
    CHECK(sptm_fill_descriptor(SPTM_FILL_SPTM_SLIDE)->required_for_read);
    CHECK(!sptm_fill_descriptor(SPTM_FILL_S3_6_C15_C8_0_NONCE)
               ->required_for_exploit);
    CHECK(!sptm_fill_descriptor(SPTM_FILL_S3_6_C15_C11_1_14B8_BYTE)
               ->required_for_exploit);

    for (i = 0; i < sizeof(new_fields) / sizeof(new_fields[0]); ++i) {
        const sptm_fill_desc *d = sptm_fill_descriptor(new_fields[i].id);
        CHECK(d != NULL);
        if (d != NULL) {
            CHECK(d->required_for_exploit);
            CHECK(!d->required_for_read);
            CHECK(!d->required_for_lock_write);
            CHECK(d->name != NULL && d->name[0] != '\0');
            CHECK(d->derivation != NULL &&
                  strstr(d->derivation, new_fields[i].derivation_token) !=
                      NULL);
        }
    }

    exploit_fixture_init(&f, &sptm_profile_ios_27_0_1);
    fake_trigger_init(&trigger, &f, &tops);
    exploit_config_set(&config, SPTM_EXPLOIT_EXPERIMENT_CONCURRENT_RACE,
                       SPTM_EXPLOIT_ACTION_ENABLE);

    /* Each missing exploit field fails before reads or trigger validation. */
    for (i = 0; i < sizeof(exploit_fields) / sizeof(exploit_fields[0]); ++i) {
        exploit_fixture g;
        fake_trigger gt;
        sptm_exploit_trigger_ops gtops;

        exploit_fixture_init(&g, &sptm_profile_ios_27_0_1);
        fake_trigger_init(&gt, &g, &gtops);
        sptm_fill_clear(&g.fill, exploit_fields[i]);
        CHECK_STATUS(sptm_fill_validate(&g.fill, SPTM_FILL_MASK_EXPLOIT,
                                        &report),
                     SPTM_FILL_UNSET);
        CHECK_U64(report.missing_mask, SPTM_FILL_BIT(exploit_fields[i]));
        CHECK_U64(report.first_bad, exploit_fields[i]);
        memset(&snap, 0x55, sizeof(snap));
        CHECK_STATUS(sptm_exploit_snapshot_capture(&g.profile ? &sptm_profile_ios_27_0_1 :
                                                               NULL,
                                                   &g.fill, &g.ops, &snap),
                     SPTM_FILL_UNSET);
        CHECK_U64(g.fake.kread_calls, 0u);
        CHECK_U64(g.fake.kwrite_calls, 0u);
        CHECK(snap.profile == NULL);
        memset(&result, 0x55, sizeof(result));
        CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &g.fill,
                                      &g.ops, &gtops, &config, &result),
                     SPTM_FILL_UNSET);
        CHECK_U64(g.fake.kread_calls, 0u);
        CHECK_U64(gt.validate_calls, 0u);
        CHECK_U64(gt.invoke_calls, 0u);
        CHECK(result.profile == NULL);
    }

    /* Each new field rejects a structurally invalid value. */
    for (i = 0; i < sizeof(new_fields) / sizeof(new_fields[0]); ++i) {
        exploit_fixture g;

        exploit_fixture_init(&g, &sptm_profile_ios_27_0_1);
        CHECK_STATUS(sptm_fill_set_synthetic(&g.fill, new_fields[i].id,
                                             new_fields[i].invalid_value),
                     SPTM_OK);
        CHECK_STATUS(sptm_fill_validate(&g.fill, SPTM_FILL_MASK_EXPLOIT,
                                        &report),
                     SPTM_INVALID);
        CHECK((report.invalid_mask &
               SPTM_FILL_BIT(new_fields[i].id)) != 0u);
        fake_reset_stats(&g.fake);
        CHECK_STATUS(sptm_exploit_snapshot_capture(
                         &sptm_profile_ios_27_0_1, &g.fill, &g.ops, &snap),
                     SPTM_INVALID);
        CHECK_U64(g.fake.kread_calls, 0u);
    }

    /* Additional invalid new-field boundaries. */
    {
        exploit_fixture g;

        exploit_fixture_init(&g, &sptm_profile_ios_27_0_1);
        CHECK_STATUS(sptm_fill_set_synthetic(&g.fill,
                                             SPTM_FILL_PEER_STATE_VA,
                                             UINT64_C(0xfffffff000210004)),
                     SPTM_OK);
        CHECK_STATUS(sptm_fill_validate(&g.fill, SPTM_FILL_MASK_EXPLOIT,
                                        &report),
                     SPTM_INVALID);

        exploit_fixture_init(&g, &sptm_profile_ios_27_0_1);
        CHECK_STATUS(sptm_fill_set_synthetic(&g.fill,
                                             SPTM_FILL_PEER_STATE_VA,
                                             UINT64_C(0x0000100000000000)),
                     SPTM_OK);
        CHECK_STATUS(sptm_fill_validate(&g.fill, SPTM_FILL_MASK_EXPLOIT,
                                        &report),
                     SPTM_INVALID);

        exploit_fixture_init(&g, &sptm_profile_ios_27_0_1);
        CHECK_STATUS(sptm_fill_set_synthetic(&g.fill,
                                             SPTM_FILL_GLOBAL_GATE_BYTE, 0),
                     SPTM_OK);
        CHECK_STATUS(sptm_fill_validate(&g.fill, SPTM_FILL_MASK_EXPLOIT,
                                        &report),
                     SPTM_OK);
        CHECK_STATUS(sptm_fill_set_synthetic(
                         &g.fill, SPTM_FILL_GLOBAL_COMPLETION_BYTE, 1),
                     SPTM_OK);
        CHECK_STATUS(sptm_fill_validate(&g.fill, SPTM_FILL_MASK_EXPLOIT,
                                        &report),
                     SPTM_OK);
    }

    /* Production rejects synthetic exploit fields before any operation. */
    {
        exploit_fixture g;
        fake_trigger gt;
        sptm_exploit_trigger_ops gtops;

        exploit_fixture_init(&g, &sptm_profile_ios_27_0_1);
        fake_trigger_init(&gt, &g, &gtops);
        g.fill.mode = SPTM_MODE_PRODUCTION;
        CHECK_STATUS(sptm_fill_validate(&g.fill, SPTM_FILL_MASK_EXPLOIT,
                                        &report),
                     SPTM_SYNTHETIC_FORBIDDEN);
        CHECK_U64(report.synthetic_mask, SPTM_FILL_MASK_EXPLOIT);
        fake_reset_stats(&g.fake);
        CHECK_STATUS(sptm_exploit_snapshot_capture(
                         &sptm_profile_ios_27_0_1, &g.fill, &g.ops, &snap),
                     SPTM_SYNTHETIC_FORBIDDEN);
        CHECK_U64(g.fake.kread_calls, 0u);
        memset(&result, 0x55, sizeof(result));
        CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &g.fill,
                                      &g.ops, &gtops, &config, &result),
                     SPTM_SYNTHETIC_FORBIDDEN);
        CHECK_U64(gt.validate_calls, 0u);
        CHECK_U64(gt.invoke_calls, 0u);
        CHECK(result.profile == NULL);
    }

    /* Full exploit mask validates with a NULL optional report. */
    CHECK_STATUS(sptm_fill_validate(&f.fill, SPTM_FILL_MASK_EXPLOIT, NULL),
                 SPTM_OK);
}

static void test_exploit_preflight(void)
{
    exploit_fixture f;
    sptm_exploit_snapshot snap;
    sptm_exploit_config config;
    sptm_exploit_result result;
    fake_trigger trigger;
    sptm_exploit_trigger_ops tops;

    exploit_fixture_init(&f, &sptm_profile_ios_27_0_1);
    fake_reset_stats(&f.fake);
    memset(&snap, 0xaa, sizeof(snap));
    CHECK_STATUS(sptm_exploit_snapshot_capture(
                     &sptm_profile_ios_27_0_1, &f.fill, &f.ops, &snap),
                 SPTM_OK);
    check_snapshot_matches_fixture(&f, &snap);
    CHECK_U64(snap.entry.active, TEST_INITIAL_ACTIVE);
    CHECK_U64(f.fake.kread_calls, 15u);
    CHECK_U64(f.fake.kwrite_calls, 0u);
    CHECK_U64(f.fake.kcall_calls, 0u);
    CHECK_U64(f.fake.unaligned_reads, 0u);
    CHECK_U64(f.fake.out_of_range_reads, 0u);
    CHECK_U64(f.fake.bytes_read, 120u);
    CHECK_U64(f.fake.last_read_addr, f.entry_va + 8u);

    exploit_fixture_init(&f, &sptm_profile_ios_27_0_1);
    fake_reset_stats(&f.fake);
    memset(&snap, 0xaa, sizeof(snap));
    CHECK_STATUS(sptm_exploit_preflight(&sptm_profile_ios_27_0_1, &f.fill,
                                        &f.ops, &snap),
                 SPTM_OK);
    check_snapshot_matches_fixture(&f, &snap);
    CHECK_U64(f.fake.kread_calls, 15u);
    CHECK_U64(f.fake.kwrite_calls, 0u);

    /* Wrong profile / copied profile rejected before reads. */
    exploit_fixture_init(&f, &sptm_profile_ios_27_0_1);
    fake_reset_stats(&f.fake);
    CHECK_STATUS(sptm_exploit_snapshot_capture(
                     &sptm_profile_ios_27_2_1, &f.fill, &f.ops, &snap),
                 SPTM_UNSUPPORTED);
    CHECK_U64(f.fake.kread_calls, 0u);
    {
        sptm_profile copy = sptm_profile_ios_27_0_1;
        CHECK_STATUS(sptm_exploit_snapshot_capture(&copy, &f.fill, &f.ops,
                                                   &snap),
                     SPTM_UNSUPPORTED);
        CHECK_U64(f.fake.kread_calls, 0u);
    }
    CHECK_STATUS(sptm_exploit_snapshot_capture(NULL, &f.fill, &f.ops, &snap),
                 SPTM_INVALID);
    CHECK_STATUS(sptm_exploit_snapshot_capture(&sptm_profile_ios_27_0_1,
                                               NULL, &f.ops, &snap),
                 SPTM_INVALID);
    CHECK_STATUS(sptm_exploit_snapshot_capture(&sptm_profile_ios_27_0_1,
                                               &f.fill, NULL, &snap),
                 SPTM_INVALID);
    CHECK_STATUS(sptm_exploit_snapshot_capture(&sptm_profile_ios_27_0_1,
                                               &f.fill, &f.ops, NULL),
                 SPTM_INVALID);

    /* Same-state control rejected before any backend read. */
    exploit_fixture_init(&f, &sptm_profile_ios_27_0_1);
    CHECK_STATUS(sptm_fill_set_synthetic(&f.fill, SPTM_FILL_PEER_STATE_VA,
                                         f.target_state_va),
                 SPTM_OK);
    fake_reset_stats(&f.fake);
    memset(&snap, 0xaa, sizeof(snap));
    CHECK_STATUS(sptm_exploit_snapshot_capture(
                     &sptm_profile_ios_27_0_1, &f.fill, &f.ops, &snap),
                 SPTM_INVALID);
    CHECK_U64(f.fake.kread_calls, 0u);
    CHECK(snap.profile == NULL);
    fake_trigger_init(&trigger, &f, &tops);
    exploit_config_set(&config, SPTM_EXPLOIT_EXPERIMENT_CONCURRENT_RACE,
                       SPTM_EXPLOIT_ACTION_ENABLE);
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill, &f.ops,
                                  &tops, &config, &result),
                 SPTM_INVALID);
    CHECK_U64(f.fake.kread_calls, 0u);
    CHECK_U64(trigger.validate_calls, 0u);
    CHECK_U64(trigger.invoke_calls, 0u);

    /* Disjoint peer index rejected after the index reads, before trigger. */
    exploit_fixture_init(&f, &sptm_profile_ios_27_0_1);
    f.peer_index = 4u;
    CHECK_STATUS(sptm_fill_set_synthetic(&f.fill, SPTM_FILL_PEER_MAP_INDEX,
                                         4u),
                 SPTM_OK);
    f.peer_mem[f.profile->state_map_index_offset] = 4u;
    fake_reset_stats(&f.fake);
    CHECK_STATUS(sptm_exploit_snapshot_capture(
                     &sptm_profile_ios_27_0_1, &f.fill, &f.ops, &snap),
                 SPTM_INVALID);
    CHECK_U64(f.fake.kread_calls, 3u);
    fake_trigger_init(&trigger, &f, &tops);
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill, &f.ops,
                                  &tops, &config, &result),
                 SPTM_INVALID);
    CHECK_U64(trigger.validate_calls, 0u);
    CHECK_U64(trigger.invoke_calls, 0u);

    /* Runtime/FILL cross-check mismatches. */
    {
        enum { MISMATCH_MAP_PTR, MISMATCH_TARGET_INDEX,
               MISMATCH_PEER_INDEX, MISMATCH_TARGET_GATE,
               MISMATCH_PEER_GATE, MISMATCH_GLOBAL_GATE,
               MISMATCH_COMPLETION, MISMATCH_COUNT };
        int kind;

        for (kind = 0; kind < MISMATCH_COUNT; ++kind) {
            exploit_fixture g;

            exploit_fixture_init(&g, &sptm_profile_ios_27_0_1);
            switch (kind) {
            case MISMATCH_MAP_PTR:
                put_u64(g.global_mem + TEST_GLOBAL_MAP_OFFSET,
                        g.map_ptr + UINT64_C(0x80));
                break;
            case MISMATCH_TARGET_INDEX:
                g.target_mem[g.profile->state_map_index_offset] = 4u;
                break;
            case MISMATCH_PEER_INDEX:
                g.peer_mem[g.profile->state_map_index_offset] = 4u;
                break;
            case MISMATCH_TARGET_GATE:
                g.target_mem[SPTM_T8110_GAPF_GATE_OFFSET] = 0u;
                break;
            case MISMATCH_PEER_GATE:
                g.peer_mem[SPTM_T8110_GAPF_GATE_OFFSET] = 0u;
                break;
            case MISMATCH_GLOBAL_GATE:
                g.global_mem[TEST_GLOBAL_GATE_OFFSET] = 0u;
                break;
            case MISMATCH_COMPLETION:
                g.global_mem[TEST_GLOBAL_COMPLETION_OFFSET] = 1u;
                break;
            default:
                break;
            }
            fake_reset_stats(&g.fake);
            memset(&snap, 0xaa, sizeof(snap));
            CHECK_STATUS(sptm_exploit_snapshot_capture(
                             &sptm_profile_ios_27_0_1, &g.fill, &g.ops,
                             &snap),
                         SPTM_INVALID);
            CHECK(snap.profile == NULL);
            CHECK_U64(g.fake.kwrite_calls, 0u);
        }
    }

    /* Global map pointer validation. */
    {
        exploit_fixture g;

        exploit_fixture_init(&g, &sptm_profile_ios_27_0_1);
        put_u64(g.global_mem + TEST_GLOBAL_MAP_OFFSET, 0u);
        fake_reset_stats(&g.fake);
        CHECK_STATUS(sptm_exploit_snapshot_capture(
                         &sptm_profile_ios_27_0_1, &g.fill, &g.ops, &snap),
                     SPTM_INVALID);
        CHECK_U64(g.fake.kread_calls, 1u);

        exploit_fixture_init(&g, &sptm_profile_ios_27_0_1);
        put_u64(g.global_mem + TEST_GLOBAL_MAP_OFFSET,
                UINT64_C(0x0000100000000000));
        fake_reset_stats(&g.fake);
        CHECK_STATUS(sptm_exploit_snapshot_capture(
                         &sptm_profile_ios_27_0_1, &g.fill, &g.ops, &snap),
                     SPTM_INVALID);
        CHECK_U64(g.fake.kread_calls, 1u);

        exploit_fixture_init(&g, &sptm_profile_ios_27_0_1);
        put_u64(g.global_mem + TEST_GLOBAL_MAP_OFFSET,
                TEST_MAP_PTR + UINT64_C(4));
        fake_reset_stats(&g.fake);
        CHECK_STATUS(sptm_exploit_snapshot_capture(
                         &sptm_profile_ios_27_0_1, &g.fill, &g.ops, &snap),
                     SPTM_INVALID);
        CHECK_U64(g.fake.kread_calls, 1u);
    }

    /* Readable but gate/lifecycle/lock configurations are unsupported. */
    {
        struct {
            int kind;
        } cases[] = {
            {0}, {1}, {2}, {3}, {4}, {5}, {6}, {7}, {8},
        };
        size_t c;

        for (c = 0; c < sizeof(cases) / sizeof(cases[0]); ++c) {
            exploit_fixture g;

            exploit_fixture_init(&g, &sptm_profile_ios_27_0_1);
            switch (cases[c].kind) {
            case 0: /* global gate clear, consistent FILL */
                g.fill.fields[SPTM_FILL_GLOBAL_GATE_BYTE].value = 0u;
                g.global_mem[TEST_GLOBAL_GATE_OFFSET] = 0u;
                break;
            case 1: /* completion == 1, consistent FILL */
                g.fill.fields[SPTM_FILL_GLOBAL_COMPLETION_BYTE].value = 1u;
                g.global_mem[TEST_GLOBAL_COMPLETION_OFFSET] = 1u;
                break;
            case 2:
                g.fill.fields[SPTM_FILL_TARGET_STATE_GATE].value = 0u;
                g.target_mem[SPTM_T8110_GAPF_GATE_OFFSET] = 0u;
                break;
            case 3:
                g.fill.fields[SPTM_FILL_PEER_STATE_GATE].value = 0u;
                g.peer_mem[SPTM_T8110_GAPF_GATE_OFFSET] = 0u;
                break;
            case 4:
                g.target_mem[SPTM_T8110_GAPF_STATE_LIFECYCLE_OFFSET] = 2u;
                break;
            case 5:
                g.peer_mem[SPTM_T8110_GAPF_STATE_LIFECYCLE_OFFSET] = 1u;
                break;
            case 6:
                g.target_mem[g.profile->state_lock_offset] = 1u;
                break;
            case 7:
                g.peer_mem[g.profile->state_lock_offset] = UINT8_C(0x80);
                break;
            default:
                g.target_mem[SPTM_T8110_GAPF_STATE_LIFECYCLE_OFFSET] = 0u;
                break;
            }
            fake_reset_stats(&g.fake);
            memset(&snap, 0xaa, sizeof(snap));
            CHECK_STATUS(sptm_exploit_preflight(
                             &sptm_profile_ios_27_0_1, &g.fill, &g.ops,
                             &snap),
                         SPTM_UNSUPPORTED);
            CHECK(snap.profile == NULL);
            CHECK_U64(g.fake.kwrite_calls, 0u);
        }
    }

    /* Entry invariants and bounds. */
    {
        exploit_fixture g;

        exploit_fixture_init(&g, &sptm_profile_ios_27_0_1);
        exploit_set_entry(&g, g.target_index, 0u, 0u);
        fake_reset_stats(&g.fake);
        CHECK_STATUS(sptm_exploit_snapshot_capture(
                         &sptm_profile_ios_27_0_1, &g.fill, &g.ops, &snap),
                     SPTM_RANGE);
        CHECK_U64(g.fake.kread_calls, 14u);

        exploit_fixture_init(&g, &sptm_profile_ios_27_0_1);
        exploit_set_entry(&g, g.target_index, 3u, 2u);
        fake_reset_stats(&g.fake);
        CHECK_STATUS(sptm_exploit_snapshot_capture(
                         &sptm_profile_ios_27_0_1, &g.fill, &g.ops, &snap),
                     SPTM_BAD_INDEX);
        CHECK_U64(g.fake.kread_calls, 14u);

        exploit_fixture_init(&g, &sptm_profile_ios_27_0_1);
        exploit_set_entry(&g, g.target_index, 8u, 9u);
        fake_reset_stats(&g.fake);
        CHECK_STATUS(sptm_exploit_snapshot_capture(
                         &sptm_profile_ios_27_0_1, &g.fill, &g.ops, &snap),
                     SPTM_INVALID);
        CHECK_U64(g.fake.kread_calls, 15u);
    }

    /* Backend faults propagate and outputs zero on failure. */
    {
        exploit_fixture g;

        exploit_fixture_init(&g, &sptm_profile_ios_27_0_1);
        fake_reset_stats(&g.fake);
        g.fake.fail_read_call = 1u;
        memset(&snap, 0xaa, sizeof(snap));
        CHECK_STATUS(sptm_exploit_preflight(
                         &sptm_profile_ios_27_0_1, &g.fill, &g.ops, &snap),
                     SPTM_FAULT);
        CHECK(snap.profile == NULL);
        CHECK(snap.entry.entry_va == 0u);
        CHECK_U64(g.fake.kread_calls, 1u);

        exploit_fixture_init(&g, &sptm_profile_ios_27_0_1);
        fake_reset_stats(&g.fake);
        g.fake.fail_read_call = 12u;
        CHECK_STATUS(sptm_exploit_preflight(
                         &sptm_profile_ios_27_0_1, &g.fill, &g.ops, &snap),
                     SPTM_FAULT);
        CHECK_U64(g.fake.kread_calls, 12u);
        CHECK_U64(g.fake.kwrite_calls, 0u);
    }

    CHECK_STATUS(sptm_exploit_preflight(&sptm_profile_ios_27_0_1, &f.fill,
                                        &f.ops, NULL),
                 SPTM_INVALID);
}

static void test_exploit_trigger_contract(void)
{
    exploit_fixture f;
    fake_trigger trigger;
    sptm_exploit_trigger_ops tops;
    sptm_exploit_trigger_ops bad_ops;
    sptm_exploit_config config;
    sptm_exploit_result result;

    /* Missing arguments and trigger callback table rejected before any
     * backend read. */
    exploit_fixture_init(&f, &sptm_profile_ios_27_0_1);
    fake_trigger_init(&trigger, &f, &tops);
    fake_reset_stats(&f.fake);
    exploit_config_set(&config, SPTM_EXPLOIT_EXPERIMENT_CONCURRENT_RACE,
                       SPTM_EXPLOIT_ACTION_ENABLE);
    CHECK_STATUS(sptm_exploit_run(NULL, &f.fill, &f.ops, &tops, &config,
                                  &result),
                 SPTM_INVALID);
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, NULL, &f.ops,
                                  &tops, &config, &result),
                 SPTM_INVALID);
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill, NULL,
                                  &tops, &config, &result),
                 SPTM_INVALID);
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill, &f.ops,
                                  &tops, NULL, &result),
                 SPTM_INVALID);
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill, &f.ops,
                                  &tops, &config, NULL),
                 SPTM_INVALID);
    CHECK(result.profile == NULL);
    CHECK_U64(f.fake.kread_calls, 0u);
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill, &f.ops,
                                  NULL, &config, &result),
                 SPTM_INVALID);
    CHECK_U64(f.fake.kread_calls, 0u);
    memset(&bad_ops, 0, sizeof(bad_ops));
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill, &f.ops,
                                  &bad_ops, &config, &result),
                 SPTM_INVALID);
    CHECK_U64(f.fake.kread_calls, 0u);
    bad_ops.invoke = fake_trigger_invoke;
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill, &f.ops,
                                  &bad_ops, &config, &result),
                 SPTM_INVALID);
    bad_ops.validate = fake_trigger_validate;
    bad_ops.ctx = NULL;
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill, &f.ops,
                                  &bad_ops, &config, &result),
                 SPTM_INVALID);
    CHECK_U64(f.fake.kread_calls, 15u);

    /* Incomplete KRW callback table rejected before trigger or reads. */
    exploit_fixture_init(&f, &sptm_profile_ios_27_0_1);
    fake_trigger_init(&trigger, &f, &tops);
    {
        sptm_krw_ops incomplete = f.ops;
        incomplete.kread64 = NULL;
        CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill,
                                      &incomplete, &tops, &config, &result),
                     SPTM_INVALID);
    }
    CHECK_U64(f.fake.kread_calls, 0u);
    CHECK_U64(trigger.validate_calls, 0u);

    /* Invalid config rejected before trigger or reads. */
    exploit_fixture_init(&f, &sptm_profile_ios_27_0_1);
    fake_trigger_init(&trigger, &f, &tops);
    config.experiment = (sptm_exploit_experiment)99;
    config.action = SPTM_EXPLOIT_ACTION_ENABLE;
    config.attempts = 1u;
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill, &f.ops,
                                  &tops, &config, &result),
                 SPTM_INVALID);
    config.experiment = SPTM_EXPLOIT_EXPERIMENT_CONCURRENT_RACE;
    config.action = (sptm_exploit_action)99;
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill, &f.ops,
                                  &tops, &config, &result),
                 SPTM_INVALID);
    config.action = SPTM_EXPLOIT_ACTION_ENABLE;
    config.attempts = 0u;
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill, &f.ops,
                                  &tops, &config, &result),
                 SPTM_INVALID);
    config.attempts = SPTM_EXPLOIT_MAX_ATTEMPTS + 1u;
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill, &f.ops,
                                  &tops, &config, &result),
                 SPTM_INVALID);
    CHECK_U64(f.fake.kread_calls, 0u);
    CHECK_U64(trigger.validate_calls, 0u);

    /* 27.2.1 target rejected before any read or trigger call. */
    exploit_fixture_init(&f, &sptm_profile_ios_27_2_1);
    fake_trigger_init(&trigger, &f, &tops);
    exploit_config_set(&config, SPTM_EXPLOIT_EXPERIMENT_CONCURRENT_RACE,
                       SPTM_EXPLOIT_ACTION_ENABLE);
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_2_1, &f.fill, &f.ops,
                                  &tops, &config, &result),
                 SPTM_UNSUPPORTED);
    CHECK_U64(f.fake.kread_calls, 0u);
    CHECK_U64(trigger.validate_calls, 0u);
    CHECK_U64(trigger.invoke_calls, 0u);

    /* Trigger validate failure propagates and result remains zeroed. */
    exploit_fixture_init(&f, &sptm_profile_ios_27_0_1);
    fake_trigger_init(&trigger, &f, &tops);
    exploit_config_set(&config, SPTM_EXPLOIT_EXPERIMENT_CONCURRENT_RACE,
                       SPTM_EXPLOIT_ACTION_ENABLE);
    trigger.validate_status = SPTM_FAULT;
    memset(&result, 0xaa, sizeof(result));
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill, &f.ops,
                                  &tops, &config, &result),
                 SPTM_FAULT);
    CHECK_U64(trigger.validate_calls, 1u);
    CHECK_U64(trigger.invoke_calls, 0u);
    CHECK(result.profile == NULL);
    CHECK(result.outcome == SPTM_EXPLOIT_OUTCOME_NONE);

    /* Capability contract failures reject before invocation. */
    {
        exploit_fixture g;
        fake_trigger t;
        sptm_exploit_trigger_ops o;
        sptm_exploit_config c;

        exploit_fixture_init(&g, &sptm_profile_ios_27_0_1);
        fake_trigger_init(&t, &g, &o);
        exploit_config_set(&c, SPTM_EXPLOIT_EXPERIMENT_CONCURRENT_RACE,
                           SPTM_EXPLOIT_ACTION_ENABLE);
        t.bad_contract = true;
        fake_reset_stats(&g.fake);
        CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &g.fill,
                                      &g.ops, &o, &c, &result),
                     SPTM_UNSUPPORTED);
        CHECK_U64(t.validate_calls, 1u);
        CHECK_U64(t.invoke_calls, 0u);
        CHECK_U64(g.fake.kread_calls, 15u);

        exploit_fixture_init(&g, &sptm_profile_ios_27_0_1);
        fake_trigger_init(&t, &g, &o);
        t.bad_name = true;
        fake_reset_stats(&g.fake);
        CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &g.fill,
                                      &g.ops, &o, &c, &result),
                     SPTM_UNSUPPORTED);
        CHECK_U64(t.invoke_calls, 0u);

        exploit_fixture_init(&g, &sptm_profile_ios_27_0_1);
        fake_trigger_init(&t, &g, &o);
        t.no_single = true;
        fake_reset_stats(&g.fake);
        CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &g.fill,
                                      &g.ops, &o, &c, &result),
                     SPTM_UNSUPPORTED);
        CHECK_U64(t.invoke_calls, 0u);

        exploit_fixture_init(&g, &sptm_profile_ios_27_0_1);
        fake_trigger_init(&t, &g, &o);
        t.no_pair = true;
        fake_reset_stats(&g.fake);
        CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &g.fill,
                                      &g.ops, &o, &c, &result),
                     SPTM_UNSUPPORTED);
        CHECK_U64(t.invoke_calls, 0u);

        exploit_fixture_init(&g, &sptm_profile_ios_27_0_1);
        fake_trigger_init(&t, &g, &o);
        t.no_distinct = true;
        fake_reset_stats(&g.fake);
        CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &g.fill,
                                      &g.ops, &o, &c, &result),
                     SPTM_UNSUPPORTED);
        CHECK_U64(t.invoke_calls, 0u);

        exploit_fixture_init(&g, &sptm_profile_ios_27_0_1);
        fake_trigger_init(&t, &g, &o);
        t.low_calls = true;
        fake_reset_stats(&g.fake);
        CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &g.fill,
                                      &g.ops, &o, &c, &result),
                     SPTM_UNSUPPORTED);
        CHECK_U64(t.invoke_calls, 0u);
    }

    /* Validation happens after preflight and before the first invocation;
     * no backend writes or kcall occur. */
    exploit_fixture_init(&f, &sptm_profile_ios_27_0_1);
    fake_trigger_init(&trigger, &f, &tops);
    exploit_config_set(&config, SPTM_EXPLOIT_EXPERIMENT_CONCURRENT_RACE,
                       SPTM_EXPLOIT_ACTION_ENABLE);
    fake_reset_stats(&f.fake);
    trigger.lost_update = true;
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill, &f.ops,
                                  &tops, &config, &result),
                 SPTM_OK);
    CHECK(result.trigger_validated);
    CHECK(trigger.validate_calls == 1u);
    CHECK(trigger.invoke_calls == 1u);
    CHECK(trigger.concurrent_calls == 1u);
    CHECK(trigger.single_calls == 0u);
    CHECK_U64(trigger.kread_at_validate, 15u);
    CHECK_U64(trigger.kread_at_invoke, 15u);
    CHECK_U64(f.fake.kread_calls, 30u);
    CHECK_U64(f.fake.kwrite_calls, 0u);
    CHECK_U64(f.fake.kcall_calls, 0u);
    CHECK(result.outcome == SPTM_EXPLOIT_RACE_ANOMALY);

    /* Precondition failure happens before trigger validation. */
    exploit_fixture_init(&f, &sptm_profile_ios_27_0_1);
    fake_trigger_init(&trigger, &f, &tops);
    exploit_config_set(&config, SPTM_EXPLOIT_EXPERIMENT_CONCURRENT_RACE,
                       SPTM_EXPLOIT_ACTION_ENABLE);
    exploit_set_entry(&f, f.target_index, 4u, 3u);
    fake_reset_stats(&f.fake);
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill, &f.ops,
                                  &tops, &config, &result),
                 SPTM_RANGE);
    CHECK_U64(f.fake.kread_calls, 15u);
    CHECK_U64(trigger.validate_calls, 0u);
    CHECK_U64(trigger.invoke_calls, 0u);
    CHECK(result.profile == NULL);
}

static void test_exploit_baseline_and_race(void)
{
    exploit_fixture f;
    fake_trigger trigger;
    sptm_exploit_trigger_ops tops;
    sptm_exploit_config config;
    sptm_exploit_result result;

    /* Sequential baseline enable: 2 -> 4, +2 expected. */
    exploit_fixture_init(&f, &sptm_profile_ios_27_0_1);
    fake_trigger_init(&trigger, &f, &tops);
    exploit_config_set(&config, SPTM_EXPLOIT_EXPERIMENT_BASELINE,
                       SPTM_EXPLOIT_ACTION_ENABLE);
    fake_reset_stats(&f.fake);
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill, &f.ops,
                                  &tops, &config, &result),
                 SPTM_OK);
    CHECK(result.outcome == SPTM_EXPLOIT_BASELINE_MATCHED);
    CHECK_U64(result.attempts_completed, 1u);
    CHECK_U64(result.baseline_match_count, 1u);
    CHECK_U64(result.baseline_mismatch_count, 0u);
    CHECK_U64(result.anomaly_count, 0u);
    CHECK_U64(result.expected_active, 4u);
    CHECK_U64(result.observed_active, 4u);
    CHECK(result.expected_delta == 2);
    CHECK(result.observed_delta == 2);
    CHECK_U64(result.before.entry.active, 2u);
    CHECK_U64(result.after.entry.active, 4u);
    CHECK_U64(result.after.target.lifecycle, SPTM_EXPLOIT_LIFECYCLE_READY);
    CHECK_U64(trigger.validate_calls, 1u);
    CHECK_U64(trigger.invoke_calls, 2u);
    CHECK_U64(trigger.single_calls, 2u);
    CHECK_U64(trigger.concurrent_calls, 0u);
    CHECK(result.last_trigger.started_mask == 1u);
    CHECK(result.last_trigger.completed_mask == 1u);
    CHECK_U64(f.fake.kread_calls, 30u);
    CHECK_U64(f.fake.kwrite_calls, 0u);
    CHECK_U64(f.fake.kcall_calls, 0u);

    /* Two baseline attempts advance 2 -> 4 -> 6. */
    exploit_fixture_init(&f, &sptm_profile_ios_27_0_1);
    fake_trigger_init(&trigger, &f, &tops);
    exploit_config_set(&config, SPTM_EXPLOIT_EXPERIMENT_BASELINE,
                       SPTM_EXPLOIT_ACTION_ENABLE);
    config.attempts = 2u;
    fake_reset_stats(&f.fake);
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill, &f.ops,
                                  &tops, &config, &result),
                 SPTM_OK);
    CHECK(result.outcome == SPTM_EXPLOIT_BASELINE_MATCHED);
    CHECK_U64(result.attempts_completed, 2u);
    CHECK_U64(result.baseline_match_count, 2u);
    CHECK_U64(result.expected_active, 6u);
    CHECK_U64(result.observed_active, 6u);
    CHECK_U64(result.after.entry.active, 6u);
    CHECK_U64(trigger.invoke_calls, 4u);
    CHECK_U64(f.fake.kread_calls, 45u);
    CHECK_U64(f.fake.kwrite_calls, 0u);

    /* Baseline mismatch is reported without being mislabeled as race. */
    exploit_fixture_init(&f, &sptm_profile_ios_27_0_1);
    fake_trigger_init(&trigger, &f, &tops);
    exploit_config_set(&config, SPTM_EXPLOIT_EXPERIMENT_BASELINE,
                       SPTM_EXPLOIT_ACTION_ENABLE);
    trigger.suppress_counter_change = true;
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill, &f.ops,
                                  &tops, &config, &result),
                 SPTM_OK);
    CHECK(result.outcome == SPTM_EXPLOIT_BASELINE_MISMATCH);
    CHECK_U64(result.baseline_mismatch_count, 1u);
    CHECK_U64(result.baseline_match_count, 0u);
    CHECK_U64(result.anomaly_count, 0u);
    CHECK_U64(result.observed_active, 2u);
    CHECK(result.observed_delta == 0);

    /* Sequential baseline disable: 4 -> 2, -2 expected. */
    exploit_fixture_init(&f, &sptm_profile_ios_27_0_1);
    exploit_set_entry(&f, f.target_index, 8u, 4u);
    fake_trigger_init(&trigger, &f, &tops);
    exploit_config_set(&config, SPTM_EXPLOIT_EXPERIMENT_BASELINE,
                       SPTM_EXPLOIT_ACTION_DISABLE);
    fake_reset_stats(&f.fake);
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill, &f.ops,
                                  &tops, &config, &result),
                 SPTM_OK);
    CHECK(result.outcome == SPTM_EXPLOIT_BASELINE_MATCHED);
    CHECK_U64(result.expected_active, 2u);
    CHECK_U64(result.observed_active, 2u);
    CHECK(result.expected_delta == -2);
    CHECK(result.observed_delta == -2);
    CHECK_U64(result.after.target.lifecycle,
              SPTM_EXPLOIT_LIFECYCLE_DISABLED);
    CHECK_U64(result.after.peer.lifecycle,
              SPTM_EXPLOIT_LIFECYCLE_DISABLED);
    CHECK_U64(f.fake.kwrite_calls, 0u);

    /* Concurrent enable with lost update: expected 4, observed 3. */
    exploit_fixture_init(&f, &sptm_profile_ios_27_0_1);
    fake_trigger_init(&trigger, &f, &tops);
    exploit_config_set(&config, SPTM_EXPLOIT_EXPERIMENT_CONCURRENT_RACE,
                       SPTM_EXPLOIT_ACTION_ENABLE);
    trigger.lost_update = true;
    fake_reset_stats(&f.fake);
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill, &f.ops,
                                  &tops, &config, &result),
                 SPTM_OK);
    CHECK(result.outcome == SPTM_EXPLOIT_RACE_ANOMALY);
    CHECK_U64(result.anomaly_count, 1u);
    CHECK_U64(result.no_overlap_count, 0u);
    CHECK_U64(result.expected_active, 4u);
    CHECK_U64(result.observed_active, 3u);
    CHECK(result.expected_delta == 2);
    CHECK(result.observed_delta == 1);
    CHECK(result.last_trigger.concurrent_overlap);
    CHECK(result.last_trigger.started_mask == 3u);
    CHECK(result.last_trigger.completed_mask == 3u);
    CHECK(result.last_trigger.cpu_first != result.last_trigger.cpu_second);
    CHECK_U64(trigger.concurrent_calls, 1u);
    CHECK_U64(trigger.invoke_calls, 1u);
    CHECK_U64(f.fake.kread_calls, 30u);
    CHECK_U64(f.fake.kwrite_calls, 0u);

    /* Concurrent enable without lost update is a no-anomaly result. */
    exploit_fixture_init(&f, &sptm_profile_ios_27_0_1);
    fake_trigger_init(&trigger, &f, &tops);
    exploit_config_set(&config, SPTM_EXPLOIT_EXPERIMENT_CONCURRENT_RACE,
                       SPTM_EXPLOIT_ACTION_ENABLE);
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill, &f.ops,
                                  &tops, &config, &result),
                 SPTM_OK);
    CHECK(result.outcome == SPTM_EXPLOIT_RACE_NO_ANOMALY);
    CHECK_U64(result.anomaly_count, 0u);
    CHECK_U64(result.observed_active, 4u);
    CHECK(result.observed_delta == 2);

    /* No observed overlap is never promoted to an anomaly. */
    exploit_fixture_init(&f, &sptm_profile_ios_27_0_1);
    fake_trigger_init(&trigger, &f, &tops);
    exploit_config_set(&config, SPTM_EXPLOIT_EXPERIMENT_CONCURRENT_RACE,
                       SPTM_EXPLOIT_ACTION_ENABLE);
    trigger.lost_update = true;
    trigger.report_no_overlap = true;
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill, &f.ops,
                                  &tops, &config, &result),
                 SPTM_OK);
    CHECK(result.outcome == SPTM_EXPLOIT_RACE_NO_OVERLAP);
    CHECK_U64(result.anomaly_count, 0u);
    CHECK_U64(result.no_overlap_count, 1u);
    CHECK_U64(result.observed_active, 3u);
    CHECK(!result.last_trigger.concurrent_overlap);

    /* Concurrent disable race: expected 2, observed 3. */
    exploit_fixture_init(&f, &sptm_profile_ios_27_0_1);
    exploit_set_entry(&f, f.target_index, 8u, 4u);
    fake_trigger_init(&trigger, &f, &tops);
    exploit_config_set(&config, SPTM_EXPLOIT_EXPERIMENT_CONCURRENT_RACE,
                       SPTM_EXPLOIT_ACTION_DISABLE);
    trigger.lost_update = true;
    fake_reset_stats(&f.fake);
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill, &f.ops,
                                  &tops, &config, &result),
                 SPTM_OK);
    CHECK(result.outcome == SPTM_EXPLOIT_RACE_ANOMALY);
    CHECK_U64(result.anomaly_count, 1u);
    CHECK_U64(result.expected_active, 2u);
    CHECK_U64(result.observed_active, 3u);
    CHECK(result.expected_delta == -2);
    CHECK(result.observed_delta == -1);
    CHECK_U64(result.after.entry.active, 3u);
    CHECK_U64(result.after.target.lifecycle,
              SPTM_EXPLOIT_LIFECYCLE_DISABLED);
    CHECK_U64(f.fake.kwrite_calls, 0u);

    /* Concurrent disable without lost update: expected 2, observed 2. */
    exploit_fixture_init(&f, &sptm_profile_ios_27_0_1);
    exploit_set_entry(&f, f.target_index, 8u, 4u);
    fake_trigger_init(&trigger, &f, &tops);
    exploit_config_set(&config, SPTM_EXPLOIT_EXPERIMENT_CONCURRENT_RACE,
                       SPTM_EXPLOIT_ACTION_DISABLE);
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill, &f.ops,
                                  &tops, &config, &result),
                 SPTM_OK);
    CHECK(result.outcome == SPTM_EXPLOIT_RACE_NO_ANOMALY);
    CHECK_U64(result.observed_active, 2u);
    CHECK_U64(result.anomaly_count, 0u);

    /* Two concurrent attempts: 2 -> 4 -> 6 with no anomaly. */
    exploit_fixture_init(&f, &sptm_profile_ios_27_0_1);
    fake_trigger_init(&trigger, &f, &tops);
    exploit_config_set(&config, SPTM_EXPLOIT_EXPERIMENT_CONCURRENT_RACE,
                       SPTM_EXPLOIT_ACTION_ENABLE);
    config.attempts = 2u;
    fake_reset_stats(&f.fake);
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill, &f.ops,
                                  &tops, &config, &result),
                 SPTM_OK);
    CHECK(result.outcome == SPTM_EXPLOIT_RACE_NO_ANOMALY);
    CHECK_U64(result.attempts_completed, 2u);
    CHECK_U64(result.anomaly_count, 0u);
    CHECK_U64(result.expected_active, 6u);
    CHECK_U64(result.observed_active, 6u);
    CHECK_U64(trigger.invoke_calls, 2u);
    CHECK_U64(trigger.concurrent_calls, 2u);
    CHECK_U64(f.fake.kread_calls, 45u);

    /* Disable underflow/headroom preconditions reject before trigger. */
    exploit_fixture_init(&f, &sptm_profile_ios_27_0_1);
    exploit_set_entry(&f, f.target_index, 8u, 1u);
    fake_trigger_init(&trigger, &f, &tops);
    exploit_config_set(&config, SPTM_EXPLOIT_EXPERIMENT_CONCURRENT_RACE,
                       SPTM_EXPLOIT_ACTION_DISABLE);
    fake_reset_stats(&f.fake);
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill, &f.ops,
                                  &tops, &config, &result),
                 SPTM_RANGE);
    CHECK_U64(trigger.validate_calls, 0u);
    CHECK_U64(trigger.invoke_calls, 0u);
    CHECK_U64(f.fake.kread_calls, 15u);

    /* Max-headroom rejection including near-u16 overflow. */
    exploit_fixture_init(&f, &sptm_profile_ios_27_0_1);
    exploit_set_entry(&f, f.target_index, 8u, 7u);
    fake_trigger_init(&trigger, &f, &tops);
    exploit_config_set(&config, SPTM_EXPLOIT_EXPERIMENT_BASELINE,
                       SPTM_EXPLOIT_ACTION_ENABLE);
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill, &f.ops,
                                  &tops, &config, &result),
                 SPTM_RANGE);
    CHECK_U64(trigger.validate_calls, 0u);

    exploit_fixture_init(&f, &sptm_profile_ios_27_0_1);
    exploit_set_entry(&f, f.target_index, UINT16_MAX, UINT16_C(0xfffe));
    fake_trigger_init(&trigger, &f, &tops);
    exploit_config_set(&config, SPTM_EXPLOIT_EXPERIMENT_CONCURRENT_RACE,
                       SPTM_EXPLOIT_ACTION_ENABLE);
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill, &f.ops,
                                  &tops, &config, &result),
                 SPTM_RANGE);
    CHECK(result.attempts_completed == 0u);
    CHECK(result.expected_active == 0u);

    /* A second disable attempt is refused because lifecycle is no longer 3;
     * no second trigger invocation occurs. */
    exploit_fixture_init(&f, &sptm_profile_ios_27_0_1);
    exploit_set_entry(&f, f.target_index, 8u, 4u);
    fake_trigger_init(&trigger, &f, &tops);
    exploit_config_set(&config, SPTM_EXPLOIT_EXPERIMENT_CONCURRENT_RACE,
                       SPTM_EXPLOIT_ACTION_DISABLE);
    config.attempts = 2u;
    fake_reset_stats(&f.fake);
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill, &f.ops,
                                  &tops, &config, &result),
                 SPTM_UNSUPPORTED);
    CHECK(result.outcome == SPTM_EXPLOIT_ABORTED);
    CHECK_U64(result.attempts_completed, 1u);
    CHECK_U64(trigger.invoke_calls, 1u);
    CHECK_U64(f.fake.kread_calls, 30u);
    CHECK_U64(f.fake.kwrite_calls, 0u);

    /* Fatal trigger report returns SPTM_FAULT with no post-trigger read. */
    exploit_fixture_init(&f, &sptm_profile_ios_27_0_1);
    fake_trigger_init(&trigger, &f, &tops);
    exploit_config_set(&config, SPTM_EXPLOIT_EXPERIMENT_CONCURRENT_RACE,
                       SPTM_EXPLOIT_ACTION_ENABLE);
    trigger.fatal_reported = true;
    fake_reset_stats(&f.fake);
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill, &f.ops,
                                  &tops, &config, &result),
                 SPTM_FAULT);
    CHECK(result.outcome == SPTM_EXPLOIT_FATAL_OBSERVED);
    CHECK(result.fatal_observed);
    CHECK(result.last_trigger.fatal_or_noreturn);
    CHECK_U64(result.attempts_completed, 0u);
    CHECK_U64(f.fake.kread_calls, 15u);
    CHECK_U64(f.fake.kwrite_calls, 0u);

    /* Baseline fatal report is also fail-closed. */
    exploit_fixture_init(&f, &sptm_profile_ios_27_0_1);
    fake_trigger_init(&trigger, &f, &tops);
    exploit_config_set(&config, SPTM_EXPLOIT_EXPERIMENT_BASELINE,
                       SPTM_EXPLOIT_ACTION_ENABLE);
    trigger.fatal_reported = true;
    fake_reset_stats(&f.fake);
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill, &f.ops,
                                  &tops, &config, &result),
                 SPTM_FAULT);
    CHECK(result.outcome == SPTM_EXPLOIT_FATAL_OBSERVED);
    CHECK(result.fatal_observed);
    CHECK_U64(f.fake.kread_calls, 15u);
}

static void test_exploit_trigger_errors_and_drift(void)
{
    exploit_fixture f;
    fake_trigger trigger;
    sptm_exploit_trigger_ops tops;
    sptm_exploit_config config;
    sptm_exploit_result result;

    /* Trigger invoke error propagates without post-snapshot. */
    exploit_fixture_init(&f, &sptm_profile_ios_27_0_1);
    fake_trigger_init(&trigger, &f, &tops);
    exploit_config_set(&config, SPTM_EXPLOIT_EXPERIMENT_CONCURRENT_RACE,
                       SPTM_EXPLOIT_ACTION_ENABLE);
    trigger.invoke_status = SPTM_FAULT;
    fake_reset_stats(&f.fake);
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill, &f.ops,
                                  &tops, &config, &result),
                 SPTM_FAULT);
    CHECK(result.outcome == SPTM_EXPLOIT_ABORTED);
    CHECK(!result.fatal_observed);
    CHECK_U64(trigger.validate_calls, 1u);
    CHECK_U64(trigger.invoke_calls, 1u);
    CHECK_U64(f.fake.kread_calls, 15u);
    CHECK_U64(f.fake.kwrite_calls, 0u);

    /* Incomplete trigger masks report TRIGGER_INCOMPLETE; out-of-range mask
     * bits and single-call overlap claims are contract failures. */
    exploit_fixture_init(&f, &sptm_profile_ios_27_0_1);
    fake_trigger_init(&trigger, &f, &tops);
    exploit_config_set(&config, SPTM_EXPLOIT_EXPERIMENT_CONCURRENT_RACE,
                       SPTM_EXPLOIT_ACTION_ENABLE);
    trigger.override_masks = true;
    trigger.started_override = 1u;
    trigger.completed_override = 1u;
    fake_reset_stats(&f.fake);
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill, &f.ops,
                                  &tops, &config, &result),
                 SPTM_FAULT);
    CHECK(result.outcome == SPTM_EXPLOIT_TRIGGER_INCOMPLETE);
    CHECK(result.last_trigger.started_mask == 1u);
    CHECK(!result.fatal_observed);
    CHECK_U64(f.fake.kread_calls, 15u);

    exploit_fixture_init(&f, &sptm_profile_ios_27_0_1);
    fake_trigger_init(&trigger, &f, &tops);
    trigger.override_masks = true;
    trigger.started_override = 0x8u;
    trigger.completed_override = 0x8u;
    fake_reset_stats(&f.fake);
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill, &f.ops,
                                  &tops, &config, &result),
                 SPTM_FAULT);
    CHECK(result.outcome == SPTM_EXPLOIT_ABORTED);
    CHECK_U64(f.fake.kread_calls, 15u);

    exploit_fixture_init(&f, &sptm_profile_ios_27_0_1);
    fake_trigger_init(&trigger, &f, &tops);
    trigger.override_masks = true;
    trigger.started_override = 0u;
    trigger.completed_override = 0u;
    exploit_config_set(&config, SPTM_EXPLOIT_EXPERIMENT_BASELINE,
                       SPTM_EXPLOIT_ACTION_ENABLE);
    fake_reset_stats(&f.fake);
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill, &f.ops,
                                  &tops, &config, &result),
                 SPTM_FAULT);
    CHECK(result.outcome == SPTM_EXPLOIT_TRIGGER_INCOMPLETE);
    CHECK_U64(result.last_trigger.started_mask, 0u);
    CHECK_U64(f.fake.kread_calls, 15u);

    exploit_fixture_init(&f, &sptm_profile_ios_27_0_1);
    fake_trigger_init(&trigger, &f, &tops);
    trigger.force_single_overlap = true;
    exploit_config_set(&config, SPTM_EXPLOIT_EXPERIMENT_BASELINE,
                       SPTM_EXPLOIT_ACTION_ENABLE);
    fake_reset_stats(&f.fake);
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill, &f.ops,
                                  &tops, &config, &result),
                 SPTM_FAULT);
    CHECK(result.outcome == SPTM_EXPLOIT_ABORTED);
    CHECK_U64(f.fake.kread_calls, 15u);

    /* Overlap claimed on one CPU is a contract error. */
    exploit_fixture_init(&f, &sptm_profile_ios_27_0_1);
    fake_trigger_init(&trigger, &f, &tops);
    exploit_config_set(&config, SPTM_EXPLOIT_EXPERIMENT_CONCURRENT_RACE,
                       SPTM_EXPLOIT_ACTION_ENABLE);
    trigger.same_cpu_overlap = true;
    fake_reset_stats(&f.fake);
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill, &f.ops,
                                  &tops, &config, &result),
                 SPTM_FAULT);
    CHECK(result.outcome == SPTM_EXPLOIT_ABORTED);
    CHECK_U64(f.fake.kread_calls, 15u);

    /* Post-trigger snapshot drift and invariant failures. */
    {
        enum { DRIFT_KEY, DRIFT_MAX, LEAK_LOCK, WRONG_LIFECYCLE,
               WRONG_GATE, WRONG_GLOBAL_GATE, WRONG_COMPLETION,
               DRIFT_MAP_PTR, DRIFT_COUNT };
        int kind;

        for (kind = 0; kind < DRIFT_COUNT; ++kind) {
            exploit_fixture g;
            fake_trigger t;
            sptm_exploit_trigger_ops o;
            sptm_exploit_config c;
            sptm_exploit_result r;

            exploit_fixture_init(&g, &sptm_profile_ios_27_0_1);
            fake_trigger_init(&t, &g, &o);
            exploit_config_set(&c, SPTM_EXPLOIT_EXPERIMENT_CONCURRENT_RACE,
                               SPTM_EXPLOIT_ACTION_ENABLE);
            switch (kind) {
            case DRIFT_KEY:
                t.drift_key = true;
                break;
            case DRIFT_MAX:
                t.drift_max = true;
                break;
            case LEAK_LOCK:
                t.leak_lock = true;
                break;
            case WRONG_LIFECYCLE:
                t.wrong_lifecycle = true;
                break;
            case WRONG_GATE:
                t.wrong_gate = true;
                break;
            case WRONG_GLOBAL_GATE:
                t.wrong_global_gate = true;
                break;
            case WRONG_COMPLETION:
                t.wrong_completion = true;
                break;
            default:
                t.drift_map_ptr = true;
                break;
            }
            fake_reset_stats(&g.fake);
            CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &g.fill,
                                          &g.ops, &o, &c, &r),
                         SPTM_INVALID);
            CHECK(r.outcome == SPTM_EXPLOIT_ABORTED);
            CHECK_U64(r.attempts_completed, 0u);
            CHECK_U64(g.fake.kwrite_calls, 0u);
            if (kind == DRIFT_MAP_PTR) {
                CHECK_U64(g.fake.kread_calls, 16u);
            } else if (kind == WRONG_GATE) {
                CHECK_U64(g.fake.kread_calls, 24u);
            } else if (kind == WRONG_GLOBAL_GATE ||
                       kind == WRONG_COMPLETION) {
                CHECK_U64(g.fake.kread_calls, 26u);
            } else {
                CHECK_U64(g.fake.kread_calls, 30u);
            }
        }
    }

    /* Names remain safe for unknown enum values. */
    CHECK(strcmp(sptm_exploit_outcome_name(SPTM_EXPLOIT_RACE_ANOMALY),
                 "RACE_ANOMALY") == 0);
    CHECK(strcmp(sptm_exploit_outcome_name(
                     SPTM_EXPLOIT_TRIGGER_INCOMPLETE),
                 "TRIGGER_INCOMPLETE") == 0);
    CHECK(strcmp(sptm_exploit_outcome_name(
                     (sptm_exploit_outcome)9999),
                 "UNKNOWN") == 0);
    CHECK(strcmp(sptm_exploit_action_name(SPTM_EXPLOIT_ACTION_DISABLE),
                 "DISABLE") == 0);
    CHECK(strcmp(sptm_exploit_action_name((sptm_exploit_action)9999),
                 "UNKNOWN") == 0);
    CHECK(strcmp(sptm_exploit_experiment_name(
                     SPTM_EXPLOIT_EXPERIMENT_CONCURRENT_RACE),
                 "CONCURRENT_RACE") == 0);
    CHECK(strcmp(sptm_exploit_experiment_name(
                     (sptm_exploit_experiment)9999),
                 "UNKNOWN") == 0);

    /* Wrong-gate negative control never invokes the trigger. */
    exploit_fixture_init(&f, &sptm_profile_ios_27_0_1);
    fake_trigger_init(&trigger, &f, &tops);
    f.global_mem[TEST_GLOBAL_GATE_OFFSET] = 0u;
    f.fill.fields[SPTM_FILL_GLOBAL_GATE_BYTE].value = 0u;
    exploit_config_set(&config, SPTM_EXPLOIT_EXPERIMENT_CONCURRENT_RACE,
                       SPTM_EXPLOIT_ACTION_ENABLE);
    fake_reset_stats(&f.fake);
    CHECK_STATUS(sptm_exploit_run(&sptm_profile_ios_27_0_1, &f.fill, &f.ops,
                                  &tops, &config, &result),
                 SPTM_UNSUPPORTED);
    CHECK_U64(trigger.validate_calls, 0u);
    CHECK_U64(trigger.invoke_calls, 0u);
    CHECK_U64(f.fake.kwrite_calls, 0u);

}

int main(void)
{
    printf("SPTM device skeleton host tests (synthetic fixtures only)\n");
    run_test("profiles_and_static_evidence", test_profiles_and_static_evidence);
    run_test("adapter_placeholder", test_adapter_placeholder);
    run_test("fill_gating", test_fill_gating);
    run_test("address_derivation", test_address_derivation);
    run_test("probe_2701", test_probe_2701);
    run_test("probe_2721", test_probe_2721);
    run_test("wide_rmw_helpers", test_wide_rmw_helpers);
    run_test("read_helpers_and_fake_kcall",
             test_read_helpers_and_fake_kcall);
    run_test("exploit_fill_validation",
             test_exploit_fill_validation);
    run_test("exploit_preflight", test_exploit_preflight);
    run_test("exploit_trigger_contract",
             test_exploit_trigger_contract);
    run_test("exploit_baseline_and_race",
             test_exploit_baseline_and_race);
    run_test("exploit_trigger_errors_and_drift",
             test_exploit_trigger_errors_and_drift);

    if (g_failures != 0) {
        printf("FAIL: %d of %d checks failed\n", g_failures, g_checks);
        return 1;
    }
    printf("PASS: all %d checks passed\n", g_checks);
    return 0;
}
