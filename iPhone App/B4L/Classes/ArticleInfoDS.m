//
//  ArticleInfoDS.m
//  B4L
//
//  Created by Andrew Regan on 22/11/2009.
//  Copyright 2009 __MyCompanyName__. All rights reserved.
//

#import "PoblishNotifications.h"
#import "ArticleInfoDS.h"
#import "Article.h"
#import "ArticleInfoModel.h"
#import "ArticleInfoItem.h"

@implementation ArticleInfoDS

/*******************************************************************************
*******************************************************************************/
- (void)tableViewDidLoadModel:(UITableView *)inTableView
{
	[super tableViewDidLoadModel:inTableView];
	
	TTDINFO(@"Clearing...");
	
	[self.items removeAllObjects];

	for ( Article* theArticle in [(id<ArticleInfoModel>)self.model results])
	{
		// NSLog(@"Got Article: %@", theArticle);

		[self.items addObject:[ArticleInfoItem itemWithText:[theArticle getTitle] subtitle:[theArticle getURL] URL:nil accessoryURL:[theArticle getURL]]];

		// [self.items addObject:[TTTableMessageItem itemWithTitle: [theArticle getTitle] caption: @"Poo" text: @"Cocks" timestamp:nil URL:nil ]];

		[[NSNotificationCenter defaultCenter] postNotificationName:ARTICLE_CONTENT_LOADED_EVENT object:[theArticle getContent]];

		break;
	}
}

@end