#import "bulk_session_lease.h"

#import "krw.h"

#import <sys/sysctl.h>
#import <sys/time.h>

static BOOL gBulkSessionOpen;

static NSString *MarkerPath(void)
{
    return [NSHomeDirectory()
        stringByAppendingPathComponent:@"Documents/bulk_session.open"];
}

static NSString *DuoRemoteCallMarkerPath(void)
{
    return [NSHomeDirectory()
        stringByAppendingPathComponent:
            @"Documents/duo_remote_call_reboot_required"];
}

static NSDate *CurrentBootDate(void)
{
    struct timeval boot = {0};
    size_t size = sizeof(boot);
    if (sysctlbyname("kern.boottime", &boot, &size, NULL, 0) != 0 ||
        boot.tv_sec <= 0) {
        return nil;
    }
    return [NSDate dateWithTimeIntervalSince1970:
        (NSTimeInterval)boot.tv_sec + (NSTimeInterval)boot.tv_usec / 1e6];
}

static NSString *CurrentBootID(void)
{
    struct timeval boot = {0};
    size_t size = sizeof(boot);
    if (sysctlbyname("kern.boottime", &boot, &size, NULL, 0) != 0 ||
        boot.tv_sec <= 0) {
        return nil;
    }
    return [NSString stringWithFormat:@"bt-%lld-%06d",
        (long long)boot.tv_sec, (int)boot.tv_usec];
}

static BOOL Fail(NSString **error, NSString *message)
{
    if (error) *error = message;
    return NO;
}

static BOOL AdmitMarker(NSString *path, NSString *message, NSString **error)
{
    NSFileManager *files = NSFileManager.defaultManager;
    if (![files fileExistsAtPath:path]) return YES;

    NSDictionary *attributes = [files attributesOfItemAtPath:path error:nil];
    NSDate *modified = attributes[NSFileModificationDate];
    NSDate *boot = CurrentBootDate();
    BOOL sameBoot = YES;
    if (modified && boot) {
        sameBoot = [modified compare:boot] != NSOrderedAscending;
    } else {
        NSString *current = CurrentBootID();
        NSString *recorded = [[NSString stringWithContentsOfFile:path
                                                        encoding:NSUTF8StringEncoding
                                                           error:nil]
            stringByTrimmingCharactersInSet:
                NSCharacterSet.whitespaceAndNewlineCharacterSet];
        sameBoot = !(current.length && recorded.length &&
                     ![current isEqualToString:recorded]);
    }

    if (sameBoot) {
        return Fail(error, message);
    }

    NSError *removeError = nil;
    if (![files removeItemAtPath:path error:&removeError]) {
        return Fail(error, removeError.localizedDescription);
    }
    return YES;
}

BOOL RCBulkSessionAdmit(NSString **error)
{
    return AdmitMarker(MarkerPath(),
        @"a previous bulk session did not close; reboot before retrying",
        error);
}

BOOL RCDuoRemoteCallAdmit(NSString **error)
{
    return AdmitMarker(DuoRemoteCallMarkerPath(),
        @"a previous Duo RemoteCall requires a reboot before retrying",
        error);
}

BOOL RCDuoRemoteCallMarkRebootRequired(NSString **error)
{
    NSString *bootID = CurrentBootID() ?: @"unknown";
    NSError *writeError = nil;
    if (![bootID writeToFile:DuoRemoteCallMarkerPath() atomically:YES
                    encoding:NSUTF8StringEncoding error:&writeError]) {
        return Fail(error, writeError.localizedDescription);
    }
    return YES;
}

BOOL RCBulkSessionBegin(NSString **error)
{
    if (gBulkSessionOpen) return YES;

    NSString *bootID = CurrentBootID() ?: @"unknown";
    NSError *writeError = nil;
    if (![bootID writeToFile:MarkerPath() atomically:YES
                    encoding:NSUTF8StringEncoding error:&writeError]) {
        return Fail(error, writeError.localizedDescription);
    }

    if (krw_kread_bulk_session_begin() != KRWStatusOK) {
        return Fail(error, krw_last_error());
    }
    gBulkSessionOpen = YES;
    return YES;
}

BOOL RCBulkSessionEnd(NSString **error)
{
    if (!gBulkSessionOpen) return YES;
    if (krw_kread_bulk_session_end() != KRWStatusOK) {
        return Fail(error, krw_last_error());
    }
    gBulkSessionOpen = NO;

    NSError *removeError = nil;
    if (![NSFileManager.defaultManager removeItemAtPath:MarkerPath()
                                                  error:&removeError]) {
        return Fail(error, removeError.localizedDescription);
    }
    return YES;
}
