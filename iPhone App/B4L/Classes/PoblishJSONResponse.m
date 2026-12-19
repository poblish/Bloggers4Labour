//
//  PoblishJSONResponse.m
//  B4L
//
//  Created by Andrew Regan on 21/11/2009.
//  Copyright 2009 __MyCompanyName__. All rights reserved.
//

#import <JSON/JSON.h>
#import "ActivityItem.h"
#import "PoblishJSONResponse.h"

@implementation PoblishJSONResponse

/*******************************************************************************
*******************************************************************************/
- (NSError*)request:(TTURLRequest*)inRequest processResponse:(NSHTTPURLResponse*)inResponse data:(id)inData
{
	totalObjectsAvailableOnServer = 9999;

	TTDINFO(@"PoblishJSONResponse: Succeeded! Received %d bytes of data", [inData length]);
	
	//////////////////////////////////////////////////////////////////////////////
	
	// NSLog(@"inData: %@", inData);
	
	NSString*	theString = [[NSString alloc] initWithData:inData encoding:NSUTF8StringEncoding];
	
	if ( theString == nil)	// yuk!! Not sure why we should fail with encoding problems, but it's happened...
	{
		theString = [[NSString alloc] initWithData:inData encoding:NSASCIIStringEncoding];
	}
	
	// NSLog(@"theString: %@", theString);
	
	//////////////////////////////////////////////////////////////////////////////
	
	SBJSON*		theJSONObj = [[SBJSON alloc] init];
	NSError*	theError = nil;
	NSDictionary*	theJSONResults = [theJSONObj objectWithString:theString error:&theError];
	
	// NSLog(@"theJSONResults: %@, %@", theJSONResults, theError);
	
	[theString release];
	
	//////////////////////////////////////////////////////////////////////////////
	
	NSEnumerator*	theItr = [theJSONResults objectEnumerator];
	NSDictionary*	eachActivityItem;
	
//	m_ActivityItems = [[NSMutableArray alloc] init];
	
//	int	theIndex = 0;
	
	while( eachActivityItem = [theItr nextObject])
	{
		[self.objects addObject:[[ActivityItem alloc] init: eachActivityItem]];
	}
	
	// NSLog(@"--> %@", m_ActivityItems);
	
	[theJSONObj release];

	return nil;
}

@end
