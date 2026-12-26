#import "bridging_header.h"
#import "bulk_session_lease.h"
#import "demo_target.h"
#import "remotecall/duo_milestone.h"
#import "remotecall/duo_worker_io.h"
#import "krw.h"
#import "rc_compat.h"
#import "remotecall.h"
#import <stdatomic.h>

static NSString *gDemoLastFailure;
static NSLock *gDemoFailureLock;
static _Atomic int gDuoRemoteCallRebootRequired;

/* Over-the-air diagnostics: send the tail of Demo.log to a private ntfy
 * topic so failures can be inspected without a cable or local network access.
 * ntfy.sh is the primary endpoint; adminforge is a fallback if the primary
 * is blocked on the phone's network. */
static NSString *const kDemoOTATopic = @"0x1break-log-8c4f2a91d7e35b6f";
static _Atomic int gDemoOTAInFlight;
static _Atomic int gDemoOTAPending;

static void DemoUploadLogOTAWithAttempt(NSInteger attempt);

static void DemoUploadLogOTAWithAttempt(NSInteger attempt)
{
    if (atomic_exchange(&gDemoOTAInFlight, 1)) {
        atomic_store(&gDemoOTAPending, 1);
        return;
    }
    dispatch_async(dispatch_get_global_queue(QOS_CLASS_UTILITY, 0), ^{
        NSString *path = [NSHomeDirectory()
            stringByAppendingPathComponent:@"Documents/Demo.log"];
        NSData *data = [NSData dataWithContentsOfFile:path];
        if (!data.length) {
            atomic_store(&gDemoOTAInFlight, 0);
            return;
        }
        const NSUInteger maxBytes = 3900;
        if (data.length > maxBytes) {
            data = [data subdataWithRange:
                NSMakeRange(data.length - maxBytes, maxBytes)];
        }
        NSArray<NSString *> *servers = @[
            @"https://ntfy.sh/",
            @"https://ntfy.adminforge.de/",
        ];
        NSURLSessionConfiguration *config =
            [NSURLSessionConfiguration ephemeralSessionConfiguration];
        config.timeoutIntervalForRequest = 12;
        config.timeoutIntervalForResource = 15;
        config.waitsForConnectivity = NO;
        NSURLSession *session = [NSURLSession
            sessionWithConfiguration:config];
        _Atomic int *successes = calloc(1, sizeof(*successes));
        for (NSString *server in servers) {
            if (atomic_load(successes) > 0) break;
            NSString *urlString = [server
                stringByAppendingString:kDemoOTATopic];
            NSURL *url = [NSURL URLWithString:urlString];
            if (!url) continue;
            NSMutableURLRequest *request = [NSMutableURLRequest
                requestWithURL:url];
            request.HTTPMethod = @"POST";
            request.timeoutInterval = 12;
            [request setValue:@"text/plain; charset=utf-8"
                forHTTPHeaderField:@"Content-Type"];
            [request setValue:@"0x1Break log"
                forHTTPHeaderField:@"Title"];
            request.HTTPBody = data;
            dispatch_semaphore_t done = dispatch_semaphore_create(0);
            NSURLSessionDataTask *task = [session
                dataTaskWithRequest:request
                completionHandler:^(NSData *body, NSURLResponse *response,
                                    NSError *error) {
                    NSInteger status = 0;
                    if ([response isKindOfClass:NSHTTPURLResponse.class]) {
                        status =
                            ((NSHTTPURLResponse *)response).statusCode;
                    }
                    if (!error && status >= 200 && status < 300) {
                        atomic_fetch_add(successes, 1);
                    } else {
                        NSLog(@"[Demo] OTA %@ failed status=%ld err=%@",
                              server, (long)status,
                              error.localizedDescription ?: @"none");
                    }
                    dispatch_semaphore_signal(done);
                }];
            [task resume];
            dispatch_semaphore_wait(done,
                dispatch_time(DISPATCH_TIME_NOW, 16 * NSEC_PER_SEC));
        }
        [session finishTasksAndInvalidate];
        int successCount = atomic_load(successes);
        free(successes);
        NSLog(@"[Demo] OTA upload attempt=%ld successes=%d",
              (long)attempt, successCount);
        if (successCount == 0 && attempt < 4) {
            atomic_store(&gDemoOTAInFlight, 0);
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW,
                (int64_t)((attempt + 1) * 2 * NSEC_PER_SEC)),
                dispatch_get_global_queue(QOS_CLASS_UTILITY, 0), ^{
                    DemoUploadLogOTAWithAttempt(attempt + 1);
                });
            return;
        }
        atomic_store(&gDemoOTAInFlight, 0);
        if (atomic_exchange(&gDemoOTAPending, 0)) {
            DemoUploadLogOTAWithAttempt(0);
        }
    });
}

