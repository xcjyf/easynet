//
//  SceneDelegate.m
//  网易云仿写
//
//  Created by 王子鸣 on 2026/5/18.
//

#import "SceneDelegate.h"
#import "HomeViewController.h"
#import "MyViewController.h"
#import "FindViewController.h"
@interface SceneDelegate ()

@end

@implementation SceneDelegate


- (void)scene:(UIScene *)scene willConnectToSession:(UISceneSession *)session options:(UISceneConnectionOptions *)connectionOptions {
    
    UIWindowScene *windowScene = (UIWindowScene *)scene;
    self.window = [[UIWindow alloc] initWithWindowScene:windowScene];
    
    HomeViewController *homeVc = [[HomeViewController alloc] init];
    FindViewController *findVc = [[FindViewController alloc] init];
    MyViewController *myVc    = [[MyViewController alloc] init];
    
    UINavigationController *homeNav = [[UINavigationController alloc] initWithRootViewController:homeVc];
    UINavigationController *findNav = [[UINavigationController alloc] initWithRootViewController:findVc];
    UINavigationController *myNav   = [[UINavigationController alloc] initWithRootViewController:myVc];
    
    // 设置 TabBarItem
    homeNav.tabBarItem = [[UITabBarItem alloc] initWithTitle:@"首页" image:[UIImage systemImageNamed:@"house"] selectedImage:[UIImage systemImageNamed:@"house.fill"]];
    
    findNav.tabBarItem = [[UITabBarItem alloc] initWithTitle:@"发现" image:[UIImage systemImageNamed:@"safari"] selectedImage:[UIImage systemImageNamed:@"safari.fill"]];
    
    myNav.tabBarItem = [[UITabBarItem alloc] initWithTitle:@"我的" image:[UIImage systemImageNamed:@"person"] selectedImage:[UIImage systemImageNamed:@"person.fill"]];
    
    UITabBarController *tabBarController = [[UITabBarController alloc] init];
    tabBarController.viewControllers = @[homeNav, findNav, myNav];
    
    UITabBarAppearance *app = [[UITabBarAppearance alloc] init];
    [app configureWithOpaqueBackground];
    app.backgroundColor = [UIColor whiteColor];

    app.stackedLayoutAppearance.selected.iconColor = [UIColor systemRedColor];
    app.stackedLayoutAppearance.selected.titleTextAttributes = @{
        NSForegroundColorAttributeName : [UIColor systemRedColor]
    };

    app.stackedLayoutAppearance.normal.iconColor = [UIColor grayColor];
    app.stackedLayoutAppearance.normal.titleTextAttributes = @{
        NSForegroundColorAttributeName : [UIColor grayColor]
    };

    tabBarController.tabBar.standardAppearance = app;
    if (@available(iOS 15.0, *)) {
        tabBarController.tabBar.scrollEdgeAppearance = app;
    }

    tabBarController.tabBar.tintColor = [UIColor systemRedColor];
    
    self.window.rootViewController = tabBarController;
    [self.window makeKeyAndVisible];
    homeNav.navigationBar.translucent = NO;
    findNav.navigationBar.translucent = NO;
    myNav.navigationBar.translucent = NO;

    UIImageView *launchView = [[UIImageView alloc] initWithFrame:self.window.bounds];
    launchView.contentMode = UIViewContentModeScaleAspectFill;
    launchView.image = [UIImage imageNamed:@"launchImage"];

    [self.window addSubview:launchView];

    [UIView animateWithDuration:0.3 delay:2.0 options:UIViewAnimationOptionCurveEaseInOut animations:^{
        launchView.alpha = 0;
    } completion:^(BOOL finished) {
        [launchView removeFromSuperview];
    }];
}


- (void)sceneDidDisconnect:(UIScene *)scene {
    // Called as the scene is being released by the system.
    // This occurs shortly after the scene enters the background, or when its session is discarded.
    // Release any resources associated with this scene that can be re-created the next time the scene connects.
    // The scene may re-connect later, as its session was not necessarily discarded (see `application:didDiscardSceneSessions` instead).
}


- (void)sceneDidBecomeActive:(UIScene *)scene {
    // Called when the scene has moved from an inactive state to an active state.
    // Use this method to restart any tasks that were paused (or not yet started) when the scene was inactive.
}


- (void)sceneWillResignActive:(UIScene *)scene {
    // Called when the scene will move from an active state to an inactive state.
    // This may occur due to temporary interruptions (ex. an incoming phone call).
}


- (void)sceneWillEnterForeground:(UIScene *)scene {
    // Called as the scene transitions from the background to the foreground.
    // Use this method to undo the changes made on entering the background.
}


- (void)sceneDidEnterBackground:(UIScene *)scene {
    // Called as the scene transitions from the foreground to the background.
    // Use this method to save data, release shared resources, and store enough scene-specific state information
    // to restore the scene back to its current state.
}


@end
