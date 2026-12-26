#ifndef KRW_REMOTECALL_OFFSETS_24B156_H
#define KRW_REMOTECALL_OFFSETS_24B156_H

#include <stdint.h>

/*
 * iPad16,1 / 24B156 only.
 *
 * Values marked "observed" come from the exact decompressed kernelcache
 * a7dc6ed077b1b41edd91a1259fa0a5fa8006f3bfcdf05a4e85d31586b0001fbf.
 * Candidate-only fields are deliberately absent from this table.
 */
typedef struct {
    uint64_t allproc;
    uint64_t kernproc;

    uint32_t proc_list_next;
    uint32_t proc_list_prev;
    uint32_t proc_proc_ro;
    uint32_t proc_pid;
    uint32_t proc_ro_task;

    uint32_t task_map;
    uint32_t task_threads;
    uint32_t task_itk_space;
    uint32_t task_bsd_info_ro;
    uint32_t task_exc_guard;

    uint32_t thread_task_threads;
    uint32_t thread_t_tro;
    uint32_t thread_options;
    uint32_t thread_ast;
    uint32_t thread_mutex;
    uint32_t thread_mach_exc_info;
    uint32_t thread_ro_proc;
    uint32_t thread_ro_task;

    uint32_t ipc_space_table;
    uint32_t ipc_entry_object;
    uint32_t ipc_port_kobject;
    uint32_t ipc_entry_size;
} KRWRemoteCallOffsets;

static const KRWRemoteCallOffsets kKRWRemoteCallOffsets24B156 = {
    /* proc_iterate at 0xfffffff00ada1828, observed load at +0x1920. */
    .allproc = 0xfffffff00b424640ULL,
    /* proc_find special PID-0 path, observed global. */
    .kernproc = 0xfffffff007d9b4a0ULL,

    .proc_list_next = 0x0,
    .proc_list_prev = 0x8,
    .proc_proc_ro = 0x18,
    .proc_pid = 0x60,
    .proc_ro_task = 0x8,

    .task_map = 0x28,
    .task_threads = 0x50,
    .task_itk_space = 0x310,
    .task_bsd_info_ro = 0x318,
    .task_exc_guard = 0x614,

    .thread_task_threads = 0x400,
    .thread_t_tro = 0x410,
    .thread_options = 0xc8,
    .thread_ast = 0x42c,
    .thread_mutex = 0x430,
    .thread_mach_exc_info = 0x3b0,
    .thread_ro_proc = 0x18,
    .thread_ro_task = 0x28,

    /* mach_port_space_info implementation at 0xfffffff00a872b78. */
    .ipc_space_table = 0x48,
    .ipc_entry_object = 0x0,
    .ipc_port_kobject = 0x50,
    .ipc_entry_size = 0x18,
};

#endif
