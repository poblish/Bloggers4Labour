//
//  PoblishSearchResultsModel.m
//  B4L
//
//  Created by Andrew Regan on 21/11/2009.
//  Copyright 2009 __MyCompanyName__. All rights reserved.
//

#import "PoblishSearchResultsModel.h"
#import "PoblishJSONResponse.h"

@implementation PoblishSearchResultsModel

/*******************************************************************************
*******************************************************************************/
- (id)init
{
	m_ResponseProcessor = [[PoblishJSONResponse alloc] init];
	m_RecordOffset = 0;
	m_LoadedOnce = false;

	return self;
}

/*******************************************************************************
*******************************************************************************/
- (void)load:(TTURLRequestCachePolicy)inCachePolicy more:(BOOL)inMore
{
	if (inMore)
	{
		m_RecordOffset += 20;
	}
	else
	{
		[m_ResponseProcessor.objects removeAllObjects]; // Clear out data from previous request.
	}
	
//	NSString *offset = [NSString stringWithFormat:@"%lu", (unsigned long) m_RecordOffset];

	TTURLRequest*	theRequest = [TTURLRequest requestWithURL:@"http://www.poblish.org/poblish2/REST/feed/?props=group:labourPartyUK:ARTICLE;&maxEntries=20&wantFragments=true" delegate:self];
	theRequest.cachePolicy = m_LoadedOnce ? inCachePolicy : TTURLRequestCachePolicyNoCache;
	theRequest.response = m_ResponseProcessor;
	theRequest.httpMethod = @"GET";
	
	m_LoadedOnce = true;

	[theRequest send];	// Dispatch the request.
}

/*******************************************************************************
*******************************************************************************/
- (void)reset
{
	[super reset];
	m_RecordOffset = 0;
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
