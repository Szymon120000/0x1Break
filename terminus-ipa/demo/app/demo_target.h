#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSUInteger, RCDemoTarget) {
    RCDemoTargetUnsupported,
    RCDemoTargetLegacy24B156,
    RCDemoTargetDuo24A94425,
    RCDemoTargetX1Phone24A446,
    RCDemoTargetDuo24A446,
    RCDemoTargetSignedSpringBoard // IPA signed with Apple ID, injection enabled
};

FOUNDATION_EXPORT RCDemoTarget RCDemoCurrentTarget(
    NSString * _Nullable * _Nullable machine,
    NSString * _Nullable * _Nullable build);

NS_ASSUME_NONNULL_END
