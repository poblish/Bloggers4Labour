//
//  ArticleModel.h
//  B4L
//
//  Created by Andrew Regan on 22/11/2009.
//  Copyright 2009 __MyCompanyName__. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <Three20/Three20.h>

@protocol ArticleInfoModel <TTModel>

@property (nonatomic, readonly) NSArray* results;

- (id)init;

@end
