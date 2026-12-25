//
//  AppDelegate.m
//  panko
//
//  Created by Corentin on 24/12/2026.
//

#import "AppDelegate.h"
#import "src/PankoFloating.h"

@interface AppDelegate ()

@property (strong) PankoFloating *window;
@end

@implementation AppDelegate

- (void)applicationDidFinishLaunching:(NSNotification *)aNotification {
    _window = [[PankoFloating alloc] init];

    [_window makeKeyAndOrderFront:nil];
    [NSApp activate];
}


- (void)applicationWillTerminate:(NSNotification *)aNotification {
    // Insert code here to tear down your application
}


- (BOOL)applicationSupportsSecureRestorableState:(NSApplication *)app {
    return YES;
}


@end
