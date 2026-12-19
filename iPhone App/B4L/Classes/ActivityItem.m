//
//  ActivityItem.m
//  B4L
//
//  Created by Andrew Regan on 15/11/2009.
//  Copyright 2009 __MyCompanyName__. All rights reserved.
//

#import "NSString+HTML.h"
#import "PoblishNotifications.h"
#import "ActivityItems.h"
#import "ActivityItem.h"

@implementation ActivityItem
@synthesize m_Type, m_Title, m_PublicationDate, m_ActivityId, m_Contributor, m_Fragment, m_ActivityFeedProps, m_ResourceId;

/*******************************************************************************
*******************************************************************************/
- (id)init:(NSDictionary*) inDictionary
{
	m_Type = [inDictionary objectForKey:@"activityType"];

	if ( m_Type == nil)	// Oops, two different styles...
	{
		m_Type = [inDictionary objectForKey:@"type"];
	}
	
	////////////////////////////////////////////////////////////////////////
	
	m_Title = [inDictionary objectForKey:@"title"];

	if ([m_Title length] >=1)
	{
		m_Title = [m_Title stringByConvertingHTMLToPlainText];
	}

	////////////////////////////////////////////////////////////////////////
	
	m_PublicationDate = [NSDate dateWithTimeIntervalSince1970: ([[inDictionary objectForKey:@"timeMsecs"] longLongValue] / 1000.0)];

	////////////////////////////////////////////////////////////////////////
	
	m_Fragment = [inDictionary objectForKey:@"fragment"];

	if ([m_Fragment length] >=1)
	{
		m_Fragment = [m_Fragment stringByConvertingHTMLToPlainText];
	}
	else
	{
		m_Fragment = @"n/a";
	}
	
	////////////////////////////////////////////////////////////////////////

	m_ActivityId = [[inDictionary objectForKey:@"activityId"] longLongValue];	// For Zone results...

	if ( m_ActivityId <= 0)		// For Global Search results...
	{
		m_ActivityId = [[inDictionary objectForKey:@"articleId"] longLongValue];
	}

	m_Contributor = [inDictionary objectForKey:@"targetName"];

	////////////////////////////////////////////////////////////////////////
	
	if ([m_Type isEqualToString: @"Group"])
	{
		m_ActivityFeedProps = [NSString stringWithFormat:@"group:%@", [inDictionary objectForKey:@"groupNickname"]];
	}
	else if ([m_Type isEqualToString: @"Blog"])
	{
		m_ResourceId = [[inDictionary objectForKey:@"blogId"] longLongValue];
		m_ActivityFeedProps = [NSString stringWithFormat:@"blog:%@", [inDictionary objectForKey:@"blogDisplayName"]];
	}
	else if ([m_Type isEqualToString: @"Feed"])
	{
		m_ResourceId = [[inDictionary objectForKey:@"feedId"] longLongValue];
		m_ActivityFeedProps = [NSString stringWithFormat:@"feed:%@", [inDictionary objectForKey:@"feedDisplayName"]];
	}
	else if ([m_Type isEqualToString: @"Actor"])
	{
		m_ActivityFeedProps = [NSString stringWithFormat:@"actor:%@", [inDictionary objectForKey:@"un"]];
	}
	
	////////////////////////////////////////////////////////////////////////
	
	return self;
}

/*******************************************************************************
*******************************************************************************/
- (void) encodeWithCoder:(NSCoder*)inEncoder
{
	[inEncoder encodeObject:m_Title forKey:@"title"];
	[inEncoder encodeObject:m_Fragment forKey:@"fragment"];
	[inEncoder encodeObject:m_PublicationDate forKey:@"pubDate"];
	[inEncoder encodeObject:m_Contributor forKey:@"contributor"];
	[inEncoder encodeInt64:m_ActivityId forKey:@"activityId"];
}

/*******************************************************************************
*******************************************************************************/
- (id) initWithCoder:(NSCoder*)inDecoder
{
	if ((self = [super init]))
	{
		// NOTE: Decoded objects are auto-released and must be retained

		m_Title = [[inDecoder decodeObjectForKey:@"title"] retain];
		m_Fragment = [[inDecoder decodeObjectForKey:@"fragment"] retain];
		m_PublicationDate = [[inDecoder decodeObjectForKey:@"pubDate"] retain];
		m_Contributor = [[inDecoder decodeObjectForKey:@"contributor"] retain];
		m_ActivityId = [inDecoder decodeInt64ForKey:@"activityId"];
	}

	return self;
}

/*******************************************************************************
*******************************************************************************/
- (NSDate*)getDate
{
	return self.m_PublicationDate;
}

/*******************************************************************************
*******************************************************************************/
- (NSString*)getTitle
{
	if ([self.m_Title length] < 1)
	{
		return @"???";
	}

	return self.m_Title;
}

