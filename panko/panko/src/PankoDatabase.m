//
//  PankoDatabase.m
//  Panko
//
//  Created by d3ller on 28/12/2026.
//

#import <Cocoa/Cocoa.h>

#import "PankoDatabase.h"
#import "PankoApp.h"

NS_ASSUME_NONNULL_BEGIN

@interface PankoDatabase ()

@property(nonatomic, assign) sqlite3 *db;

@end

@implementation PankoDatabase

#pragma mark - Lifecycle

+ (instancetype)sharedDatabase {
    static PankoDatabase *database = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
      database = [[self alloc] init];
    });
    return database;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        NSLog(@"%s", [PankoApp databaseURL].path.UTF8String);
        if (sqlite3_open([PankoApp databaseURL].path.UTF8String, &_db) !=
            SQLITE_OK) {
            [self reportError];
            sqlite3_close(_db);
            _db = NULL;
            return nil;
        }

        if (![self createDatabase]) {
            [self reportError];
            sqlite3_close(_db);
            _db = NULL;
            return nil;
        }
    }
    return self;
}

- (BOOL)createDatabase {

    char *createTableSqlRequest = "CREATE TABLE IF NOT EXISTS notes ("
                                  "id INTEGER PRIMARY KEY AUTOINCREMENT,"
                                  "title TEXT NOT NULL,"
                                  "body TEXT NOT NULL,"
                                  "updated_at REAL NOT NULL"
                                  ");"
                                  "CREATE INDEX IF NOT EXISTS "
                                  "order_by_updated_at ON notes(updated_at)";

    if (sqlite3_exec(_db, createTableSqlRequest, NULL, NULL, NULL) !=
        SQLITE_OK) {
        return NO;
    }

    return YES;
}

- (void)dealloc {
    if (_db != NULL) {
        sqlite3_close(_db);
    }
}

#pragma mark - Read

- (NSArray<PankoNote *> *)fetchNotes {
    sqlite3_stmt *sqlStatement = NULL;
    const char *sqlRequest = "SELECT id, title, body, updated_at FROM notes "
                             "ORDER BY updated_at DESC LIMIT 1000";

    if (sqlite3_prepare_v2(_db, sqlRequest, -1, &sqlStatement, NULL) !=
        SQLITE_OK) {
        [self reportError];
        return @[];
    }

    return [self notesFromStatement:sqlStatement];
}

- (nullable PankoNote *)getLastNote {

    sqlite3_stmt *sqlStatement = NULL;
    char *sqlRequest =
        "SELECT id, title, body FROM notes ORDER BY updated_at DESC LIMIT 1";

    if (sqlite3_prepare_v2(_db, sqlRequest, -1, &sqlStatement, NULL) !=
        SQLITE_OK) {
        [self reportError];
        return nil;
    }

    return [self notesFromStatement:sqlStatement].firstObject;
}

- (nullable PankoNote *)getNoteById:(NSUInteger)noteId {

    sqlite3_stmt *sqlStatement = NULL;
    char *sqlRequest = "SELECT id, title, body FROM notes WHERE id = ? LIMIT 1";

    if (sqlite3_prepare_v2(_db, sqlRequest, -1, &sqlStatement, NULL) !=
        SQLITE_OK) {
        [self reportError];
        return nil;
    }

    sqlite3_bind_int(sqlStatement, 1, (sqlite3_int64)noteId);

    return [self notesFromStatement:sqlStatement].firstObject;
}

#pragma mark - Write

- (int64_t)createNewNote:(NSString *)title body:(NSString *)body {
    sqlite3_stmt *sqlStatement = NULL;

    char *sqlRequest =
        "INSERT INTO notes (title, body, updated_at) VALUES (?, ?, ?)";

    if (sqlite3_prepare_v2(_db, sqlRequest, -1, &sqlStatement, NULL) !=
        SQLITE_OK) {
        [self reportError];
        return NO;
    }

    sqlite3_bind_text(sqlStatement, 1, title.UTF8String, -1, SQLITE_TRANSIENT);
    sqlite3_bind_text(sqlStatement, 2, body.UTF8String, -1, SQLITE_TRANSIENT);
    sqlite3_bind_double(sqlStatement, 3, [NSDate date].timeIntervalSince1970);

    int64_t result = 0;
    if (sqlite3_step(sqlStatement) != SQLITE_DONE) {
        [self reportError];
    } else {
        result = sqlite3_last_insert_rowid(_db);
    }

    sqlite3_finalize(sqlStatement);
    return result;
}

