//
//  ArticleDetailViewController.m
//  B4L
//
//  Created by Andrew Regan on 17/11/2009.
//  Copyright 2009 __MyCompanyName__. All rights reserved.
//

#import "JSON/JSON.h"
#import "SHK.h"
#import "PoblishNotifications.h"
#import "ActivityItem.h"
#import "ArticleInfoItem.h"
#import "ArticleInfoDS.h"
#import "ArticleInfoModel.h"
#import "ArticleDetailViewController.h"
#import "PoblishArticleInfoModel.h"
#import "TagControls.h"

@implementation ArticleDetailViewController

@synthesize m_DisplayedItem, m_ContentView, m_Toolbar;

/*******************************************************************************
*******************************************************************************/
- (void)loadView
{
	[[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(eventDidFire:) name:ACTIVITY_ITEMS_SELECTION_EVENT object:nil];
	[[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(eventDidFire:) name:ARTICLE_CONTENT_LOADED_EVENT object:nil];
	
	////////////////////////////////////////////////////////////////////////
	
	self.view = [[[UIView alloc] initWithFrame:TTApplicationFrame()] autorelease];
	
	////////////////////////////////////////////////////////////////////////
	
	CGRect	theTableFrame = TTApplicationFrame();
	theTableFrame.size.height = 60;
	
	self.tableView = [[[UITableView alloc] initWithFrame:theTableFrame style:UITableViewStylePlain] autorelease];
	self.tableView.autoresizingMask = UIViewAutoresizingFlexibleWidth; // | UIViewAutoresizingFlexibleHeight;

	[self.view addSubview:self.tableView];

	////////////////////////////////////////////////////////////////////////

	CGRect webFrame = TTApplicationFrame();
	webFrame.origin.y  = theTableFrame.size.height;
	webFrame.size.height -= theTableFrame.size.height;

	self.m_ContentView = [[[UIWebView alloc] initWithFrame:webFrame] autorelease];
	self.m_ContentView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
	
	[self.view addSubview:self.m_ContentView];
	
	/////////////////////////////////////////////////////////
	
	m_Toolbar = [[UIToolbar new] autorelease];
	
	m_Toolbar.barStyle = UIBarStyleBlack;
	m_Toolbar.translucent = YES;
	[m_Toolbar sizeToFit];
	
	CGFloat toolbarHeight = [m_Toolbar frame].size.height;
	CGRect mainViewBounds = self.view.bounds;
	[m_Toolbar setFrame:CGRectMake( CGRectGetMinX(mainViewBounds), CGRectGetMinY(mainViewBounds) + CGRectGetHeight(mainViewBounds) - (toolbarHeight * 2.0) + 2.0, CGRectGetWidth(mainViewBounds), toolbarHeight)];
	
	[self.view addSubview:m_Toolbar];
	
	/////////////////////////////////////////////////////////
	
	UIBarButtonItem*	theSpacerButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem: UIBarButtonSystemItemFlexibleSpace target:self action:nil];
/*
        CGRect frame = CGRectMake( CGRectGetMinX(mainViewBounds), CGRectGetMinY(mainViewBounds) + CGRectGetHeight(mainViewBounds) - (toolbarHeight * 2.0) + 2.0, CGRectGetWidth(mainViewBounds), toolbarHeight);
        UILabel *label = [[[UILabel alloc] initWithFrame:frame] autorelease];
        label.backgroundColor = [UIColor clearColor];
        label.font = [UIFont boldSystemFontOfSize:20.0];
        label.shadowColor = [UIColor colorWithWhite:0.0 alpha:0.5];
        label.textAlignment = UITextAlignmentCenter;
        label.textColor = [UIColor yellowColor];
*/

	UIBarButtonItem*	theShareButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemAction target:self action:@selector(handleShareButton)];

	UIBarButtonItem*	theInfoButton = [[UIBarButtonItem alloc] initWithTitle:@"Original Article..." style: UIBarButtonItemStylePlain target:self action:@selector(goToOriginalURL:)];
//	UIBarButtonItem*	theInfoButton = [[UIBarButtonItem alloc] initWithCustomView:label];
	
	/////////////////////////////////////////////////////////
	
	UIBarButtonItem*	theTagButton = [TagControls createAddTagButton: self];
	UIBarButtonItem*	theShowTagButton = [TagControls createShowTagsButton];

	[m_Toolbar setItems:[NSArray arrayWithObjects: theShareButton, theTagButton, theShowTagButton, theSpacerButton, theInfoButton, nil] animated:NO];
	
	[theShareButton release];
	[theSpacerButton release];
	[theInfoButton release];
}

