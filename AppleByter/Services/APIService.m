//
//  APIService.m
//  AppleByter
//
//  Created by Bogdan Tudosie on 14.11.2025.
//

#import "APIService.h"

NS_ASSUME_NONNULL_BEGIN

@implementation APIService

+ (nullable NSString*)fetchInfo {
    NSURL *url = [NSURL URLWithString:@"https://en.wikipedia.org/w/api.php?action=query&titles=Cat&prop=extracts&format=json"];
    if (!url) {
        NSLog(@"Invalid URL");
        return nil;
    }
    
    NSData *data = [NSData dataWithContentsOfURL: url];
    if (!data) return nil;
    
    NSDictionary *json = [NSJSONSerialization JSONObjectWithData: data options: 0 error: nil];
    if (!json) return nil;
    
    NSString *path = json[@"url"];
    if (!path) return nil;
    
    NSString *fullURL = [NSString stringWithFormat:@"https://cataas.com%@", path];
    return fullURL;
}

+ (nullable NSData*) fetchCatImageData {
    NSURL *url = [NSURL URLWithString:@"https://api.thecatapi.com/v1/images/search"];
    if (!url) return nil;
    
    NSData *data = [NSData dataWithContentsOfURL:url];
    return data;
}

@end

NS_ASSUME_NONNULL_END
