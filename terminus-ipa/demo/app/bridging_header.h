#import <Foundation/Foundation.h>

// UI phases reported to SwiftUI. Keep in sync with content_view.swift.
typedef NS_ENUM(NSInteger, DemoPhase) {
    DemoPhaseIdle = 0,
    DemoPhaseKASLR = 1,
    DemoPhaseExploit = 2,
    DemoPhaseFind = 3,
    DemoPhaseRemoteCall = 4,   // remotecall'ing... (1/3)
    DemoPhaseDone = 5,
    DemoPhaseFailed = 6,
    DemoPhaseRemoteCall2 = 7,  // remotecall'ing... (2/3)
    DemoPhaseRemoteCall3 = 8,  // remotecall'ing... (3/3)
};

/// Runs KASLR + the kernel exploit (via the KRW engine) and then the
/// selected SpringBoard RemoteCall action. Executes on a background queue;
/// the block is called on that queue and must hop to the main queue itself.
void RemoteCallRun(BOOL showOverlay, BOOL enableGravity,
                   BOOL disableGravity,
                   void (^phase)(DemoPhase phase));

/// True only for exact targets with the validated Duo RemoteCall path.
BOOL DemoGravitySupported(void);

/// True only for exact targets supported by a SpringBoard overlay route.
BOOL DemoOverlaySupported(void);

/// Publishes the latest device-motion gravity vector to the RemoteCall worker.
void krw_duo_set_gravity_vector(double x, double y);

/// Last logged failure line, for on-screen diagnostics.
const char *DemoLastFailureText(void);

/// Uploads the tail of Demo.log over the air for diagnostics.
void DemoUploadLogOTA(void);
