//
//  ReactNativeViewController.m
//  rn-screen-demo
//
//  Created by Claude Code
//

#import "ReactNativeViewController.h"
#import "ReactNativeDelegate.h"
#import <ReactAppDependencyProvider/RCTAppDependencyProvider.h>
#if __has_include(<React_RCTAppDelegate/RCTReactNativeFactory.h>)
#import <React_RCTAppDelegate/RCTReactNativeFactory.h>
#elif __has_include(<React-RCTAppDelegate/RCTReactNativeFactory.h>)
#import <React-RCTAppDelegate/RCTReactNativeFactory.h>
#else
#import <React/RCTReactNativeFactory.h>
#endif

@interface ReactNativeViewController ()
@property (nonatomic, strong) ReactNativeDelegate *reactNativeDelegate;
@property (nonatomic, strong) RCTReactNativeFactory *reactNativeFactory;
@end

@implementation ReactNativeViewController

- (void)viewDidLoad {
    [super viewDidLoad];

    self.reactNativeDelegate = [ReactNativeDelegate new];
    self.reactNativeDelegate.dependencyProvider = [RCTAppDependencyProvider new];
    self.reactNativeFactory = [[RCTReactNativeFactory alloc] initWithDelegate:self.reactNativeDelegate];

    UIView *rootView = [self.reactNativeFactory.rootViewFactory viewWithModuleName:@"RNScreenDemo"];
    rootView.backgroundColor = [UIColor systemBackgroundColor];
    self.view = rootView;
}

@end
