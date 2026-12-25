//
//  main.m
//  panko
//
//  Created by Corentin on 24/12/2026.
//

#import "AppDelegate.h"
#import <Cocoa/Cocoa.h>

int main(int argc, const char * argv[]) {
    @autoreleasepool {
        static AppDelegate *delegate;
        delegate = [AppDelegate new];
        NSApplication.sharedApplication.delegate = delegate;
        [NSApp run];
    }
    return NSApplicationMain(argc, argv);
}
