//
//  PoblishArticleInfoJSONResponse.m
//  B4L
//
//  Created by Andrew Regan on 22/11/2009.
//  Copyright 2009 __MyCompanyName__. All rights reserved.
//

#import "JSON/JSON.h"
#import "NSString+HTML.h"
#import "Article.h"
#import "PoblishArticleInfoJSONResponse.h"

@implementation PoblishArticleInfoJSONResponse

/*******************************************************************************
*******************************************************************************/
- (NSError*)request:(TTURLRequest*)inRequest processResponse:(NSHTTPURLResponse*)inResponse data:(id)inData
{
	totalObjectsAvailableOnServer = 9999;
	
	TTDINFO(@"SUCCESS: Got %d bytes of data", [inData length]);
	
	//////////////////////////////////////////////////////////////////////////////
	
	// NSLog(@"inData: %@", inData);
	
	NSString*	theString = [[NSString alloc] initWithData:inData encoding:NSUTF8StringEncoding];
	
	if ( theString == nil)	// yuk!! Not sure why we should fail with encoding problems, but it's happened...
	{
		theString = [[NSString alloc] initWithData:inData encoding:NSASCIIStringEncoding];
	}
	
	TTDINFO(@"Data -> NSString");

	//////////////////////////////////////////////////////////////////////////////
	
	SBJsonParser*	theJSONObj = [SBJsonParser new];
	NSError*	theError = nil;
	NSDictionary*	theJSONObject;

	if ([ theString rangeOfString:@"&lt;a href=\\\""].location != NSNotFound)	// (AGR) 15 May 2011. HTML is encoded? Try decoding it...
	{
		theJSONObject = [theJSONObj objectWithString:[theString stringByDecodingHTMLEntities] error:&theError];
	}
	else
	{
		theJSONObject = [theJSONObj objectWithString:theString error:&theError];
	}
	
	[theString release];

	TTDINFO(@"Parsed JSON");

	//////////////////////////////////////////////////////////////////////////////

	if ( theJSONObject != nil)
	{
		Article*	theNewArticle = [[Article alloc] init: theJSONObject];

		[self.objects addObject: theNewArticle];
		
		[theNewArticle release];
	}
	
	[theJSONObj release];
	
	TTDINFO(@"Cleaned up.");

	return nil;
}

@end