- (BOOL)updateNoteById:(NSUInteger)noteId
                 title:(NSString *)title
                  body:(NSString *)body {
    sqlite3_stmt *sqlStatement = NULL;
    char *sqlRequest =
        "UPDATE notes SET title = ?, body = ?, updated_at = ? WHERE id = ?";

    if (sqlite3_prepare_v2(_db, sqlRequest, -1, &sqlStatement, NULL) !=
        SQLITE_OK) {
        [self reportError];
        return NO;
    }

    sqlite3_bind_text(sqlStatement, 1, title.UTF8String, -1, SQLITE_TRANSIENT);
    sqlite3_bind_text(sqlStatement, 2, body.UTF8String, -1, SQLITE_TRANSIENT);
    sqlite3_bind_double(sqlStatement, 3, [NSDate date].timeIntervalSince1970);
    sqlite3_bind_int(sqlStatement, 4, (sqlite3_int64)noteId);

    BOOL success = sqlite3_step(sqlStatement) == SQLITE_DONE;
    if (!success) {
        [self reportError];
    }

    sqlite3_finalize(sqlStatement);
    return success;
}

- (BOOL)deleteNoteById:(NSUInteger)noteId {

    sqlite3_stmt *sqlStatement = NULL;
    char *sqlRequest = "DELETE from notes WHERE id = ?";

    if (sqlite3_prepare_v2(_db, sqlRequest, -1, &sqlStatement, NULL) !=
        SQLITE_OK) {
        [self reportError];
        return NO;
    }

    sqlite3_bind_int(sqlStatement, 1, (sqlite3_int64)noteId);

    BOOL success = sqlite3_step(sqlStatement) == SQLITE_DONE;
    if (!success) {
        [self reportError];
    }

    sqlite3_finalize(sqlStatement);
    return success;
}

#pragma mark - Statement helpers

- (NSArray<PankoNote *> *)notesFromStatement:(sqlite3_stmt *)sqlStatement {
    NSMutableArray<PankoNote *> *notes =
        [[NSMutableArray<PankoNote *> alloc] init];

    while (sqlite3_step(sqlStatement) == SQLITE_ROW) {
        [notes addObject:[self noteFromStatement:sqlStatement]];
    }

    sqlite3_finalize(sqlStatement);
    return [notes copy];
}

- (PankoNote *)noteFromStatement:(sqlite3_stmt *)sqlStatement {
    const int noteId = sqlite3_column_int(sqlStatement, 0);
    const char *title = (const char *)sqlite3_column_text(sqlStatement, 1);
    const char *body = (const char *)sqlite3_column_text(sqlStatement, 2);

    PankoNote *note =
        [[PankoNote alloc] initWithTitle:[NSString stringWithUTF8String:title]
                                    body:[NSString stringWithUTF8String:body]
                                  noteId:noteId];

    return note;
}

- (int64_t)duplicateNote:(NSUInteger)noteId {
    PankoNote *note = [self getNoteById:noteId];
    if (note == nil)
        return 0;

    return [self createNewNote:note.title body:note.body];
}

#pragma mark - Errors

// must be called before sqlite3_close, the message is read from the connection
- (void)reportError {
    NSString *message = @(sqlite3_errmsg(_db));
    NSLog(@"Database error: %@", message);

    static BOOL alreadyShown = NO;
    if (alreadyShown) {
        return;
    }
    alreadyShown = YES;

    // async: runModal inside sharedDatabase would block the dispatch_once
    dispatch_async(dispatch_get_main_queue(), ^{
        NSAlert *alert = [NSAlert new];
        alert.messageText = @"Database error";
        alert.informativeText = [NSString stringWithFormat:@"%@\n\nYour notes may not be saved.", message];
        [alert addButtonWithTitle:@"Report on GitHub"];
        [alert addButtonWithTitle:@"Close"];

        if ([alert runModal] == NSAlertFirstButtonReturn) {
            [self openIssueWithMessage:message];
        }

        if (self.db == NULL) {
            [NSApp terminate:nil];
        }
    });
}

- (void)openIssueWithMessage:(NSString *)message {
    NSURLComponents *url = [NSURLComponents componentsWithString:[[PankoApp githubURL] stringByAppendingString:@"/issues/new"]];
    url.queryItems = @[
        [NSURLQueryItem queryItemWithName:@"title" value:@"Database error"],
        [NSURLQueryItem queryItemWithName:@"body" value:message],
    ];
    [NSWorkspace.sharedWorkspace openURL:url.URL];
}

@end

NS_ASSUME_NONNULL_END
