//
//  MenuViewController.m
//  网易云仿写
//
//  Created by 王子鸣 on 2026/5/25.
//

#import "MenuViewController.h"
#import "Masonry/Masonry.h"
#import "MyViewController.h"
@interface MenuViewController () <UITableViewDelegate, UITableViewDataSource>
@property (nonatomic, strong) UIView *headerview;
@property (nonatomic, strong) UIButton *name;
@property (nonatomic, strong) UIImageView *vip;
@property (nonatomic, strong) UITableView *kcell;
@property (nonatomic, strong) NSArray *titles;
@property (nonatomic, strong) UIButton *light;
@end

@implementation MenuViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor systemBackgroundColor];
    [self sethead];
}

- (void) sethead {
    self.headerview = [[UIView alloc] init];
    self.headerview.backgroundColor = [UIColor systemBackgroundColor];
    self.headerview.frame = CGRectMake(0, 0, self.view.frame.size.width, 50);
    [self.view addSubview: self.headerview];
    UIImageView *head = [[UIImageView alloc] initWithFrame:CGRectMake(20, 0, 40, 40)];
    head.tag = 1000;
    head.layer.cornerRadius = 20;
    head.clipsToBounds = YES;
    head.image = [UIImage imageNamed:@"23.jpg"];
    [self.headerview addSubview:head];
    self.name = [[UIButton alloc] init];
    self.name.frame = CGRectMake(50, 0, self.view.frame.size.width - 200, 40);
    [self.name setTitle:@"星辰即远方>" forState:UIControlStateNormal];
    [self.name setTitleColor:[UIColor labelColor] forState:UIControlStateNormal];
    [self.name addTarget:self action:@selector(nameClick) forControlEvents:UIControlEventTouchUpInside];
    [self.headerview addSubview:self.name];
    
    self.vip = [[UIImageView alloc] initWithFrame:CGRectMake(20, 60, self.view.frame.size.width - 120, 150)];
    self.vip.image = [UIImage imageNamed:@"24.jpg"];
    [self.view addSubview: self.vip];
    
    self.titles = @[ @"我的消息", @"我的云贝", @"装扮中心", @"创作者中心", @"最近播放", @"定时关闭", @"商城", @"云村有票", @"云推歌", @"我的客服", @"深色模式"];
    
    self.kcell = [[UITableView alloc] initWithFrame:CGRectMake(0, 230, self.view.frame.size.width, self.view.frame.size.height - 230) style:UITableViewStylePlain];
    self.kcell.delegate = self;
    self.kcell.dataSource = self;
    [self.kcell registerClass:[UITableViewCell class] forCellReuseIdentifier:@"cell"];
    self.kcell.contentInset = UIEdgeInsetsMake(0, 0, 180, 0);
    [self.view addSubview:self.kcell];
    self.kcell.scrollIndicatorInsets = UIEdgeInsetsMake(0, 0, 180, 0);
    
}

- (NSInteger)tableView:(UITableView *)tableView
 numberOfRowsInSection:(NSInteger)section {

    return self.titles.count;
}

-(UITableViewCell* )tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell* cell = [tableView dequeueReusableCellWithIdentifier:@"cell" forIndexPath:indexPath];
    cell.textLabel.text = self.titles[indexPath.row];
    cell.accessoryType = UITableViewCellAccessoryDisclosureIndicator;
    for (UIView *view in cell.contentView.subviews) {
        if (view.tag == 999) {
            [view removeFromSuperview];
        }
    }
    NSString* imageName;
    switch (indexPath.row) {
        case 0:
            imageName = @"envelope";
            break;
        case 1:
            imageName = @"cloud";
            break;
        case 2:
            imageName = @"tshirt";
            break;
        case 3:
            imageName = @"lightbulb";
            break;
        case 4:
            imageName = @"clock";
            break;;
        case 5:
            imageName = @"timer";
            break;
        case 6:
            imageName = @"bag";
            break;
        case 7:
            imageName = @"ticket";
            break;
        case 8:
            imageName = @"flame";
            break;
        case 9:
            imageName = @"headphones.over.ear";
            break;
        case 10:
            imageName = @"moon.fill";
            break;
        default:
            imageName = @"questionmark";
            break;
    }
    if (indexPath.row == 10) {
        
        UISwitch *modeSwitch = [[UISwitch alloc] initWithFrame:CGRectZero];
        modeSwitch.tag = 999;
        modeSwitch.on = (self.view.window.overrideUserInterfaceStyle == UIUserInterfaceStyleDark);//判断现在的颜色
        
        [modeSwitch addTarget:self action:@selector(changeSwitch:) forControlEvents:UIControlEventValueChanged];
        
        modeSwitch.center = CGPointMake(self.view.frame.size.width - 60, 30);
        
        [cell.contentView addSubview:modeSwitch];
        
        cell.accessoryType = UITableViewCellAccessoryNone;
    }
    UIImage *icon = [UIImage systemImageNamed:imageName];
    cell.imageView.image = icon;
    cell.imageView.tintColor = [UIColor labelColor];
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    NSLog(@"点击了：%@", self.titles[indexPath.row]);
}

- (void)changeMode {

    UIWindow *window = UIApplication.sharedApplication.windows.firstObject;

    if (window.overrideUserInterfaceStyle == UIUserInterfaceStyleDark) {

        window.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;

        [self.light setTitle:@"切换深色模式" forState:UIControlStateNormal];

    } else {

        window.overrideUserInterfaceStyle = UIUserInterfaceStyleDark;
        [self.light setTitle:@"切换浅色模式" forState:UIControlStateNormal];
    }
}

- (void)changeSwitch:(UISwitch *)sender {
    
    UIWindow *window = UIApplication.sharedApplication.windows.firstObject;
    
    if (sender.isOn) {
        window.overrideUserInterfaceStyle = UIUserInterfaceStyleDark;
    } else {
        window.overrideUserInterfaceStyle = UIUserInterfaceStyleLight;
    }
}

- (void) nameClick {
    UIWindow *window = UIApplication.sharedApplication.windows.firstObject;
    UITabBarController *tab = (UITabBarController *)window.rootViewController;
    UINavigationController *nav = (UINavigationController *)tab.selectedViewController;
    MyViewController *vc = [[MyViewController alloc] init];
    [nav pushViewController:vc animated:YES];
}
@end
