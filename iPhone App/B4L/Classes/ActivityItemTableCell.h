//
//  ActivityItemTableCell.h
//  B4L
//
//  Created by Andrew Regan on 22/11/2009.
//  Copyright 2009 __MyCompanyName__. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "Three20/Three20.h"
#import "ActivityItem.h"

@interface ActivityItemTableCell : TTTableMessageItem
{
	ActivityItem*	m_ActivityItem;
}

@property(nonatomic,assign) ActivityItem*	activityItem;

+ (id)itemWith:(ActivityItem*)inItem title:(NSString*)title caption:(NSString*)caption text:(NSString*)text timestamp:(NSDate*)timestamp URL:(NSString*)URL;

@end