/*******************************************************************************
*******************************************************************************/
- (void) addPoblishTag
{
	;
}

/*******************************************************************************
 *******************************************************************************/
- (void) eventDidFire:(NSNotification*)inNote
{
	if ([[inNote name] isEqualToString: ACTIVITY_ITEMS_SELECTION_EVENT])
	{
		m_DisplayedItem = [inNote object];
		
		// NSLog(@"First one got %@", m_DisplayedItem);
		
		self.title = [m_DisplayedItem getTitle];
		
		////////////////////////////////////////////////////////////////////////
		
		NSUserDefaults*		thePrefs = [NSUserDefaults standardUserDefaults];
		NSData*			theEncodedObjectData = [NSKeyedArchiver archivedDataWithRootObject:m_DisplayedItem];
		
		[thePrefs setObject:theEncodedObjectData forKey:@"lastActivityItemLoaded"];
		
		////////////////////////////////////////////////////////////////////////
		
		// Initialize our TTTableViewDataSource and our TTModel.
		
		id<TTTableViewDataSource>	theDataSource = [ArticleInfoDS dataSourceWithItems:nil];
		PoblishArticleInfoModel*	theModel = [[[PoblishArticleInfoModel alloc] initWithItem: m_DisplayedItem] autorelease];
		
		theDataSource.model = theModel;
		
		// By setting the dataSource property, the model property for this class will automatically be hooked up to point at
		// the same model that the dataSource points at, which we just instantiated above.
		
		self.dataSource = theDataSource;
	}
	else if ([[inNote name] isEqualToString: ARTICLE_CONTENT_LOADED_EVENT])
	{
		// NSLog(@"Content = %@", [inNote object]);
		
		[self.m_ContentView loadHTMLString:[inNote object] baseURL:nil];
	}
}

/*******************************************************************************
 FIXME (13 April 2011) - this is really pretty fugly
*******************************************************************************/
- (void)goToOriginalURL:(id)inSender
{
	ArticleInfoDS*	theDS = self.dataSource;

	if ([[theDS items] count] == 1)
	{
//		Article*		theArticle = [[theDS items] objectAtIndex:0];
		TTTableSubtitleItem*	theArticleInfoItem = [[theDS items] objectAtIndex:0];

		if ( theArticleInfoItem != nil)
		{
//			NSString*	theOriginalURL = [theArticle getURL];
			NSString*	theOriginalURL = [theArticleInfoItem accessoryURL];

			[[TTNavigator navigator] openURLAction:[[TTURLAction actionWithURLPath:theOriginalURL] applyAnimated:YES]];
		}
	}
}

