//
//  ActivityItem.h
//  B4L
//
//  Created by Andrew Regan on 15/11/2009.
//  Copyright 2009 __MyCompanyName__. All rights reserved.
//

#import <Foundation/Foundation.h>

#define AS(A,B)		[(A) stringByAppendingString:(B)]
#define SAF(A,B,C)	[(A) stringByAppendingFormat:(B),(C)]
#define ASF(A,B,C)	[(A) appendString: [NSMutableString stringWithFormat:(B),(C)]];

@interface ActivityItem : NSObject <NSCoding>
{
	NSString*	m_Type;
	NSString*	m_Title;
	NSDate*		m_PublicationDate;
	long long	m_ActivityId;
	NSString*	m_Contributor;
	NSString*	m_Fragment;
	NSString*	m_EncodedDisplayName;
	NSString*	m_ActivityFeedProps;

	long long	m_ResourceId;	// (AGR) 26 April 2011. Yuk...
}

@property(nonatomic,copy) NSString*	m_Type;
@property(nonatomic,copy) NSString*	m_Title;
@property(nonatomic,copy) NSDate*	m_PublicationDate;
@property(nonatomic) long long		m_ActivityId;
@property(nonatomic,copy) NSString*	m_Contributor;
@property(nonatomic,copy) NSString*	m_Fragment;
@property(nonatomic,copy) NSString*	m_EncodedDisplayName;
@property(nonatomic,copy) NSString*	m_ActivityFeedProps;
@property(nonatomic) long long		m_ResourceId;

+ (NSString*)getMembersString:(int) inMembers capitalise:(BOOL) inCapitalise;

- (id)init:(NSDictionary*) inDictionary;
- (NSDate*)getDate;
- (NSString*)getTitle;
- (NSString*)getFragment;
- (NSString*)toString:(NSDate *)inCurrDate;
- (NSString*)getAgeString:(NSDate *)inCurrDate;
- (NSString*)getFormattedTimeDiff:(long long) inDiffMSecs useSeconds: (BOOL) inUseSeconds useMSecs: (BOOL) inUseMSecs;
- (NSString*)getPoblishURL;
- (NSString*)getActivityFeedProperties;

- (void)select;

@end
