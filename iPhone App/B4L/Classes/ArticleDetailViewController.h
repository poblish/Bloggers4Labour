//
//  ArticleDetailViewController.h
//  B4L
//
//  Created by Andrew Regan on 17/11/2009.
//  Copyright 2009 __MyCompanyName__. All rights reserved.
//

#import <UIKit/UIKit.h>
#import <Three20/Three20.h>
#import "TagZoneOrFeedEnabled.h"
#import "ActivityItem.h"

@interface ArticleDetailViewController : TTTableViewController<TagZoneOrFeedEnabled>
{
	IBOutlet UIWebView*	m_ContentView;
	UIToolbar*		m_Toolbar;

	ActivityItem*		m_DisplayedItem;
}

@property (nonatomic,retain) UIWebView*		m_ContentView;
@property (nonatomic,retain) ActivityItem*	m_DisplayedItem;
@property (nonatomic,retain) UIToolbar*		m_Toolbar;

- (void)goToOriginalURL:(id)inSender;
- (void)handleShareButton;

@end
