//
//  PankoMenu.m
//  panko
//
//  Created by Corentin on 25/12/2026.
//

#import "PankoMenu.h"
#import "PankoApp.h"
#import "AppDelegate.h"

@implementation PankoMenu

+ (NSMenu *)menu {
    NSString *appName = [PankoApp appName];
    NSMenu *appMenu  = [[NSMenu alloc] initWithTitle:[NSString stringWithUTF8String:appName.UTF8String]];
    NSMenu *fileMenu = [[NSMenu alloc] initWithTitle:@"File"];
    
    [appMenu addItemWithTitle:@"About Panko" action:@selector(orderFrontStandardAboutPanel:) keyEquivalent:@""];
    [appMenu addItemWithTitle:[NSString stringWithFormat:@"Quit %@", appName] action:@selector(terminate:) keyEquivalent:@"q"];

    [fileMenu addItemWithTitle:@"New note" action:@selector(openNewNote:) keyEquivalent:@"n"];
    
    NSMenu *menu = [NSMenu new];
    for (NSMenu *submenu in @[appMenu, fileMenu]) {
        NSMenuItem *item = [NSMenuItem new];
        item.title = submenu.title;
        item.submenu = submenu;
        [menu addItem:item];
    }
    
    return menu;
}

@end
