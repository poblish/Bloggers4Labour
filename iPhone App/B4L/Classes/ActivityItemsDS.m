//
//  ActivityItemsDS.m
//  B4L
//
//  Created by Andrew Regan on 21/11/2009.
//  Copyright 2009 __MyCompanyName__. All rights reserved.
//

#import "ActivityItem.h"
#import "ActivityItemsDS.h"
#import "ActivityItemsModel.h"
#import "ActivityItemTableCell.h"

@implementation ActivityItemsDS

/*******************************************************************************
*******************************************************************************/
- (void)tableViewDidLoadModel:(UITableView *)inTableView
{
	[super tableViewDidLoadModel:inTableView];
	
	TTDINFO(@"ActivityItemsDS: Removing all objects in the table view.");

	[self.items removeAllObjects];
	
	// Construct an object that is suitable for the table view system from each SearchResult domain object that we retrieve from the TTModel.

//	NSDate *today = [[NSDate alloc] init];
	
	for ( ActivityItem* eachResult in [(id<ActivityItemsModel>)self.model results])
	{
		[self.items addObject: [ActivityItemTableCell itemWith:eachResult title:[eachResult getTitle] caption:[NSString stringWithFormat:@" ... by %@",[eachResult m_Contributor]] text:[eachResult getFragment] timestamp:[eachResult getDate] URL:@"tt://articleDetail"]];
	}

	TTDINFO(@"Added %lu search result objects", (unsigned long)[self.items count]);
}

@end
