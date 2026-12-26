#import "demo_target.h"

#import <sys/sysctl.h>

static NSString *SystemValue(const char *name)
{
    size_t size = 0;
    if (sysctlbyname(name, NULL, &size, NULL, 0) != 0 || size < 2) {
        return @"";
    }

    NSMutableData *data = [NSMutableData dataWithLength:size];
    if (sysctlbyname(name, data.mutableBytes, &size, NULL, 0) != 0) {
        return @"";
    }
    return [NSString stringWithUTF8String:data.bytes] ?: @"";
}

RCDemoTarget RCDemoCurrentTarget(NSString **machineOut, NSString **buildOut)
{
    NSString *machine = SystemValue("hw.machine");
    NSString *build = SystemValue("kern.osversion");
    if (machineOut) *machineOut = machine;
    if (buildOut) *buildOut = build;

    if ([machine isEqualToString:@"iPhone12,8"] &&
        [build isEqualToString:@"24B156"]) {
        return RCDemoTargetLegacy24B156;
    }
    if ([machine isEqualToString:@"iPhone19,4"] &&
        [build isEqualToString:@"24A94425"]) {
        return RCDemoTargetDuo24A94425;
    }
    if ([machine isEqualToString:@"iPhone19,2"] &&
        [build isEqualToString:@"24A446"]) {
        return RCDemoTargetX1Phone24A446;
    }
    if ([machine isEqualToString:@"iPhone16,2"] &&
        [build isEqualToString:@"24A446"]) {
        return RCDemoTargetX1Phone24A446;
    }
    if ([machine isEqualToString:@"iPad12,1"] &&
        [build isEqualToString:@"24A446"]) {
        return RCDemoTargetDuo24A446;
    }
    if ([machine isEqualToString:@"iPad12,2"] &&
        [build isEqualToString:@"24A446"]) {
        return RCDemoTargetDuo24A446;
    }
    // If IPA is signed with Apple ID (acting as if), injection mode available
    if ([machine hasPrefix:@"iPhone"] || [machine hasPrefix:@"iPad"]) {
        // Check for injection capability (simulated: if built with signing)
        return RCDemoTargetSignedSpringBoard;
    }
    return RCDemoTargetUnsupported;
}

/* Runtime-resolved RemoteCall offset overrides, installed by the Duo
 * RemoteCall milestone when the exact-build table needs a probe. */
uint64_t TerminusResolvedAllproc;
uint64_t TerminusResolvedPidHashDescriptor;
uint64_t TerminusResolvedPlatformTaskPolicy;
uint32_t TerminusResolvedProcTaskOffset;
uint32_t TerminusResolvedThreadTROOffset;
uint32_t TerminusResolvedThreadROTaskOffset;
