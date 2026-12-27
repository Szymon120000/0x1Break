#import "bridging_header.h"
#import "krw.h"
#import "sptm_discover.h"

#import <Foundation/Foundation.h>
#import <string.h>
#import <sys/sysctl.h>

/* Terminus-backed sptm_krw_ops.  Terminus is process-wide and serialized
 * (see krw.h), so ctx is unused.  kcall is present only to satisfy the
 * callback-presence contract; raw kcall must never be assumed to reach
 * internal SPTM code, so it always refuses. */
static sptm_status_t DemoCmdTerminusRead(void *ctx, uint64_t addr,
                                         uint64_t *out)
{
    (void)ctx;
    if (out == NULL) return SPTM_INVALID;
    if (krw_kreadbuf(addr, out, sizeof(*out)) != KRWStatusOK)
        return SPTM_FAULT;
    return SPTM_OK;
}

static sptm_status_t DemoCmdTerminusWrite(void *ctx, uint64_t addr,
                                          uint64_t value)
{
    (void)ctx;
    if (krw_kwritebuf(addr, &value, sizeof(value)) != KRWStatusOK)
        return SPTM_FAULT;
    return SPTM_OK;
}

static sptm_status_t DemoCmdTerminusCall(void *ctx, uint64_t fn_addr,
                                         const uint64_t *args,
                                         size_t nargs, uint64_t *ret)
{
    (void)ctx;
    (void)fn_addr;
    (void)args;
    (void)nargs;
    (void)ret;
    return SPTM_UNSUPPORTED;
}

static BOOL DemoCmdParseU64(const char *text, uint64_t *out)
{
    char *end = NULL;
    unsigned long long value;
    if (text == NULL || out == NULL || *text == '\0') return NO;
    value = strtoull(text, &end, 0);
    if (end == text || *end != '\0') return NO;
    *out = (uint64_t)value;
    return YES;
}

static NSString *DemoCmdSysctlString(const char *name)
{
    size_t size = 0;
    if (sysctlbyname(name, NULL, &size, NULL, 0) != 0 || size < 2)
        return @"";
    NSMutableData *data = [NSMutableData dataWithLength:size];
    if (sysctlbyname(name, data.mutableBytes, &size, NULL, 0) != 0)
        return @"";
    return [NSString stringWithUTF8String:data.bytes] ?: @"";
}

int DemoCmdStatus(char *buf, size_t cap)
{
    NSString *version =
        NSBundle.mainBundle.infoDictionary[@"CFBundleShortVersionString"]
            ?: @"?";
    NSString *build =
        NSBundle.mainBundle.infoDictionary[@"CFBundleVersion"] ?: @"?";
    BOOL ready = krw_is_ready();
    KRWInfo info = ready ? krw_info() : (KRWInfo){0};
    NSString *machine = DemoCmdSysctlString("hw.machine");
    NSString *osversion = DemoCmdSysctlString("kern.osversion");
    int n = snprintf(buf, cap,
                     "app=0x1Break\nversion=%s build=%s\nmachine=%s\n"
                     "osversion=%s\nkrw_ready=%d\n",
                     version.UTF8String, build.UTF8String,
                     machine.UTF8String, osversion.UTF8String, ready);
    if (n < 0 || (size_t)n >= cap) return -1;
    if (ready) {
        n = snprintf(buf + n, cap - (size_t)n,
                     "kernel_slide=0x%016llx\nkernel_base=0x%016llx\n"
                     "capabilities=0x%016llx\n",
                     (unsigned long long)info.kernelSlide,
                     (unsigned long long)info.kernelBase,
                     (unsigned long long)info.capabilities);
        if (n < 0) return -1;
    }
    return 0;
}

int DemoCmdSPTM(const char *slideText, const char *stateText,
                const char *peerText, int writeTest, char *buf, size_t cap)
{
    sptm_discover_input input = {0};
    sptm_fill_config fill;
    sptm_discover_observation obs;
    sptm_krw_ops ops;
    sptm_status_t st;
    size_t len = 0;
    int n;

    if (buf == NULL || cap == 0) return -1;
    buf[0] = '\0';
    if (slideText == NULL || stateText == NULL ||
        !DemoCmdParseU64(slideText, &input.slide) ||
        !DemoCmdParseU64(stateText, &input.state_va)) {
        snprintf(buf, cap, "ERR usage: SPTM_* <token> <slide_hex> "
                           "<state_hex> [peer_hex]\n");
        return -1;
    }
    input.has_slide = YES;
    input.has_state_va = YES;
    if (peerText != NULL && *peerText != '\0') {
        if (!DemoCmdParseU64(peerText, &input.peer_state_va)) {
            snprintf(buf, cap, "ERR invalid peer_hex argument\n");
            return -1;
        }
        input.has_peer_state_va = YES;
    }
    if (!krw_is_ready()) {
        snprintf(buf, cap,
                 "ERR krw not ready; send KRW_INIT first\n");
        return -1;
    }

    ops.ctx = NULL;
    ops.kread64 = DemoCmdTerminusRead;
    ops.kwrite64 = DemoCmdTerminusWrite;
    ops.kcall = DemoCmdTerminusCall;

    st = sptm_discover_observe(&sptm_profile_ios_27_0_1, &ops, &input,
                               &fill, &obs);
    if (sptm_discover_observation_json(&obs, buf, cap, &len) != SPTM_OK) {
        snprintf(buf, cap, "ERR observation did not fit reply buffer\n");
        return -1;
    }
    if (!writeTest) return 0;

    n = snprintf(buf + len, cap - len, "\nWRITE_TEST ");
    if (n < 0 || (size_t)n >= cap - len) return -1;
    len += (size_t)n;
    if (st != SPTM_OK) {
        snprintf(buf + len, cap - len,
                 "skipped observe_status=%s\n", sptm_status_name(st));
        return 0;
    }

    sptm_discover_write_test_result wr;
    st = sptm_discover_write_test(&sptm_profile_ios_27_0_1, &ops, &fill,
                                  &wr);
    snprintf(buf + len, cap - len,
             "status=%s attempted=%d precondition_ok=%d original=%u "
             "written=%u readback=%u restored=%u readback_ok=%d "
             "restored_ok=%d\n",
             sptm_status_name(wr.status), wr.attempted,
             wr.precondition_ok, (unsigned)wr.original_active,
             (unsigned)wr.written_value, (unsigned)wr.readback_value,
             (unsigned)wr.restored_value, wr.write_readback_ok,
             wr.restored_ok);
    (void)st;
    return 0;
}
