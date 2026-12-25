//
//  AppDelegate.m
//  panko
//
//  Created by Corentin on 24/12/2026.
//

#import "AppDelegate.h"

#import "PankoFloating.h"
#import "PankoMenu.h"

@interface AppDelegate ()

@property (strong) NSMutableArray<PankoFloating *> *window;
@end

@implementation AppDelegate

- (void)applicationDidFinishLaunching:(NSNotification *)aNotification {
    _window = [[NSMutableArray alloc] init];
    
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
    PankoFloating *panel = [PankoFloating new];
    [_window addObject:panel];
    [panel makeKeyAndOrderFront:nil];
}


@end
