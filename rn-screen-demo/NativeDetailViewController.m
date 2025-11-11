//
//  NativeDetailViewController.m
//  rn-screen-demo
//
//  Created by Claude Code
//

#import "NativeDetailViewController.h"

@implementation NativeDetailViewController

- (void)viewDidLoad {
    [super viewDidLoad];

    self.view.backgroundColor = [UIColor systemGrayColor];
    self.title = @"Native Detail Screen";

    // Add a label
    UILabel *label = [[UILabel alloc] init];
    label.text = @"This is a Native iOS View Controller";
    label.textAlignment = NSTextAlignmentCenter;
    label.font = [UIFont boldSystemFontOfSize:20];
    label.textColor = [UIColor whiteColor];
    label.numberOfLines = 0;
    label.translatesAutoresizingMaskIntoConstraints = NO;

    [self.view addSubview:label];

    // Center the label
    [NSLayoutConstraint activateConstraints:@[
        [label.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [label.centerYAnchor constraintEqualToAnchor:self.view.centerYAnchor],
        [label.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:20],
        [label.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-20]
    ]];
}

@end
