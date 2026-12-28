//
//  PankoApp.h
//  panko
//
//  Created by d3ller on 25/12/2026.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface PankoApp : NSObject

+ (NSString *)appName;
+ (NSString *)shortAppName;
+ (NSURL *)databaseURL;
+ (NSString *)githubURL;

@end

NS_ASSUME_NONNULL_END
