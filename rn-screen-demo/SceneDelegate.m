//
//  SceneDelegate.m
//  rn-screen-demo
//
//  Created by Da Gao on 2025/11/11.
//

#import "SceneDelegate.h"
#import "ReactNativeViewController.h"

@interface SceneDelegate ()

@end

@implementation SceneDelegate

- (void)scene:(UIScene *)scene willConnectToSession:(UISceneSession *)session options:(UISceneConnectionOptions *)connectionOptions {
    if (![scene isKindOfClass:[UIWindowScene class]]) {
        return;
    }

    UIWindowScene *windowScene = (UIWindowScene *)scene;
    self.window = [[UIWindow alloc] initWithWindowScene:windowScene];

    ReactNativeViewController *reactNativeViewController = [ReactNativeViewController new];
    reactNativeViewController.title = @"RN Home";
    UINavigationController *navigationController = [[UINavigationController alloc] initWithRootViewController:reactNativeViewController];

    self.window.rootViewController = navigationController;
    [self.window makeKeyAndVisible];
}

@end
