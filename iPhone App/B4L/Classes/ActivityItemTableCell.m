//
//  ActivityItemTableCell.m
//  B4L
//
//  Created by Andrew Regan on 22/11/2009.
//  Copyright 2009 __MyCompanyName__. All rights reserved.
//

#import "ActivityItemTableCell.h"


@implementation ActivityItemTableCell

@synthesize activityItem = m_ActivityItem;

/*******************************************************************************
*******************************************************************************/
+ (id)itemWith:(ActivityItem*)inItem title:(NSString*)title caption:(NSString*)caption text:(NSString*)text timestamp:(NSDate*)timestamp URL:(NSString*)URL
{
	ActivityItemTableCell*	theCell = [[[self alloc] init] autorelease];

	theCell.activityItem = inItem;

	theCell.title = title;
	theCell.caption = caption;
	theCell.text = text;
	theCell.timestamp = timestamp;
	theCell.URL = URL;

	return theCell;
}

@end
