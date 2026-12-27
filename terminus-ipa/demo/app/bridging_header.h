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

/// Writes "key=value" status lines (version, machine, osversion, KRW
/// readiness/slide/base when ready) into buf.  Returns 0 on success.
int DemoCmdStatus(char *buf, size_t cap);

/// Runs SPTM discovery with the Terminus KRW backend.  slide/state are
/// required hex strings; peer may be NULL/empty.  When writeTest is
/// nonzero, additionally runs the explicit counter write/restore test
/// after a valid preflight snapshot.  Writes the observation JSON (plus
/// an optional WRITE_TEST line) into buf; returns 0 when a JSON
/// observation was produced, -1 with an "ERR ..." line otherwise.
int DemoCmdSPTM(const char *slideHex, const char *stateHex,
                const char *peerHex, int writeTest, char *buf, size_t cap);
