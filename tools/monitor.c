// Fast host-side monitor of the guest IOSurfaceRoot registry list.
#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include <fcntl.h>
#include <unistd.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <time.h>

static uint8_t *mem;
static size_t memsize;
static uint64_t l1_phys, ram_base = 0x70000000ULL;
static const uint64_t PTE_MASK = 0x0000FFFFFFFFC000ULL;

static inline uint64_t ld64(uint64_t off) {
    uint64_t v;
    memcpy(&v, mem + off, 8);
    return v;
}

static inline uint32_t ld32(uint64_t off) {
    uint32_t v;
    memcpy(&v, mem + off, 4);
    return v;
}

static inline uint8_t ld8(uint64_t off) {
    return mem[off];
}

static uint64_t translate(uint64_t va) {
    if (va < 0xffff000000000000ULL) return 0;
    uint64_t e1 = ld64(l1_phys + ((va >> 36) & 0x7ff) * 8);
    if (!(e1 & 1)) return 0;
    uint64_t l2 = (e1 & PTE_MASK) - ram_base;
    if (l2 >= memsize) return 0;
    uint64_t e2 = ld64(l2 + ((va >> 25) & 0x7ff) * 8);
    if (!(e2 & 1)) return 0;
    if ((e2 & 3) == 1)
        return (e2 & PTE_MASK) - ram_base + (va & 0x1ffffffULL);
    uint64_t l3 = (e2 & PTE_MASK) - ram_base;
    if (l3 >= memsize) return 0;
    uint64_t e3 = ld64(l3 + ((va >> 14) & 0x7ff) * 8);
    if (!(e3 & 1)) return 0;
    return (e3 & PTE_MASK) - ram_base + (va & 0x3fffULL);
}

static double now_ms(void) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return ts.tv_sec * 1000.0 + ts.tv_nsec / 1e6;
}

int main(int argc, char **argv) {
    const char *path = argc > 1 ? argv[1] : "/proc/71287/fd/3";
    l1_phys = argc > 2 ? strtoull(argv[2], 0, 0) : 0x5414000;
    uint64_t root_va = argc > 3 ? strtoull(argv[3], 0, 0) : 0xfffffe2adc424810ULL;
    double dur_ms = argc > 4 ? atof(argv[4]) : 10000.0;
    int interval_us = argc > 5 ? atoi(argv[5]) : 1000;
    uint32_t watch_tag = argc > 6 ? (uint32_t)strtoul(argv[6], NULL, 0) : 0xE422;
    int fd = open(path, O_RDONLY);
    if (fd < 0) { perror("open"); return 1; }
    struct stat st; fstat(fd, &st);
    memsize = st.st_size;
    mem = mmap(NULL, memsize, PROT_READ, MAP_SHARED, fd, 0);
    if (mem == MAP_FAILED) { perror("mmap"); return 1; }

    static uint32_t tagcnt[65536];
    char prev[1200] = "";
    double t0 = now_ms(), last_heartbeat = t0;
    uint64_t head = root_va + 0x188ULL;
    uint64_t last_watch_owner = 0;
    int polls = 0;
    while (now_ms() - t0 < dur_ms) {
        memset(tagcnt, 0, sizeof(tagcnt));
        int total = 0, other = 0;
        uint64_t ham_owner = 0, ham_key = 0, ham_va = 0, ham_next = 0, ham_prev = 0;
        uint64_t watch_owner = 0, watch_key = 0, watch_va = 0;
        int watch_found = 0;
        uint64_t cur = translate(head) ? ld64(translate(head)) : 0;
        while (cur && cur != head && total < 200000) {
            uint64_t p = translate(cur);
            if (!p || p + 0x60 > memsize) {
                other++;
                break;
            }
            uint64_t next = ld64(p);
            uint64_t prev = ld64(p + 8);
            uint64_t key = ld64(p + 0x20);
            uint64_t owner = ld64(p + 0x58);
            uint32_t tag = (uint32_t)((key >> 32) & 0xffff);
            tagcnt[tag]++;
            total++;
            if (tag == 0xE422 && !ham_key) {
                ham_key = key; ham_owner = owner; ham_va = cur;
                ham_next = next; ham_prev = prev;
            }
            if (tag == watch_tag && !watch_found) {
                watch_found = 1;
                watch_key = key; watch_owner = owner; watch_va = cur;
            }
            cur = next;
        }
        // Keep watching the last owner UC even after its tagged registry node
        // is swept, so post-sweep stop/free/reuse transitions remain visible.
        if (watch_found) last_watch_owner = watch_owner;
        uint32_t wstate = 0, wipc = 0;
        uint64_t wf98 = 0;
        uint8_t wipcf = 0, wflags = 0, wstarted = 0;
        if (last_watch_owner) {
            uint64_t op = translate(last_watch_owner);
            if (op && op + 0xf8 <= memsize) {
                // Verified against 27.0.1 vtable slot +0x298
                // (IOService::getState at 0xfffffff00aee315c: ldr w0,[x0,#72]).
                wstate = ld32(op + 0x48);
                // IOUserClient bitfield at +0x9b:
                // bit1 selects the externalMethod variant, bit2 = defaultLocking,
                // bit3 = defaultLockingSingleThreadExternalMethod,
                // bit4 = defaultLockingSetProperties, bit5 = opened.
                wflags = ld8(op + 0x9b);
                wf98 = ld64(op + 0x98);
                wipcf = ld8(op + 0x9a);
                wipc = ld32(op + 0x9c);
                wstarted = ld8(op + 0xf0);
            }
        }
        // build summary of interesting tags
        char tags[256]; int tn = 0;
        for (int t = 0; t < 65536; t++) {
            if (!tagcnt[t]) continue;
            if (t == 0x4444) continue;
            tn += snprintf(tags + tn, sizeof(tags) - tn, "%x:%u,", t, tagcnt[t]);
            if (tn > (int)sizeof(tags) - 32) break;
        }
        char state[1200];
        snprintf(state, sizeof(state),
            "total=%d bad=%d helper=%u ham=%u extra=[%s] hamkey=%016llx owner=%016llx va=%016llx next=%016llx prev=%016llx watch:%04x wpresent=%d wkey=%016llx wowner=%016llx wva=%016llx wstate=%08x wflags=%02x wf98=%016llx wipcf=%u wipc=%u wstarted=%u",
            total, other, tagcnt[0x4444], tagcnt[0xE422], tags,
            (unsigned long long)ham_key, (unsigned long long)ham_owner,
            (unsigned long long)ham_va, (unsigned long long)ham_next, (unsigned long long)ham_prev,
            watch_tag, watch_found, (unsigned long long)watch_key,
            (unsigned long long)last_watch_owner, (unsigned long long)watch_va,
            wstate, wflags, (unsigned long long)wf98, wipcf, wipc, wstarted);
        double nw = now_ms();
        if (strcmp(state, prev) != 0) {
            printf("t=%.3f %s\n", nw - t0, state);
            fflush(stdout);
            strcpy(prev, state);
            last_heartbeat = nw;
        } else if (nw - last_heartbeat > 100.0) {
            printf("t=%.3f HEARTBEAT total=%d helper=%u ham=%u\n", nw - t0, total, tagcnt[0x4444], tagcnt[0xE422]);
            fflush(stdout);
            last_heartbeat = nw;
        }
        polls++;
        usleep(interval_us);
    }
    fprintf(stderr, "monitor done polls=%d\n", polls);
    return 0;
}
