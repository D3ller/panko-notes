//
//  PankoNote.m
//  Panko
//
//  Created by d3ller on 28/12/2026.
//

#import "PankoNote.h"

NS_ASSUME_NONNULL_BEGIN

@implementation PankoNote

- (instancetype)initWithTitle:(NSString *)title body:(nullable NSString *)body noteId:(int)noteId {
    self = [super init];
    if(self) {
        _title = title;
        _body = body;
        _id = noteId;
    }
    return self;
}

- (NSString *)description {
    return [NSString stringWithFormat:@"Id: %lu\nTitle: %@\nBody %@", _id, _title, _body];
}

@end

NS_ASSUME_NONNULL_END
