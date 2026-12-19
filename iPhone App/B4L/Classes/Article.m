//
//  Article.m
//  B4L
//
//  Created by Andrew Regan on 16/11/2009.
//  Copyright 2009 __MyCompanyName__. All rights reserved.
//

#import "NSString+HTML.h"
#import "Article.h"

@implementation Article

@synthesize m_Content, m_Title, m_OriginalURL;

/*******************************************************************************
*******************************************************************************/
- (id)init:(NSDictionary*) inDictionary
{
	self.m_Content = [inDictionary objectForKey:@"content"];
	self.m_Title = [[inDictionary objectForKey:@"title"] stringByConvertingHTMLToPlainText];
	self.m_OriginalURL = [[inDictionary objectForKey:@"URL"] stringByReplacingPercentEscapesUsingEncoding:NSUTF8StringEncoding];

	return self;
}

/*******************************************************************************
*******************************************************************************/
- (NSString*)getContent;
{
	return m_Content;
}

/*******************************************************************************
*******************************************************************************/
- (NSString*)getTitle;
{
	return m_Title;
}

/*******************************************************************************
*******************************************************************************/
- (NSString*)getURL;
{
	return m_OriginalURL;
}

@end