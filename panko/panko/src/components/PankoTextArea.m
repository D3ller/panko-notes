//
//  PankoTextArea.m
//  Panko
//
//  Created by Corentin on 26/12/2026.
//

#import "PankoTextArea.h"
#import <AppKit/AppKit.h>

@implementation PankoTextArea

- (void)drawRect:(NSRect)dirtyRect {
  [super drawRect:dirtyRect];
  if (self.string.length > 0 || self.placeholder == nil)
    return;

  NSPoint origin = self.textContainerOrigin;
  origin.x += self.textContainer.lineFragmentPadding;
  [self.placeholder drawAtPoint:origin
                 withAttributes:@{
                   NSFontAttributeName : self.font,
                   NSForegroundColorAttributeName : NSColor.placeholderTextColor
                 }];
}

- (void)didChangeText {
    [super didChangeText];
    self.needsDisplay = YES;
}

- (void)setString:(NSString *)string {
    [super setString:string];
    self.needsDisplay = YES;
}

- (instancetype)init {
  self = [super init];
  if (self) {
    self.insertionPointColor = [NSColor redColor];
    self.allowsUndo = YES;
  }
  return self;
}

@end
