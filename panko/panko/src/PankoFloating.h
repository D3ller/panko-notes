//
//  PankoFloating.h
//  panko
//
//  Created by Corentin on 25/12/2026.
//

#import <Cocoa/Cocoa.h>

NS_ASSUME_NONNULL_BEGIN

@interface PankoFloating : NSPanel <NSWindowDelegate>

- (instancetype)init NS_DESIGNATED_INITIALIZER;

- (instancetype)initWithContentRect:(NSRect)contentRect styleMask:(NSWindowStyleMask)style backing:(NSBackingStoreType)backingStoreType defer:(BOOL)flag NS_UNAVAILABLE;

- (instancetype)initWithContentRect:(NSRect)contentRect styleMask:(NSWindowStyleMask)style backing:(NSBackingStoreType)backingStoreType defer:(BOOL)flag screen:(nullable NSScreen *)screen NS_UNAVAILABLE;

@end

NS_ASSUME_NONNULL_END
