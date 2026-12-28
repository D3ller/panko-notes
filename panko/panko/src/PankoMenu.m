//
//  PankoMenu.m
//  panko
//
//  Created by d3ller on 25/12/2026.
//
#import <AppKit/AppKit.h>

#import "PankoMenu.h"
#import "PankoApp.h"

#import "AppDelegate.h"

@implementation PankoMenu

+ (NSMenu *)menu {
    NSString *appName = [PankoApp appName];
    NSMenu *appMenu  = [[NSMenu alloc] initWithTitle:[NSString stringWithUTF8String:appName.UTF8String]];
    NSMenu *fileMenu = [[NSMenu alloc] initWithTitle:@"File"];
    NSMenu *editMenu = [[NSMenu alloc] initWithTitle:@"Edit"];

    [appMenu addItemWithTitle:@"About Panko" action:@selector(orderFrontStandardAboutPanel:) keyEquivalent:@""];
    [appMenu addItemWithTitle:[NSString stringWithFormat:@"Quit %@", appName] action:@selector(terminate:) keyEquivalent:@"q"];

    [fileMenu addItemWithTitle:@"New note" action:@selector(openNewNote:) keyEquivalent:@"n"];

    [editMenu addItemWithTitle:@"Undo" action:@selector(undo:) keyEquivalent:@"z"];
    [editMenu addItemWithTitle:@"Redo"
                        action:@selector(redo:)
                 keyEquivalent:@"Z"];

    [editMenu addItem:[NSMenuItem separatorItem]];

    [editMenu addItemWithTitle:@"Select all"
                        action:@selector(selectAll:)
                 keyEquivalent:@"a"];
    [editMenu addItemWithTitle:@"Copy"
                        action:@selector(copy:)
                 keyEquivalent:@"c"];
    [editMenu addItemWithTitle:@"Cut"
                        action:@selector(cut:)
                 keyEquivalent:@"x"];
    [editMenu addItemWithTitle:@"Paste" action:@selector(paste:) keyEquivalent:@"v"];

    NSMenu *menu = [NSMenu new];
    for (NSMenu *submenu in @[appMenu, fileMenu, editMenu]) {
        NSMenuItem *item = [NSMenuItem new];
        item.title = submenu.title;
        item.submenu = submenu;
        [menu addItem:item];
    }

    return menu;
}

@end
