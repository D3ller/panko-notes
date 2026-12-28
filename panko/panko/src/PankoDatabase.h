//
//  PankoDatabase.h
//  Panko
//
//  Created by d3ller on 28/12/2026.
//

#import <Foundation/Foundation.h>
#import <sqlite3.h>

#import "PankoNote.h"

NS_ASSUME_NONNULL_BEGIN

@interface PankoDatabase : NSObject

+ (instancetype)sharedDatabase;

- (instancetype)init NS_UNAVAILABLE;
+ (instancetype)new NS_UNAVAILABLE;

- (NSArray<PankoNote *>*) fetchNotes;
- (nullable PankoNote *)getLastNote;
- (nullable PankoNote *)getNoteById:(NSUInteger)noteId;

- (int64_t)createNewNote:(NSString*)title body:(NSString*)body;
- (BOOL) updateNoteById:(NSUInteger)noteId title:(NSString *)title body:(NSString *)body;
- (int64_t) duplicateNote:(NSUInteger)noteId;
- (BOOL) deleteNoteById:(NSUInteger)noteId;

@end

NS_ASSUME_NONNULL_END
