//
//  main.m
//  B4L
//
//  Created by Andrew Regan on 15/11/2009.
//  Copyright __MyCompanyName__ 2009. All rights reserved.
//

#import <UIKit/UIKit.h>

int main(int argc, char *argv[]) {
    
    NSAutoreleasePool * pool = [[NSAutoreleasePool alloc] init];
    int retVal = UIApplicationMain(argc, argv, nil, @"B4LAppDelegate");
    [pool release];
    return retVal;
}
