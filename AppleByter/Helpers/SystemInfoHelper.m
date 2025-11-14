//
//  SystemInfoHelper.m
//  AppleByter
//
//  Created by Bogdan Tudosie on 13.11.2025.
//

#import <Foundation/Foundation.h>
#import "SystemInfoHelper.h"

@implementation SystemInfoHelper

+ (NSString *)systemVersion {
    NSProcessInfo *processInfo = [NSProcessInfo processInfo];
    return [NSString stringWithFormat:@"MacOS %@", processInfo.operatingSystemVersionString];
}

+ (NSString *)deviceName {
    NSString *computerName = [[NSHost currentHost] localizedName];
    return [NSString stringWithFormat:@"Device %@", computerName ?: @"Unknown Mac"];
}


@end
