//
//  ActivityItemsController.m
//  B4L
//
//  Created by Andrew Regan on 15/11/2009.
//  Copyright 2009 __MyCompanyName__. All rights reserved.
//

#import "ActivityItemsDS.h"
#import "ActivityItemsController.h"
#import "ActivityItemsModel.h"
#import "ActivityItemTableCell.h"
#import "ArticleDetailViewController.h"

@implementation ActivityItemsController

/*******************************************************************************
*******************************************************************************/
- (id)init
{
	if (self = [super init])
	{
		self.variableHeightRows = YES;

		// Initialize our TTTableViewDataSource and our TTModel.

		id<TTTableViewDataSource>	theDataSource = [ActivityItemsDS dataSourceWithItems:nil];

		theDataSource.model = createSearchModel();
		
		// By setting the dataSource property, the model property for this class will automatically be hooked up to point at
		// the same model that the dataSource points at, which we just instantiated above.

		self.dataSource = theDataSource;
	}
	
	return self;
}

/*******************************************************************************
*******************************************************************************/
- (void)loadView
{
	self.view = [[[UIView alloc] initWithFrame:TTApplicationFrame()] autorelease];

	self.tableView = [[[UITableView alloc] initWithFrame:TTApplicationFrame() style:UITableViewStylePlain] autorelease];
	self.tableView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;

	[self.view addSubview:self.tableView];

	/////////////////////////////////////////////////////////

	UIToolbar*	theToolbar = [UIToolbar new];

	theToolbar.barStyle = UIBarStyleBlack;
	theToolbar.translucent = YES;
	[theToolbar sizeToFit];

	CGFloat toolbarHeight = [theToolbar frame].size.height;
	CGRect mainViewBounds = self.view.bounds;
	[theToolbar setFrame:CGRectMake( CGRectGetMinX(mainViewBounds), CGRectGetMinY(mainViewBounds) + CGRectGetHeight(mainViewBounds) - (toolbarHeight * 2.0) + 2.0, CGRectGetWidth(mainViewBounds), toolbarHeight)];
	
	[self.view addSubview:theToolbar];
	
	/////////////////////////////////////////////////////////

	UIBarButtonItem*	theRefreshItem = [[UIBarButtonItem alloc] initWithBarButtonSystemItem: UIBarButtonSystemItemRefresh target:self action:@selector(handleRefresh:)];

	// theRefreshItem.style = UIBarButtonItemStylePlain;
	
	UIBarButtonItem*	theSpacerButton = [[UIBarButtonItem alloc] initWithBarButtonSystemItem: UIBarButtonSystemItemFlexibleSpace target:self action:nil];
	
	UIBarButtonItem*	theInfoButton = [[UIBarButtonItem alloc] initWithTitle:@"About..." style: UIBarButtonItemStylePlain target:self action:@selector(goToInfoPage:)];
	
	[theToolbar setItems:[NSArray arrayWithObjects: theRefreshItem, theSpacerButton, theInfoButton, nil] animated:NO];
	
	[theRefreshItem release];
	[theSpacerButton release];
	[theInfoButton release];
}

/*******************************************************************************
*******************************************************************************/
- (void)handleRefresh:(id)inSender
{
	[super reload];
}

/*******************************************************************************
*******************************************************************************/
- (void)goToInfoPage:(id)inSender
{
	[[TTNavigator navigator] openURL:@"tt://infoView" animated:NO];
}

/*******************************************************************************
*******************************************************************************/
- (void)didSelectObject:(id)inObj atIndexPath:(NSIndexPath*)inIdxPath
{
	[super didSelectObject:inObj atIndexPath:inIdxPath];

	ActivityItem*	theSelectedItem = ((ActivityItemTableCell*) inObj).activityItem;
	
	TTDINFO(@"Selected: %@", theSelectedItem);

	[[NSNotificationCenter defaultCenter] postNotificationName:@"ActivityItemsSelectionEvent" object:theSelectedItem];
}

/*******************************************************************************
*******************************************************************************/
- (void)viewDidLoad
{
	self.title = NSLocalizedString(@"Bloggers4Labour", @"B4L title");
}

/*******************************************************************************
*******************************************************************************/
- (void)dealloc
{
	[super dealloc];
}

@end

