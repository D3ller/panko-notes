//
//  PankoButton.m
//  Panko
//
//  Created by Corentin on 25/12/2026.
//

#import "PankoButton.h"

@implementation PankoButton

- (NSEdgeInsets)alignmentRectInsets {
    return NSEdgeInsetsZero;
}

- (void)applyStyle {
    self.bordered = NO;
    self.wantsLayer = YES;
    self.layer.cornerRadius = 10;
    self.layer.backgroundColor = [NSColor colorWithSRGBRed:0.078
                                                     green:0.078
                                                      blue:0.078
                                                     alpha:1].CGColor;
    [self.widthAnchor constraintEqualToConstant:28].active = YES;
    [self.heightAnchor constraintEqualToConstant:28].active = YES;
    self.symbolConfiguration = [NSImageSymbolConfiguration configurationWithPointSize:15 weight:NSFontWeightRegular];
}

@end
