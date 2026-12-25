//
//  PankoTextField.m
//  Panko
//
//  Created by Corentin on 25/12/2026.
//

#import "PankoTextField.h"

@implementation PankoTextField

- (BOOL)becomeFirstResponder {
    BOOL accepted = [super becomeFirstResponder];
    if(accepted) {
        NSTextView *textView = (NSTextView *)self.currentEditor;
        textView.insertionPointColor = [NSColor redColor];
    }
    return accepted;
}

- (void)applyDefaultPankoStyle {
    self.bordered = NO;
    self.focusRingType = NSFocusRingTypeNone;
    self.autoresizingMask = NSViewWidthSizable | NSViewMinYMargin;
    self.drawsBackground = NO;
}

@end
