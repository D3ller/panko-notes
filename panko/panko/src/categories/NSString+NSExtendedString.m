//
//  NSString+NSExtendedString.m
//  Panko
//
//  Created by Corentin on 26/12/2026.
//

#import "NSString+NSExtendedString.h"

@implementation NSString (NSExtendedString)

- (NSString *) removeWhiteSpace {
    return [self stringByTrimmingCharactersInSet:NSCharacterSet.whitespaceAndNewlineCharacterSet];
}

@end
