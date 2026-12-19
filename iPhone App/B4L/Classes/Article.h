//
//  Article.h
//  B4L
//
//  Created by Andrew Regan on 16/11/2009.
//  Copyright 2009 __MyCompanyName__. All rights reserved.
//

#import <Foundation/Foundation.h>


@interface Article : NSObject
{
	NSString*	m_Content;
	NSString*	m_Title;
	NSString*	m_OriginalURL;
}

@property(nonatomic,copy) NSString*	m_Content;
@property(nonatomic,copy) NSString*	m_Title;
@property(nonatomic,copy) NSString*	m_OriginalURL;

- (id)init:(NSDictionary*) inDictionary;
- (NSString*)getContent;
- (NSString*)getTitle;
- (NSString*)getURL;

@end
