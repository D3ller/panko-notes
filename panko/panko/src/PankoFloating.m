//
//  PankoFloating.m
//  panko
//
//  Created by d3ller on 25/12/2026.
//

#import "PankoTheme.h"

#import "PankoDatabase.h"

#import "PankoButton.h"
#import "PankoFloating.h"
#import "PankoTextArea.h"
#import "PankoTextField.h"

#import "NSString+NSExtendedString.h"

@interface PankoFloating () <NSTextFieldDelegate, NSTextViewDelegate>

@property(nonatomic, weak) PankoTextField *textField;
@property(nonatomic, weak) PankoTextArea *textArea;
@property(nonatomic, assign) int64_t currentNoteId;

- (void)resetField;

@end

@implementation PankoFloating

#pragma mark - Setup

- (instancetype)init {

    self = [super initWithContentRect:NSMakeRect(500, 250, 400, 340)
                            styleMask:NSWindowStyleMaskTitled |
                                      NSWindowStyleMaskClosable |
                                      NSWindowStyleMaskMiniaturizable |
                                      NSWindowStyleMaskResizable |
                                      NSWindowStyleMaskNonactivatingPanel
                              backing:NSBackingStoreBuffered
                                defer:NO];

    if (self) {

        self.delegate = self;
        self.level = NSFloatingWindowLevel;
        self.titlebarAppearsTransparent = YES;
        self.titleVisibility = NSWindowTitleHidden;
        self.movableByWindowBackground = YES;
        self.releasedWhenClosed = NO;

        [self standardWindowButton:NSWindowZoomButton].hidden = YES;
        [self standardWindowButton:NSWindowMiniaturizeButton].hidden = YES;
        [self center];

        self.contentMinSize = NSMakeSize(300, 250);
        self.contentMaxSize = NSMakeSize(550, 450);

        self.backgroundColor = [NSColor blackColor];
        self.appearance =
            [NSAppearance appearanceNamed:NSAppearanceNameDarkAqua];

        PankoTextField *textField = [PankoTextField textFieldWithString:@""];
        textField.placeholderString = @"Untitled";
        [textField applyDefaultPankoStyle];

        NSRect bounds = self.contentView.bounds;

        textField.font = [NSFont boldSystemFontOfSize:24];
        CGFloat height = textField.intrinsicContentSize.height;

        textField.frame =
            NSMakeRect(PANKO_PADDING, NSHeight(bounds) - height - PANKO_PADDING,
                       NSWidth(bounds) - 2 * PANKO_PADDING, height);
        [self.contentView addSubview:textField];

        NSScrollView *scroll = [PankoTextArea scrollableTextView];
        scroll.autoresizingMask = NSViewWidthSizable | NSViewHeightSizable;
        PankoTextArea *textArea = scroll.documentView;
        scroll.frame = NSMakeRect(PANKO_PADDING, PANKO_PADDING,
                                  NSWidth(bounds) - 2 * PANKO_PADDING,
                                  NSMinY(textField.frame) - 16 - PANKO_PADDING);
        textArea.string = @"";
        textArea.placeholder = @"Write something";
        textArea.font = [NSFont systemFontOfSize:16];
        scroll.drawsBackground = NO;
        textArea.drawsBackground = NO;

        [self.contentView addSubview:scroll];
        self.textArea = textArea;

        self.toolbar = [NSToolbar new];
        self.toolbarStyle = NSWindowToolbarStyleUnifiedCompact;

        NSTitlebarAccessoryViewController *accesory =
            [NSTitlebarAccessoryViewController new];
        accesory.view = [self createNavbar];
        accesory.layoutAttribute = NSLayoutAttributeRight;
        [self addTitlebarAccessoryViewController:accesory];

        self.textField = textField;
        textField.delegate = self;
        textArea.delegate = self;
        self.initialFirstResponder = textField;
    }
    return self;
}

- (NSStackView *)createNavbar {
    PankoButton *commandButton = [PankoButton
        buttonWithImage:[NSImage imageWithSystemSymbolName:@"command"
                                  accessibilityDescription:@"Action"]
                 target:self
                 action:@selector(openCommandMenu:)];
    PankoButton *browseButton = [PankoButton
        buttonWithImage:
            [NSImage imageWithSystemSymbolName:@"square.stack.3d.down.right"
                      accessibilityDescription:@"Browse Notes"]
                 target:self
                 action:@selector(openBrowseMenu:)];
    PankoButton *createNowButton = [PankoButton
        buttonWithImage:[NSImage imageWithSystemSymbolName:@"plus"
                                  accessibilityDescription:@"Create a new note"]
                 target:self
                 action:@selector(createNewNote)];

    for (PankoButton *button in
         @[ commandButton, browseButton, createNowButton ]) {
        [button applyStyle];
    }

    NSStackView *row = [NSStackView
        stackViewWithViews:@[ commandButton, browseButton, createNowButton ]];
    row.orientation = NSUserInterfaceLayoutOrientationHorizontal;
    row.alignment = NSLayoutAttributeCenterY;
    row.spacing = 4;
    row.translatesAutoresizingMaskIntoConstraints = YES;
    row.frame = NSMakeRect(0, 0, row.fittingSize.width + 10, 28);

    return row;
}

#pragma mark - Notes

- (void)createNewNote {
    [self saveNote];
    [self resetField];
    [self makeFirstResponder:self.textField];
}

- (void)openNote:(PankoNote *)note {
    [self saveNote];
    self.currentNoteId = note.id;
    self.textField.stringValue = note.title;
    self.textArea.string = note.body;
    [self.textArea.undoManager removeAllActions];
}

