//
//  AppDelegate.m
//  panko
//
//  Created by d3ller on 24/12/2026.
//

#import "AppDelegate.h"

#import "PankoFloating.h"
#import "PankoMenu.h"

@interface AppDelegate ()

@property (nonatomic, strong) PankoFloating *window;
@end

@implementation AppDelegate

- (void)applicationDidFinishLaunching:(NSNotification *)aNotification {
    NSApp.mainMenu = [PankoMenu menu];
    [self openNewNote:nil];

    [NSApp activate];
}


- (void)applicationWillTerminate:(NSNotification *)aNotification {
    // Insert code here to tear down your application
}


- (BOOL)applicationSupportsSecureRestorableState:(NSApplication *)app {
    return YES;
}

- (void)openNewNote:(id)sender {
    if(_window == nil) {
        _window = [PankoFloating new];
    }
    [_window createNewNote];
    [_window makeKeyAndOrderFront:nil];
}


@end
