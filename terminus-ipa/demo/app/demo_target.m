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
        return RCDemoTargetSupported;
    }
    if ([machine isEqualToString:@"iPhone12,8"] &&
        [build isEqualToString:@"24A446"]) {
        return RCDemoTargetSupported;
    }
    if ([machine isEqualToString:@"iPhone12,1"] &&
        [build isEqualToString:@"24B156"]) {
        return RCDemoTargetSupported;
    }
    if ([machine isEqualToString:@"iPhone12,3"] &&
        [build isEqualToString:@"24B156"]) {
        return RCDemoTargetSupported;
    }
    if ([machine isEqualToString:@"iPad16,1"] &&
        [build isEqualToString:@"24B156"]) {
        return RCDemoTargetSupported;
    }
    if ([machine isEqualToString:@"iPhone19,4"] &&
        [build isEqualToString:@"24A94425"]) {
        return RCDemoTargetSupported;
    }
    if ([machine isEqualToString:@"iPhone19,2"] &&
        [build isEqualToString:@"24A446"]) {
        return RCDemoTargetSupported;
    }
    if ([machine isEqualToString:@"iPhone16,2"] &&
        [build isEqualToString:@"24A446"]) {
        return RCDemoTargetSupported;
    }
    if ([machine isEqualToString:@"iPad12,1"] &&
        [build isEqualToString:@"24A446"]) {
        return RCDemoTargetSupported;
    }
    if ([machine isEqualToString:@"iPad12,2"] &&
        [build isEqualToString:@"24A446"]) {
        return RCDemoTargetSupported;
    }
    return RCDemoTargetUnsupported;
}
