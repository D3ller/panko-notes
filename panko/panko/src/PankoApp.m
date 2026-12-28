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

+ (NSString *)appBundleId {
    return [self getFromMainBundle:@"CFBundleIdentifier"] ?: @"moe.molly.panko";
}

+ (NSString *)githubURL {
    return @"https://github.com/D3ller/panko-notes";
}

+ (NSURL *)databaseURL {
    NSError *error = nil;
    
    NSURL *supportURL = [[NSFileManager defaultManager] URLForDirectory:NSApplicationSupportDirectory inDomain:NSUserDomainMask appropriateForURL:nil create:YES error:&error];
    
    NSURL *dir = [supportURL URLByAppendingPathComponent:[self appBundleId]];
    
    [[NSFileManager defaultManager] createDirectoryAtURL:dir withIntermediateDirectories:YES attributes:nil error:&error];
    
    NSURL *dbURL = [dir URLByAppendingPathComponent:@"index.db"];
    
    return dbURL;
}

+ (nullable NSString *)getFromMainBundle:(NSString*)key {
    return [[NSBundle mainBundle] objectForInfoDictionaryKey:key];
}

@end

NS_ASSUME_NONNULL_END
