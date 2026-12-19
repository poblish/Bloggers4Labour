//
//  PoblishArticleInfoModel.m
//  B4L
//
//  Created by Andrew Regan on 22/11/2009.
//  Copyright 2009 __MyCompanyName__. All rights reserved.
//

#import "PoblishArticleInfoModel.h"
#import "PoblishArticleInfoJSONResponse.h"

@implementation PoblishArticleInfoModel

/*******************************************************************************
*******************************************************************************/
- (id)initWithItem:(ActivityItem*) inItem
{
	if ((self = [super init]))
	{
		m_DisplayedItem = [inItem retain];

		m_ResponseProcessor = [[PoblishArticleInfoJSONResponse alloc] init];
		m_LoadedOnce = false;
	}
	
	return self;
}

/*******************************************************************************
 *******************************************************************************/
- (void)load:(TTURLRequestCachePolicy)inCachePolicy more:(BOOL)inMore
{
	[m_ResponseProcessor.objects removeAllObjects]; // Clear out data from previous request.

	if ( m_DisplayedItem == nil)
	{
		return;
	}

//	NSString *offset = [NSString stringWithFormat:@"%lu", (unsigned long) m_RecordOffset];

	NSString*	theURL = [m_DisplayedItem getPoblishURL];

	TTURLRequest*	theRequest = [TTURLRequest requestWithURL:theURL delegate:self];
	theRequest.cachePolicy = inCachePolicy;	// m_LoadedOnce ? inCachePolicy : TTURLRequestCachePolicyNoCache;
	theRequest.response = m_ResponseProcessor;
	theRequest.httpMethod = @"GET";
	
	TTDINFO(@"Requesting... %@", theURL);

	m_LoadedOnce = true;
	
	[theRequest send];	// Dispatch the request.
}

/*******************************************************************************
 *******************************************************************************/
- (void)reset
{
	[super reset];

	[[m_ResponseProcessor objects] removeAllObjects];
}

/*******************************************************************************
 *******************************************************************************/
- (NSArray *)results
{
	return [[[m_ResponseProcessor objects] copy] autorelease];
}

/*******************************************************************************
 *******************************************************************************/
- (NSUInteger)totalResultsAvailableOnServer
{
	return [m_ResponseProcessor totalObjectsAvailableOnServer];
}

/*******************************************************************************
 *******************************************************************************/
- (void)dealloc
{
	[m_ResponseProcessor release];
	[super dealloc];
}

@end