void DemoUploadLogOTA(void)
{
    DemoUploadLogOTAWithAttempt(0);
}

const char *DemoLastFailureText(void)
{
    static char buffer[1024];
    [gDemoFailureLock lock];
    NSString *line = [gDemoLastFailure copy];
    [gDemoFailureLock unlock];
    const char *utf8 = line.UTF8String ?: "";
    strlcpy(buffer, utf8, sizeof(buffer));
    return buffer;
}

static void DemoLog(NSString *line)
{
    NSLog(@"[Demo] %@", line);
    static NSFileHandle *handle;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        gDemoFailureLock = [NSLock new];
        NSString *path = [NSHomeDirectory()
            stringByAppendingPathComponent:@"Documents/Demo.log"];
        [NSFileManager.defaultManager createFileAtPath:path
                                              contents:nil
                                            attributes:nil];
        handle = [NSFileHandle fileHandleForWritingAtPath:path];
        [handle seekToEndOfFile];
    });

    if ([line rangeOfString:@"fail" options:NSCaseInsensitiveSearch].location !=
        NSNotFound) {
        [gDemoFailureLock lock];
        gDemoLastFailure = [line copy];
        [gDemoFailureLock unlock];
    }

    NSData *data = [[line stringByAppendingString:@"\n"]
        dataUsingEncoding:NSUTF8StringEncoding];
    @try {
        [handle writeData:data];
    } @catch (__unused NSException *exception) {
    }

    BOOL failed = [line rangeOfString:@"fail"
                              options:NSCaseInsensitiveSearch].location !=
        NSNotFound;
    BOOL milestone =
        [line containsString:@"KASLR RESOLVED"] ||
        [line containsString:@"krw ready"] ||
        [line containsString:@"RC DUO BEGIN"] ||
        [line containsString:@"RC DUO TASKS"] ||
        [line containsString:@"RC DUO THREADS"] ||
        [line containsString:@"RC DUO HANDLER"] ||
        [line containsString:@"RC DUO CALL overlay="] ||
        [line containsString:@"RC DUO GRAVITY"];
    if (failed || milestone) {
        DemoUploadLogOTA();
    }
}

static void ReportRemoteCallStage(void (^report)(DemoPhase), NSInteger stage)
{
    switch (stage) {
        case 0: report(DemoPhaseFind); break;
        case 1: report(DemoPhaseRemoteCall); break;
        case 2: report(DemoPhaseRemoteCall2); break;
        case 3: report(DemoPhaseRemoteCall3); break;
        default: break;
    }
}

static BOOL RunDuo(BOOL showOverlay, BOOL enableGravity, BOOL disableGravity,
                   void (^report)(DemoPhase))
{
    RCDuoWorkerIOPrepareLocalToken();
    dispatch_async(dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0), ^{
        RCDuoWorkerIOServer();
    });

    RCDuoWorkerIO io = {.fd = -1};
    NSError *error = nil;
    __block BOOL rebootRequired = NO;
    BOOL connected = RCDuoWorkerIOConnect(&io, NULL, &error);
    BOOL attached = connected && krw_duo_attach_worker_io(&io, &error);
    BOOL passed = attached && krw_duo_remote_call(
        showOverlay, enableGravity, disableGravity,
        ^(NSInteger stage) { ReportRemoteCallStage(report, stage); },
        ^(NSString *line) {
            if ([line containsString:@"reboot_required=1"]) {
                rebootRequired = YES;
                atomic_store(&gDuoRemoteCallRebootRequired, 1);
                NSString *markerError = nil;
                if (!RCDuoRemoteCallMarkRebootRequired(&markerError)) {
                    DemoLog([NSString stringWithFormat:
                        @"Duo RemoteCall failed to save reboot guard: %@",
                        markerError ?: @"unknown error"]);
                }
            }
            DemoLog(line);
        }, &error);

    if (attached) krw_duo_detach_worker_io();
    if (io.fd >= 0 && !krw_duo_worker_io_quarantined()) {
        RCDuoWorkerIOQuiesce(&io, NULL);
        RCDuoWorkerIOClose(&io);
    }
    if (!passed) {
        NSString *failure = error.localizedDescription ?: @"unknown error";
        if (rebootRequired) {
            failure = [failure stringByAppendingString:
                @"; reboot before retrying"];
        }
        DemoLog([NSString stringWithFormat:@"Duo RemoteCall failed: %@",
            failure]);
    }
    return passed;
}

