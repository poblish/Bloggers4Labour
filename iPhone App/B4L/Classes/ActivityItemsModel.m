//
//  ActivityItemsModel.m
//  B4L
//
//  Created by Andrew Regan on 21/11/2009.
//  Copyright 2009 __MyCompanyName__. All rights reserved.
//

#import "ActivityItemsModel.h"
#import "PoblishSearchResultsModel.h"

/*******************************************************************************
*******************************************************************************/
id<ActivityItemsModel> createSearchModel(void)
{
	return [[[PoblishSearchResultsModel alloc] init] autorelease];
}