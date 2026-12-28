//
//  AppDelegate.m
//  panko
//
//  Created by d3ller on 24/12/2026.
//

#import "AppDelegate.h"

#import "PankoFloating.h"
#import "PankoMenu.h"
#import "PankoDatabase.h"

@interface AppDelegate ()

@property (nonatomic, strong) PankoFloating *window;
@end

@implementation AppDelegate

#pragma mark - App lifecycle

- (void)applicationDidFinishLaunching:(NSNotification *)aNotification {
    NSApp.mainMenu = [PankoMenu menu];
    [NSApp activate];

    PankoDatabase *database = [PankoDatabase sharedDatabase];
    if (database == nil) {
        return; // the database shows its alert, then quits the app
    }

    PankoNote *note = [database getLastNote];
    note != nil ? [self openLastNote:note] : [self openNewNote:nil];
}

- (BOOL)applicationShouldHandleReopen:(NSApplication *)sender hasVisibleWindows:(BOOL)hasVisibleWindows {
    if(self.window.isVisible) {
        [_window makeKeyAndOrderFront:nil];
    } else {
        [self openNewNote:nil];
    }
    return NO;
}

- (void)applicationWillTerminate:(NSNotification *)aNotification {
    [_window saveNote];
}

- (BOOL)applicationSupportsSecureRestorableState:(NSApplication *)app {
    return YES;
}

#pragma mark - Notes

- (void)openNewNote:(id)sender {
    if(_window == nil) {
        _window = [PankoFloating new];
    }
    [_window createNewNote];
    [_window makeKeyAndOrderFront:nil];
}

- (void)openLastNote:(PankoNote *)note {
    if(_window == nil) {
        _window = [PankoFloating new];
    }
    [_window openNote:note];
    [_window makeKeyAndOrderFront:nil];
}

@end
