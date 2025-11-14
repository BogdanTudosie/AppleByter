//
//  APIService.h
//  AppleByter
//
//  Created by Bogdan Tudosie on 14.11.2025.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface APIService : NSObject

+ (nullable NSString *)fetchInfo;
+ (nullable NSData *)fetchCatImageData;

@end

NS_ASSUME_NONNULL_END
