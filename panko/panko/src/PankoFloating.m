//
//  PankoFloating.m
//  panko
//
//  Created by d3ller on 25/12/2026.
//

#import "PankoFloating.h"
#import "PankoTextField.h"
#import "PankoButton.h"

@interface PankoFloating ()

@property (nonatomic, weak) NSTextField *textField;

@end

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
        
        self.backgroundColor = [NSColor blackColor];
        self.appearance = [NSAppearance appearanceNamed:NSAppearanceNameDarkAqua];
        
        PankoTextField *textField = [PankoTextField textFieldWithString:@""];
        textField.placeholderString = @"Untitled";
        [textField applyDefaultPankoStyle];
        
        CGFloat padding = 16;
        NSRect bounds = self.contentView.bounds;
        textField.font = [NSFont boldSystemFontOfSize:24];
        CGFloat height = textField.intrinsicContentSize.height;

        textField.frame = NSMakeRect(padding, NSHeight(bounds) - height - padding, NSWidth(bounds) - 2 * padding, height);
        [self.contentView addSubview:textField];
        
        PankoButton *commandButton = [PankoButton buttonWithImage:[NSImage imageWithSystemSymbolName:@"command" accessibilityDescription:@"Action"] target:self action:nil];
        PankoButton *browseButton  = [PankoButton buttonWithImage:[NSImage imageWithSystemSymbolName:@"square.stack.3d.down.right" accessibilityDescription:@"Browse Notes"] target:self action:nil];
        PankoButton *createNowButton = [PankoButton buttonWithImage:[NSImage imageWithSystemSymbolName:@"plus" accessibilityDescription:@"Create a new note"] target:self action:@selector(createNewNote)];
        
        for(PankoButton *button in @[commandButton, browseButton, createNowButton]) {
            [button applyStyle];
        }
        
        NSStackView *row = [NSStackView stackViewWithViews:@[commandButton, browseButton, createNowButton]];
        row.orientation = NSUserInterfaceLayoutOrientationHorizontal;
        row.alignment = NSLayoutAttributeCenterY;
        row.spacing = 4;
        row.translatesAutoresizingMaskIntoConstraints = YES;
        row.frame = NSMakeRect(0, 0, row.fittingSize.width + 10, 28);
        
        self.toolbar = [NSToolbar new];
        self.toolbarStyle = NSWindowToolbarStyleUnifiedCompact;
        
        NSTitlebarAccessoryViewController *accesory = [NSTitlebarAccessoryViewController new];
        accesory.view = row;
        accesory.layoutAttribute = NSLayoutAttributeRight;
        [self addTitlebarAccessoryViewController:accesory];
        
        self.textField = textField;
        self.initialFirstResponder = textField;
    }
    return self;
}

- (void)createNewNote {
    self.textField.stringValue = @"";
    [self makeFirstResponder:self.textField];
}

@end
