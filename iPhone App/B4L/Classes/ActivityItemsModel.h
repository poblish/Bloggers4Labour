//
//  ActivityItemsModel.h
//  B4L
//
//  Created by Andrew Regan on 21/11/2009.
//  Copyright 2009 __MyCompanyName__. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "Three20/Three20.h"

@protocol ActivityItemsModel <TTModel>

@property (nonatomic, readonly) NSArray* results;

- (id)init;

id<ActivityItemsModel> createSearchModel(void);

@end
