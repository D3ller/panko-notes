//
//  PankoFloating.m
//  panko
//
//  Created by Corentin on 25/12/2026.
//

#import "PankoFloating.h"

@implementation PankoFloating

- (instancetype)init {
    
    self = [super initWithContentRect:NSMakeRect(500, 250, 400, 340) styleMask:NSWindowStyleMaskTitled | NSWindowStyleMaskClosable | NSWindowStyleMaskMiniaturizable | NSWindowStyleMaskResizable | NSWindowStyleMaskNonactivatingPanel backing:NSBackingStoreBuffered defer:NO];
    
    if(self) {
        self.delegate = self;
        self.level = NSFloatingWindowLevel;
        self.titlebarAppearsTransparent = YES;
        self.titleVisibility = NSWindowTitleHidden;
        self.movableByWindowBackground = YES;
        self.releasedWhenClosed = NO;
        [self standardWindowButton:NSWindowZoomButton].hidden = YES;
        [self center];
        self.contentMinSize = NSMakeSize(300, 250);
        self.contentMaxSize = NSMakeSize(550, 450);
        self.backgroundColor = [NSColor colorWithSRGBRed:255.0 green:255.0 blue:255.0 alpha:1];
        self.appearance = [NSAppearance appearanceNamed:NSAppearanceNameDarkAqua];
    }
    return self;
}

@end
