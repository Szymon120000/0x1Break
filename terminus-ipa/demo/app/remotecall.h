#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

/// Runs the RemoteCall overlay demo against SpringBoard.
/// stage 0 = finding SpringBoard, 1 = session established (calls starting).
/// Returns 0 on success.
int rc_run(BOOL showOverlay,
           void (^ _Nullable progress)(NSInteger stage));

NS_ASSUME_NONNULL_END
