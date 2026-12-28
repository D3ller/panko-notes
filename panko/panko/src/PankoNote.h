//
//  PankoNote.h
//  Panko
//
//  Created by d3ller on 28/12/2026.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface PankoNote : NSObject

@property (nonatomic, assign) NSUInteger id;
@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy, nullable) NSString *body;

- (instancetype)init NS_UNAVAILABLE;
- (instancetype)initWithTitle:(NSString*)title body:(nullable NSString*)body noteId:(int)noteId NS_DESIGNATED_INITIALIZER;

@end

NS_ASSUME_NONNULL_END