/*******************************************************************************
*******************************************************************************/
- (void)viewDidLoad
{
	if ( m_DisplayedItem == nil)
	{
		NSUserDefaults*		thePrefs = [NSUserDefaults standardUserDefaults];
		NSData*			theEncodedData = [thePrefs objectForKey:@"lastActivityItemLoaded"];

		if ( theEncodedData != nil)
		{
			m_DisplayedItem = (ActivityItem*)[NSKeyedUnarchiver unarchiveObjectWithData:theEncodedData];

			if ( m_DisplayedItem != nil)
			{
				TTDINFO(@"Retrieved %@", m_DisplayedItem);

				////////////////////////////////////////////////////////////////////////
				
				self.title = [m_DisplayedItem getTitle];
				
				////////////////////////////////////////////////////////////////////////
				
				NSUserDefaults*		thePrefs = [NSUserDefaults standardUserDefaults];
				NSData*			theEncodedObjectData = [NSKeyedArchiver archivedDataWithRootObject:m_DisplayedItem];
				
				[thePrefs setObject:theEncodedObjectData forKey:@"lastActivityItemLoaded"];
				
				////////////////////////////////////////////////////////////////////////
				
				// Initialize our TTTableViewDataSource and our TTModel.
				
				id<TTTableViewDataSource>	theDataSource = [ArticleInfoDS dataSourceWithItems:nil];
				PoblishArticleInfoModel*	theModel = [[[PoblishArticleInfoModel alloc] initWithItem: m_DisplayedItem] autorelease];
				
				theDataSource.model = theModel;
				
				// By setting the dataSource property, the model property for this class will automatically be hooked up to point at
				// the same model that the dataSource points at, which we just instantiated above.
				
				self.dataSource = theDataSource;
			}
		}
	}
}

/*******************************************************************************
 (AGR) Needed so I can override message title!!
********************************************************************************/
- (void)showLoading:(BOOL)show
{
	if (show)
	{
		if (!self.model.isLoaded || ![self canShowModel])
		{
			TTActivityLabel*	theLabel = [[[TTActivityLabel alloc] initWithStyle:TTActivityLabelStyleBlackBezel] autorelease];
			theLabel.frame = self.view.bounds;
			theLabel.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
			theLabel.text = @"Loading...";
			self.loadingView = theLabel;
		}
	}
	else
	{
		self.loadingView = nil;
	}
}

/*******************************************************************************
********************************************************************************/
- (void)setLoadingView:(UIView*) inView 
{
	if ( inView != _loadingView)
	{
		if (_loadingView)
		{
			[_loadingView removeFromSuperview];
			TT_RELEASE_SAFELY(_loadingView);
		}
		
		_loadingView = [inView retain];
		
		if (_loadingView)
		{
			[[self view] addSubview: _loadingView];
		}
	}
}

/*******************************************************************************
*******************************************************************************/
- (void)handleShareButton
{
	ArticleInfoDS*	theDS = self.dataSource;	// Yuk!!!
	
	if ([[theDS items] count] == 1)
	{
		ArticleInfoItem*	theArticleInfoItem = [[theDS items] objectAtIndex:0];
		
		if ( theArticleInfoItem != nil)
		{
			NSString*	theArticleText = [NSString stringWithFormat:@"%@: \"%@\"", [theArticleInfoItem authorDisplayName], [theArticleInfoItem text]];

			// Create the item to share (in this example, a url)

			NSURL*		theURL = [NSURL URLWithString:[theArticleInfoItem accessoryURL]];
			SHKItem*	theItem = [SHKItem URL:theURL title:theArticleText];
		//	theItem.text = theArticleText;
		//	SHKItem*	theItem = [SHKItem text:[NSString stringWithFormat:@"\"%@\" @ %@", [theArticleInfoItem text], [theArticleInfoItem accessoryURL]]];

			// Get the ShareKit action sheet
			SHKActionSheet *actionSheet = [SHKActionSheet actionSheetForItem:theItem];
			
			// Display the action sheet
			[actionSheet showFromToolbar: m_Toolbar];
		}
	}
	
}

/*******************************************************************************
*******************************************************************************/
- (void)dealloc
{
	[[NSNotificationCenter defaultCenter] removeObserver:self name:ACTIVITY_ITEMS_SELECTION_EVENT object:nil];
	[[NSNotificationCenter defaultCenter] removeObserver:self name:ARTICLE_CONTENT_LOADED_EVENT object:nil];

	// [m_Toolbar release];

	[super dealloc];
}


@end
