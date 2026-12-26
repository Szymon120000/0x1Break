#import <Foundation/Foundation.h>

// UI phases reported to SwiftUI. Keep in sync with content_view.swift.
typedef NS_ENUM(NSInteger, DemoPhase) {
    DemoPhaseIdle = 0,
    DemoPhaseKASLR = 1,
    DemoPhaseExploit = 2,
    DemoPhaseDone = 3,
    DemoPhaseFailed = 4,
};

/// Initializes KASLR recovery and the kernel read/write primitive.
/// Executes on a background queue; the block is called on that queue.
void DemoRun(void (^phase)(DemoPhase phase));

/// Last logged failure line, for on-screen diagnostics.
const char *DemoLastFailureText(void);

/// Uploads the tail of Demo.log over the air for diagnostics.
void DemoUploadLogOTA(void);