- (void)saveNote {
    [NSObject cancelPreviousPerformRequestsWithTarget:self
                                             selector:@selector(autosave)
                                               object:nil];
    NSUInteger currentNoteId = self.currentNoteId;
    NSString *title = self.textField.stringValue;
    NSString *body = self.textArea.string;

    if ([self isNoteVoid]) {
        [[PankoDatabase sharedDatabase] deleteNoteById:currentNoteId];
        self.currentNoteId = 0;
        return;
    }

    if (currentNoteId == 0) {
        self.currentNoteId =
            [[PankoDatabase sharedDatabase] createNewNote:title body:body];
    } else {

        [[PankoDatabase sharedDatabase] updateNoteById:currentNoteId
                                                 title:title
                                                  body:body];
    }
}

- (void)resetField {
    self.currentNoteId = 0;
    self.textField.stringValue = @"";
    self.textArea.string = @"";
    [self.textArea.undoManager removeAllActions];
}

- (BOOL)isNoteVoid {
    if ([[self.textField.stringValue removeWhiteSpace] isEqualToString:@""] &&
        [[self.textArea.string removeWhiteSpace] isEqualToString:@""]) {
        return YES;
    }
    return NO;
}

#pragma mark - Menus

- (void)openCommandMenu:(NSButton *)sender {
    NSMenu *menu = [NSMenu new];
    [menu addItemWithTitle:@"Create new note"
                    action:@selector(createNewNote)
             keyEquivalent:@"n"]
        .target = self;
    NSMenuItem *duplicateItem = [menu addItemWithTitle:@"Duplicate"
                                                action:@selector(duplicateNote:)
                                         keyEquivalent:@"d"];
    duplicateItem.target = self;
    duplicateItem.representedObject = @(self.currentNoteId);
    [menu addItemWithTitle:@"Pin" action:nil keyEquivalent:@"p"];
    [menu addItem:[NSMenuItem separatorItem]];

    CGFloat y = sender.isFlipped ? NSMaxY(sender.bounds) + PANKO_SUB_MENU_Y
                                 : -PANKO_SUB_MENU_Y;
    [menu popUpMenuPositioningItem:nil
                        atLocation:NSMakePoint(0, y)
                            inView:sender];
}

- (void)openBrowseMenu:(NSButton *)sender {
    NSMenu *menu = [NSMenu new];

    NSArray<PankoNote *> *notes = [[PankoDatabase sharedDatabase] fetchNotes];
    NSPredicate *predicate = [NSPredicate
        predicateWithFormat:@"title.length > 0 OR body.length > 0"];
    NSArray<PankoNote *> *filteredNotes =
        [notes filteredArrayUsingPredicate:predicate];

    for (PankoNote *note in filteredNotes) {
        NSString *title = note.title.length > 0 ? note.title : @"Untitled";
        if (title.length > 8) {
            title = [title substringToIndex:8];
        }

        NSMenuItem *item = [menu addItemWithTitle:title
                                           action:@selector(openNoteById:)
                                    keyEquivalent:@""];
        item.target = self;
        item.representedObject = note;
    }

    CGFloat y = sender.isFlipped ? NSMaxY(sender.bounds) + PANKO_SUB_MENU_Y
                                 : -PANKO_SUB_MENU_Y;
    [menu popUpMenuPositioningItem:nil
                        atLocation:NSMakePoint(0, y)
                            inView:sender];
}

- (BOOL)openNoteById:(NSMenuItem *)sender {
    PankoNote *senderNote = sender.representedObject;
    if (senderNote.id == self.currentNoteId)
        return NO;
    PankoNote *newNote =
        [[PankoDatabase sharedDatabase] getNoteById:senderNote.id];

    if (newNote != nil) {
        [self openNote:newNote];
        return YES;
    }

    return NO;
}

- (void)duplicateNote:(NSMenuItem *)sender {
    [self saveNote];

    if (self.currentNoteId == 0)
        return;

    int64_t duplicateNoteId =
        [[PankoDatabase sharedDatabase] duplicateNote:self.currentNoteId];
    if (duplicateNoteId == 0)
        return;
    PankoNote *note =
        [[PankoDatabase sharedDatabase] getNoteById:duplicateNoteId];
    if (note != nil) {
        [self openNote:note];
    }
}

#pragma mark - Delegates

- (BOOL)windowShouldClose:(NSWindow *)sender {
    [self saveNote];
    return YES;
}

- (BOOL)control:(NSControl *)control
               textView:(NSTextView *)textView
    doCommandBySelector:(SEL)commandSelector {
    if (control == self.textField &&
        (commandSelector == @selector(insertNewline:) ||
         commandSelector == @selector(moveDown:) ||
         commandSelector == @selector(insertTab:))) {
        [self makeFirstResponder:self.textArea];
        return YES;
    }
    NSLog(@"%@", NSStringFromSelector(commandSelector));
    return NO;
}

- (void)scheduleSave {
    [NSObject cancelPreviousPerformRequestsWithTarget:self
                                             selector:@selector(autosave)
                                               object:nil];
    [self performSelector:@selector(autosave) withObject:nil afterDelay:0.5];
}

- (void)autosave {
    if ([self isNoteVoid])
        return;
    [self saveNote];
}

- (void)controlTextDidChange:(NSNotification *)notification {
    [self scheduleSave];
}

- (void)textDidChange:(NSNotification *)notification {
    [self scheduleSave];
}

@end
