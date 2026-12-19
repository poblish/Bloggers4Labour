//
//  InfoViewController.m
//  B4L
//
//  Created by Andrew Regan on 23/11/2009.
//  Copyright 2009 __MyCompanyName__. All rights reserved.
//

#import "InfoViewController.h"
#import "TTStyledText.h"
#import "TTStyledTextLabel.h"

@implementation InfoViewController

/*******************************************************************************
*******************************************************************************/
- (void)loadView
{
	self.title = @"About...";
	self.view = [[[UIView alloc] initWithFrame:TTApplicationFrame()] autorelease];
	
	////////////////////////////////////////////////////////////////////////

	NSString*	thePath = [[NSBundle mainBundle] pathForResource:@"About" ofType:@"html" inDirectory:@""];
	NSString*	theFileData = [NSString stringWithContentsOfFile: thePath encoding:NSUTF8StringEncoding error:nil];
	
	TTStyledTextLabel* theLabel = [[[TTStyledTextLabel alloc] initWithFrame:self.view.bounds] autorelease];

//	theLabel.font = [UIFont systemFontOfSize:17];
	theLabel.text = [TTStyledText textFromXHTML:theFileData lineBreaks:NO URLs:YES];
	theLabel.contentInset = UIEdgeInsetsMake(10, 10, 10, 10);

	[self.view addSubview:theLabel];
}
	
@end
