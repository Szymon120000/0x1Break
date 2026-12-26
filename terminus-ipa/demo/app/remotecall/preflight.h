#import <Foundation/Foundation.h>

#import "krw.h"

NS_ASSUME_NONNULL_BEGIN

typedef struct {
    uint64_t selfProc;
    uint64_t selfProcRO;
    uint64_t selfTask;
    uint64_t selfMap;
    uint64_t selfSpace;
    uint64_t selfThread;
    uint64_t launchdProc;
    uint64_t launchdTask;
} KRWRemoteCallObjects;

/// True only on the exact build covered by the offsets below.
FOUNDATION_EXPORT BOOL krw_remotecall_preflight_is_supported(void);

/// Read-only validation of the exact object path needed by Cyanide TaskRop.
/// No kernel state is changed.
FOUNDATION_EXPORT BOOL krw_remotecall_preflight(
    KRWRemoteCallObjects * _Nullable objects,
    krw_log_block_t _Nullable logger,
    NSError **error);

NS_ASSUME_NONNULL_END
