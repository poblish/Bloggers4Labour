//
//  PoblishSearchResultsModel.h
//  B4L
//
//  Created by Andrew Regan on 21/11/2009.
//  Copyright 2009 __MyCompanyName__. All rights reserved.
//

#import <Foundation/Foundation.h>
#import "Three20/Three20.h"
#import "ActivityItemsModel.h"

@class URLModelResponse;

@interface PoblishSearchResultsModel : TTURLRequestModel<ActivityItemsModel>
{
	URLModelResponse*	m_ResponseProcessor;
	NSUInteger		m_RecordOffset;

	bool			m_LoadedOnce;
}

@end
