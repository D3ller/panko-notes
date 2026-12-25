//
//  PankoApp.m
//  panko
//
//  Created by d3ller on 25/12/2026.
//

#import "PankoApp.h"

NS_ASSUME_NONNULL_BEGIN

@implementation PankoApp

+ (NSString *)appName {
    return [self getFromMainBundle:@"CFBundleDisplayName"] ?: @"Panko Notes";
}

+ (NSString *)shortAppName {
    return [self getFromMainBundle:@"CFBundleName"] ?: @"Panko";
}

+ (nullable NSString *)getFromMainBundle:(NSString*)key {
    return [[NSBundle mainBundle] objectForInfoDictionaryKey:key];
}

@end

NS_ASSUME_NONNULL_END
