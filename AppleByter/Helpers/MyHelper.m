//
//  MyHelper.m
//  AppleByter
//
//  Created by Bogdan Tudosie on 13.11.2025.
//

#import <Foundation/Foundation.h>
#import "MyHelper.h"

@implementation MyHelper

+(NSString *) formattedDate {
    NSDateFormatter *fmt = [[NSDateFormatter alloc] init];
    [fmt setDateStyle:NSDateFormatterMediumStyle];
    return [fmt stringFromDate:[NSDate date]];
}

@end