BOOL DemoGravitySupported(void)
{
    RCDemoTarget target = RCDemoCurrentTarget(NULL, NULL);
    return target == RCDemoTargetDuo24A94425 ||
        target == RCDemoTargetX1Phone24A446 ||
        target == RCDemoTargetDuo24A446;
}

BOOL DemoOverlaySupported(void)
{
    return RCDemoCurrentTarget(NULL, NULL) != RCDemoTargetUnsupported;
}

static BOOL RunLegacy(KRWInfo info, BOOL showOverlay,
                      void (^report)(DemoPhase))
{
    rc_compat_init(info.kernelSlide);

    NSString *error = nil;
    if (!RCBulkSessionBegin(&error)) {
        DemoLog([NSString stringWithFormat:
            @"bulk session begin failed; reboot before retrying: %@", error]);
        return NO;
    }

    int status = rc_run(showOverlay, ^(NSInteger stage) {
        ReportRemoteCallStage(report, stage);
    });

    NSString *endError = nil;
    if (!RCBulkSessionEnd(&endError)) {
        DemoLog([NSString stringWithFormat:
            @"bulk session end failed; reboot before retrying: %@", endError]);
        return NO;
    }
    if (status != 0) {
        DemoLog([NSString stringWithFormat:@"RemoteCall failed: %d", status]);
        return NO;
    }
    return YES;
}

void RemoteCallRun(BOOL showOverlay, BOOL enableGravity,
                   BOOL disableGravity,
                   void (^phase)(DemoPhase))
{
    void (^report)(DemoPhase) = [phase copy];
    dispatch_async(dispatch_get_global_queue(QOS_CLASS_USER_INITIATED, 0), ^{
        NSString *machine = nil;
        NSString *build = nil;
        RCDemoTarget target = RCDemoCurrentTarget(&machine, &build);
        if (target == RCDemoTargetUnsupported) {
            DemoLog([NSString stringWithFormat:@"unsupported target %@/%@",
                machine, build]);
            report(DemoPhaseFailed);
            return;
        }
        if ((enableGravity || disableGravity) &&
            !DemoGravitySupported()) {
            DemoLog([NSString stringWithFormat:
                @"Home Screen gravity is unsupported on %@/%@",
                machine, build]);
            report(DemoPhaseFailed);
            return;
        }
        if (enableGravity && disableGravity) {
            DemoLog(@"Home Screen gravity enable/disable modes conflict");
            report(DemoPhaseFailed);
            return;
        }

        BOOL x1RemoteCall = target == RCDemoTargetDuo24A94425 ||
            target == RCDemoTargetX1Phone24A446 ||
            target == RCDemoTargetDuo24A446;
        if (x1RemoteCall) {
            NSString *leaseError = nil;
            BOOL markerAdmitted = RCDuoRemoteCallAdmit(&leaseError);
            if (atomic_load(&gDuoRemoteCallRebootRequired) ||
                !markerAdmitted) {
                DemoLog([NSString stringWithFormat:
                    @"Duo RemoteCall failed: %@",
                    atomic_load(&gDuoRemoteCallRebootRequired) ?
                        @"reboot required after the previous attempt" :
                        leaseError]);
                report(DemoPhaseFailed);
                return;
            }
        }

        if (target == RCDemoTargetLegacy24B156) {
            NSString *error = nil;
            if (!RCBulkSessionAdmit(&error)) {
                DemoLog(error);
                report(DemoPhaseFailed);
                return;
            }
        }

        report(DemoPhaseKASLR);
        int status = krw_init(^(NSString *line) {
            DemoLog(line);
            if ([line containsString:@"KASLR RESOLVED"] ||
                [line containsString:@"KASLR CACHE HIT"]) {
                report(DemoPhaseExploit);
            }
        });
        if (status != KRWStatusOK) {
            DemoLog([NSString stringWithFormat:@"krw_init failed: %@",
                krw_last_error()]);
            report(DemoPhaseFailed);
            return;
        }

        KRWInfo info = krw_info();
        DemoLog([NSString stringWithFormat:@"krw ready slide=%#llx base=%#llx",
            info.kernelSlide, info.kernelBase]);

        BOOL passed = x1RemoteCall ?
            RunDuo(showOverlay, enableGravity, disableGravity, report) :
            RunLegacy(info, showOverlay, report);
        report(passed ? DemoPhaseDone : DemoPhaseFailed);
    });
}
