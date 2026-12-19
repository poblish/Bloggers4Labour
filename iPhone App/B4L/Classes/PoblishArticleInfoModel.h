//
//  PoblishArticleInfoModel.h
//  B4L
//
//  Created by Andrew Regan on 22/11/2009.
//  Copyright 2009 __MyCompanyName__. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <Three20/Three20.h>
#import "ActivityItem.h"
#import "ArticleInfoModel.h"

@class URLModelResponse;

@interface PoblishArticleInfoModel : TTURLRequestModel<ArticleInfoModel>
{
	URLModelResponse*	m_ResponseProcessor;

	ActivityItem*		m_DisplayedItem;

	bool			m_LoadedOnce;
}

- (id)initWithItem:(ActivityItem*) inItem;

@end
