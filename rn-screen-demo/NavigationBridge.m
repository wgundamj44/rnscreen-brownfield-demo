//
//  NavigationBridge.m
//  rn-screen-demo
//
//  Created by Claude Code
//

#import "NavigationBridge.h"
#import "NativeDetailViewController.h"
#import <React/RCTBridge.h>

@interface NavigationBridge ()
- (UIWindow *)activeWindow;
@end

@implementation NavigationBridge

RCT_EXPORT_MODULE();

RCT_EXPORT_METHOD(navigateToNative) {
    dispatch_async(dispatch_get_main_queue(), ^{
        UIViewController *topViewController = [self topMostViewController];

        if (topViewController) {
            NativeDetailViewController *nativeVC = [[NativeDetailViewController alloc] init];

            if (topViewController.navigationController) {
                [topViewController.navigationController pushViewController:nativeVC animated:YES];
            } else {
                UINavigationController *navController = [[UINavigationController alloc] initWithRootViewController:nativeVC];
                [topViewController presentViewController:navController animated:YES completion:nil];
            }
        }
    });
}

- (UIViewController *)topMostViewController {
    UIViewController *topController = [self activeWindow].rootViewController;

    while (true) {
        if ([topController isKindOfClass:[UINavigationController class]]) {
            UINavigationController *navController = (UINavigationController *)topController;
            UIViewController *visible = navController.visibleViewController;
            topController = visible ?: navController;
            if (topController == navController) {
                break;
            }
            continue;
        }

        if ([topController isKindOfClass:[UITabBarController class]]) {
            UITabBarController *tabBarController = (UITabBarController *)topController;
            UIViewController *selected = tabBarController.selectedViewController;
            topController = selected ?: tabBarController;
            if (topController == tabBarController) {
                break;
            }
            continue;
        }

        if (topController.presentedViewController) {
            topController = topController.presentedViewController;
            continue;
        }

        break;
    }

    return topController;
}

- (UIWindow *)activeWindow {
    for (UIScene *scene in [UIApplication sharedApplication].connectedScenes) {
        if (scene.activationState != UISceneActivationStateForegroundActive || ![scene isKindOfClass:[UIWindowScene class]]) {
            continue;
        }

        for (UIWindow *window in ((UIWindowScene *)scene).windows) {
            if (window.isKeyWindow) {
                return window;
            }
        }
    }

    return [UIApplication sharedApplication].windows.firstObject;
}

+ (BOOL)requiresMainQueueSetup {
    return YES;
}

@end
