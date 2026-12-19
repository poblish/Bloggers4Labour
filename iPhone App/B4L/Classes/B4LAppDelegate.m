//
//  B4LAppDelegate.m
//  B4L
//
//  Created by Andrew Regan on 15/11/2009.
//  Copyright __MyCompanyName__ 2009. All rights reserved.
//

#import "Three20/Three20.h"
#import "B4LAppDelegate.h"
#import "ActivityItemsController.h"
#import "ArticleDetailViewController.h"
#import "InfoViewController.h"

@implementation B4LAppDelegate

/*******************************************************************************
*******************************************************************************/
- (void)applicationDidFinishLaunching:(UIApplication *)inApp
{    
	[[TTURLRequestQueue mainQueue] setMaxContentLength:0];		// Allow HTTP response size to be unlimited.
	
	//////////////////////////////////////////////////////////////////////////
	
	TTNavigator* navigator = [TTNavigator navigator];
//	navigator.supportsShakeToReload = YES;
	navigator.persistenceMode = TTNavigatorPersistenceModeAll;
	
	TTURLMap* map = navigator.URLMap;
//	[map from:@"*" toViewController:[ActivityItemsController class]];
	[map from:@"*" toViewController:[TTWebController class]];
	[map from:@"tt://activityItems" toViewController:[ActivityItemsController class]];
	[map from:@"tt://articleDetail" toViewController:[ArticleDetailViewController class]];
	[map from:@"tt://infoView" toViewController:[InfoViewController class]];

	if (![navigator restoreViewControllers])
	{
		[navigator openURL:@"tt://activityItems" animated:NO];
	}
}

/*******************************************************************************
*******************************************************************************/
- (BOOL)application:(UIApplication*)application handleOpenURL:(NSURL*)inURL
{
	[[TTNavigator navigator] openURL:inURL.absoluteString animated:NO];
	return YES;
}

/*******************************************************************************
*******************************************************************************/
- (void)dealloc
{
	[super dealloc];
}

@end