/*******************************************************************************
*******************************************************************************/
- (NSString*)getPoblishURL
{
	return [NSString stringWithFormat:@"http://www.poblish.org/REST/articles/%llu",[self m_ActivityId]];
}

/*******************************************************************************
 *******************************************************************************/
- (NSString*)getFragment
{
	return self.m_Fragment;
}

/*******************************************************************************
*******************************************************************************/
- (NSString*)toString:(NSDate *)inCurrDate
{    
	return SAF( self.m_Title, @" [%@]", [self getAgeString: inCurrDate]);
}

/*******************************************************************************
*******************************************************************************/
- (NSString*)getAgeString:(NSDate *)inCurrDate
{    
	NSTimeInterval	theDiff_Secs = [inCurrDate timeIntervalSinceDate: self.m_PublicationDate];

	// NSLog(@"getAgeString... = %@", [NSString stringWithFormat: @"%f", theDiff_Secs]);

	return [self getFormattedTimeDiff: ((long long)( 1000 * theDiff_Secs)) useSeconds: true useMSecs: false];
}

/*******************************************************************************
*******************************************************************************/
- (NSString*)getActivityFeedProperties
{
	return m_ActivityFeedProps;
}

/*******************************************************************************
*******************************************************************************/
+ (NSString*)getMembersString:(int) inMembers capitalise:(BOOL) inCapitalise
{
	if ( inMembers < 1)
	{
		return inCapitalise ? @"No members" : @"no members";
	}
	
	if ( inMembers == 1)
	{
		return @"1 member";
	}
	
	return [NSString stringWithFormat:@"%d members", inMembers];
}

/*******************************************************************************
*******************************************************************************/
- (void)select
{
	if ([ActivityItems isArticleType: m_Type])
	{
		[[NSNotificationCenter defaultCenter] postNotificationName:ACTIVITY_ITEMS_SELECTION_EVENT object:self];
	}
	else
	{
		[[NSNotificationCenter defaultCenter] postNotificationName:CHANNEL_ITEMS_SELECTION_EVENT object:self];
	}
}

long MSECS_IN_SECOND = 1000.0;
long MINS_IN_HR	= 60;
long HRS_IN_DAY	= 24;
long SECS_IN_MIN = 60;

/*******************************************************************************
*******************************************************************************/
- (NSString*)getFormattedTimeDiff:(long long) inDiffMSecs useSeconds: (BOOL) inUseSeconds useMSecs: (BOOL) inUseMSecs
{
	NSMutableString*	theBuf = [[NSMutableString alloc] init];

	if ( inDiffMSecs >= MSECS_IN_SECOND)
	{
		double	theSecs = inDiffMSecs / MSECS_IN_SECOND;
		
		if ( theSecs >= 60)
		{
			long	theMins = floor( theSecs / SECS_IN_MIN);
			
			theSecs -= ( theMins * SECS_IN_MIN);
			
			if ( theMins >= 60)
			{
				inUseSeconds = false;	// Don't bother with seconds any more
				
				long	theHrs = floor( theMins / MINS_IN_HR);
				
				theMins = theMins % MINS_IN_HR;
				
				if ( theHrs >= HRS_IN_DAY)
				{
					long	theDays = floor( theHrs / HRS_IN_DAY);
					
					if ( theDays == 1)
					{
						[theBuf appendString: @"1 day"];
					}
					else
					{
						ASF( theBuf, @"%ld days", theDays);
					}
					
					theHrs = theHrs % HRS_IN_DAY;
				}
				
				////////////////////////////////////////////////////
				
				if ( theHrs >= 1 && theBuf.length > 0)
				{
					[theBuf appendString: @", "];
				}
				
				////////////////////////////////////////////////////
				
				if ( theHrs == 1)
				{
					[theBuf appendString: @"1 hour"];
				}
				else if ( theHrs > 1)
				{
					ASF( theBuf, @"%ld hrs", theHrs);
				}
			}
			
			////////////////////////////////////////////////////
			
			if ( theMins >= 1 && theBuf.length > 0)
			{
				[theBuf appendString: @", "];
			}
			
			////////////////////////////////////////////////////
			
			if ( theMins == 1)
			{
				[theBuf appendString: @"1 minute"];
			}
			else if ( theMins > 1)
			{
				ASF( theBuf, @"%ld mins", theMins);
			}
		}
		
		////////////////////////////////////////////////////

		if ( inUseSeconds && theSecs > 0)
		{
			if ( theBuf.length > 0)
			{
				[theBuf appendString: @", "];
			}
			
			if (inUseMSecs)
			{
				ASF( theBuf, @"%f secs", floor(theSecs));
			}
			else
			{
				ASF( theBuf, @"%d secs", (int) theSecs);
			}
		}
	}
	else if (inUseMSecs)
	{
		ASF( theBuf, @"%ld msecs", floor(inDiffMSecs));
	}
	
	[theBuf appendString: @" ago"];

	// NSLog(@"buf... = %@", theBuf);

	return [theBuf autorelease];
}

@end
