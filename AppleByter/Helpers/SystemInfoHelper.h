//
//  SystemInfoHelper.h
//  AppleByter
//
//  Created by Bogdan Tudosie on 13.11.2025.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface SystemInfoHelper : NSObject

+ (NSString *)systemVersion;
+ (NSString *)deviceName;

@end

NS_ASSUME_NONNULL_END
