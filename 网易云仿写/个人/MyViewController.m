//
//  MyViewController.m
//  网易云仿写
//
//  Created by 王子鸣 on 2026/5/19.
//

#import "MyViewController.h"
#import "MenuViewController.h"
#import "Masonry/Masonry.h"
#import "CellViewController3.h"
#import "PhotoViewController.h"

@interface MyViewController () <UITableViewDelegate, UITableViewDataSource, UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout, UIGestureRecognizerDelegate>
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) UIView *tableHeader;
@property (nonatomic, strong) UIImageView *headerview;
@property (nonatomic, strong) UILabel *name;
@property (nonatomic, strong) UILabel *under;
@property (nonatomic, strong) UIView *buttonview;
@property (nonatomic, strong) UIView *indicatorView;
@property (nonatomic, strong) UIButton *currentButton;
@property (nonatomic, strong) UICollectionView *collectionView;
@property (nonatomic, strong) UICollectionView *podCollectionView;
@end

@implementation MyViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupBar];
    [self setupTableView];
    [self setupTableHeader];
    [self setseg];
    UISwipeGestureRecognizer *leftSwipe = [[UISwipeGestureRecognizer alloc] initWithTarget:self action:@selector(handleSegmentSwipe:)];
    leftSwipe.direction = UISwipeGestureRecognizerDirectionLeft;
    [self.view addGestureRecognizer:leftSwipe];

    UISwipeGestureRecognizer *rightSwipe = [[UISwipeGestureRecognizer alloc] initWithTarget:self action:@selector(handleSegmentSwipe:)];
    rightSwipe.direction = UISwipeGestureRecognizerDirectionRight;
    [self.view addGestureRecognizer:rightSwipe];
}

- (void)setupBar {
    UINavigationBarAppearance *appearance = [[UINavigationBarAppearance alloc] init];
    [appearance configureWithTransparentBackground];
    appearance.backgroundColor = [UIColor clearColor];
    self.navigationController.navigationBar.standardAppearance = appearance;
    self.navigationController.navigationBar.scrollEdgeAppearance = appearance;

    UIImage *menuImage = [UIImage systemImageNamed:@"line.horizontal.3"];
    self.navigationItem.leftBarButtonItem = [[UIBarButtonItem alloc] initWithImage:menuImage style:UIBarButtonItemStylePlain target:self action:@selector(menuClick)];

    UIImage *searchImage = [UIImage systemImageNamed:@"magnifyingglass"];
    self.navigationItem.rightBarButtonItem = [[UIBarButtonItem alloc] initWithImage:searchImage style:UIBarButtonItemStylePlain target:self action:@selector(searchClick)];
}

- (void)setupTableView {
    self.tableView = [[UITableView alloc] initWithFrame:self.view.bounds style:UITableViewStylePlain];
    self.tableView.delegate = self;
    self.tableView.dataSource = self;
    self.tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    self.tableView.showsVerticalScrollIndicator = NO;
    [self.view addSubview:self.tableView];
}

- (void)setupTableHeader {
    CGFloat headerHeight = 340;
    self.tableHeader = [[UIView alloc] initWithFrame:CGRectMake(0, 0, [UIScreen mainScreen].bounds.size.width, headerHeight)];

    self.headerview = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"23.jpg"]];
    self.headerview.layer.cornerRadius = 40;
    self.headerview.clipsToBounds = YES;
    self.headerview.userInteractionEnabled = YES;
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(avatarClick)];
    [self.headerview addGestureRecognizer:tap];
    [self.tableHeader addSubview:self.headerview];
    [self.headerview mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.tableHeader).offset(35);
        make.centerX.equalTo(self.tableHeader);
        make.width.height.mas_equalTo(80);
    }];

    self.name = [[UILabel alloc] init];
    self.name.text = @"星辰即远方";
    self.name.textColor = [UIColor labelColor];
    self.name.font = [UIFont systemFontOfSize:16];
    self.name.textAlignment = NSTextAlignmentCenter;
    [self.tableHeader addSubview:self.name];
    [self.name mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.headerview.mas_bottom).offset(12);
        make.centerX.equalTo(self.tableHeader);
        make.height.mas_equalTo(25);
    }];

    self.under = [[UILabel alloc] init];
    self.under.text = @"16 关注  5 粉丝  Lv.8  342 小时";
    self.under.textColor = [UIColor labelColor];
    self.under.font = [UIFont systemFontOfSize:14];
    self.under.textAlignment = NSTextAlignmentCenter;
    [self.tableHeader addSubview:self.under];
    [self.under mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.name.mas_bottom).offset(6);
        make.centerX.equalTo(self.tableHeader);
        make.height.mas_equalTo(20);
    }];

    self.buttonview = [[UIView alloc] init];
    [self.tableHeader addSubview:self.buttonview];
    [self.buttonview mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.under.mas_bottom).offset(20);
        make.left.right.equalTo(self.tableHeader);
        make.height.mas_equalTo(80);
    }];

    NSArray *titles = @[@"最近", @"本地", @"网盘", @"装扮", @""];
    NSArray *images = @[@"clock.fill", @"square.and.arrow.down.fill", @"cloud.fill", @"tshirt.fill", @"ellipsis.circle.fill"];
    CGFloat width = 80;
    CGFloat leftMargin = 15;

    for (int i = 0; i < titles.count; i++) {
        UIButton *button = [UIButton buttonWithType:UIButtonTypeSystem];
        button.frame = CGRectMake(leftMargin + i * width, 10, width, 80);
        [button setImage:[UIImage systemImageNamed:images[i]] forState:UIControlStateNormal];
        [button setTitle:titles[i] forState:UIControlStateNormal];
        button.tintColor = [UIColor labelColor];
        button.titleLabel.font = [UIFont systemFontOfSize:13];
        button.contentHorizontalAlignment = UIControlContentHorizontalAlignmentLeft;
        button.imageEdgeInsets = UIEdgeInsetsZero;
        button.titleEdgeInsets = UIEdgeInsetsMake(0, 10, 0, 0);
        [self.buttonview addSubview:button];
    }

    self.tableView.tableHeaderView = self.tableHeader;
}

// UITableViewDataSource
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return 1;
}

- (void)setseg {
    UIView *segmentView = [[UIView alloc] init];

    [self.tableHeader addSubview:segmentView];
    [segmentView mas_makeConstraints:^(MASConstraintMaker *make) {
    make.top.equalTo(self.buttonview.mas_bottom).offset(15);
    make.left.right.equalTo(self.tableHeader);
    make.height.mas_equalTo(50);
       }];
       NSArray *titles = @[@"音乐", @"播客"];
    CGFloat width = [UIScreen mainScreen].bounds.size.width / 2.0;
    for (NSInteger i = 0; i < titles.count; i++) {
            UIButton *btn = [UIButton buttonWithType:UIButtonTypeSystem];
            btn.frame = CGRectMake(i * width, 0, width, 45);
            [btn setTitleColor:[UIColor labelColor] forState:UIControlStateNormal];
            [btn setTitleColor:[UIColor labelColor] forState:UIControlStateHighlighted];
            [btn setTitle:titles[i] forState:UIControlStateNormal];
            btn.tag = 100 + i;
            [btn addTarget:self action:@selector(segmentClick:) forControlEvents:UIControlEventTouchUpInside];
            [segmentView addSubview:btn];
            if (i == 0) {
                self.currentButton = btn;
                [btn setTitleColor:[UIColor labelColor] forState:UIControlStateNormal];
            }
        }
        self.indicatorView = [[UIView alloc] init];
        self.indicatorView.backgroundColor = [UIColor systemRedColor];
        self.indicatorView.layer.cornerRadius = 1.5;
        [segmentView addSubview:self.indicatorView];
        self.indicatorView.frame = CGRectMake((width - 30) / 2, 42, 30, 3);
    }
-(UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    static NSString *cellID = @"cellID";
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:cellID];
    if (!cell) {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:cellID];
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
        layout.minimumLineSpacing = 0;
        layout.minimumInteritemSpacing = 0;
        layout.sectionInset = UIEdgeInsetsZero;
        layout.scrollDirection = UICollectionViewScrollDirectionVertical;
        self.collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
        self.collectionView.showsHorizontalScrollIndicator = NO;
        self.collectionView.delegate = self;
        self.collectionView.dataSource = self;
        self.collectionView.backgroundColor = [UIColor clearColor];
        [self.collectionView registerClass:[CellViewController3 class] forCellWithReuseIdentifier:@"Cell3"];
        [cell.contentView addSubview:self.collectionView];
        [self.collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(cell.contentView);
        }];

        // Add podcastCollectionView
        UICollectionViewFlowLayout *podcastLayout = [[UICollectionViewFlowLayout alloc] init];
        podcastLayout.minimumLineSpacing = 0;
        podcastLayout.minimumInteritemSpacing = 0;
        podcastLayout.sectionInset = UIEdgeInsetsZero;
        podcastLayout.scrollDirection = UICollectionViewScrollDirectionVertical;

        self.podCollectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:podcastLayout];
        self.podCollectionView.delegate = self;
        self.podCollectionView.dataSource = self;
        self.podCollectionView.backgroundColor = [UIColor clearColor];
        self.podCollectionView.hidden = YES;
        [self.podCollectionView registerClass:[CellViewController3 class] forCellWithReuseIdentifier:@"PodcastCell"];
        [cell.contentView addSubview:self.podCollectionView];

        [self.podCollectionView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(cell.contentView);
        }];
    }
    return cell;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return 640;
}

- (void)menuClick {

    UIView *existView = [self.tabBarController.view viewWithTag:9999];
    if (existView) {
        [self closeMenu];
        return;
    }

    CGFloat navHeight = CGRectGetMaxY(self.navigationController.navigationBar.frame);
    CGFloat width = [UIScreen mainScreen].bounds.size.width * 0.8;
    CGFloat height = self.tabBarController.view.bounds.size.height - navHeight;

    UIView *backgroundView = [[UIView alloc] initWithFrame:CGRectMake(0, navHeight, self.tabBarController.view.bounds.size.width, height)];
    backgroundView.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.0];
    backgroundView.tag = 9999;

    [self.tabBarController.view addSubview:backgroundView];

    MenuViewController *menuVC = [[MenuViewController alloc] init];
    [self.tabBarController addChildViewController:menuVC];

    menuVC.view.frame = CGRectMake(0, 0, width, height);
    menuVC.view.layer.cornerCurve = kCACornerCurveContinuous;
    menuVC.view.clipsToBounds = YES;
    menuVC.view.transform = CGAffineTransformMakeTranslation(-width, 0);

    [backgroundView addSubview:menuVC.view];
    [menuVC didMoveToParentViewController:self.tabBarController];

    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(closeMenu)];
    tap.delegate = self;
    [backgroundView addGestureRecognizer:tap];

    UISwipeGestureRecognizer *leftSwipe = [[UISwipeGestureRecognizer alloc] initWithTarget:self action:@selector(closeMenu)];
    leftSwipe.direction = UISwipeGestureRecognizerDirectionLeft;
    [menuVC.view addGestureRecognizer:leftSwipe];

    [UIView animateWithDuration:0.35 animations:^{
        backgroundView.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.3];
        menuVC.view.transform = CGAffineTransformIdentity;
    }];
}
- (void)closeMenu {
    UIView *backgroundView = [self.tabBarController.view viewWithTag:9999];
    if (!backgroundView) {
        return;
    }
    MenuViewController *menuVC = nil;
    for (UIViewController *vc in self.tabBarController.childViewControllers) {
        if ([vc isKindOfClass:[MenuViewController class]]) {
            menuVC = (MenuViewController *)vc;
            break;
        }
    }
    CGFloat width = [UIScreen mainScreen].bounds.size.width * 0.8;
    [UIView animateWithDuration:0.25 delay:0 options:UIViewAnimationOptionCurveEaseInOut animations:^{
        backgroundView.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.0];
        menuVC.view.transform = CGAffineTransformMakeTranslation(-width, 0);
    } completion:^(BOOL finished) {
        [menuVC willMoveToParentViewController:nil];
        [menuVC.view removeFromSuperview];
        [menuVC removeFromParentViewController];
        [backgroundView removeFromSuperview];
    }];
}

- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer
       shouldReceiveTouch:(UITouch *)touch {
    UIView *backgroundView = [self.tabBarController.view viewWithTag:9999];
    CGPoint point = [touch locationInView:backgroundView];
    MenuViewController *menuVC = nil;
    for (UIViewController *vc in self.tabBarController.childViewControllers) {
        if ([vc isKindOfClass:[MenuViewController class]]) {
            menuVC = (MenuViewController *)vc;
            break;
        }
    }
    CGPoint pointInMenu = [backgroundView convertPoint:point toView:menuVC.view];
    if ([menuVC.view pointInside:pointInMenu withEvent:nil]) {
        return NO;
    }
    return YES;
}


- (void)avatarClick {
    // 点击头像后的逻辑写在这里
}

- (void) searchClick {
}


-(void)segmentClick:(UIButton *)sender {
    if (sender == self.currentButton) {
        return;
    }

    BOOL showPodcast = (sender.tag == 101);

    [self.currentButton setTitleColor:[UIColor grayColor] forState:UIControlStateNormal];
    [sender setTitleColor:[UIColor labelColor] forState:UIControlStateNormal];
    self.currentButton = sender;

    [UIView animateWithDuration:0.25 animations:^{
        self.indicatorView.center = CGPointMake(sender.center.x, self.indicatorView.center.y);
    }];

    UICollectionView *fromView = showPodcast ? self.collectionView : self.podCollectionView;
    UICollectionView *toView = showPodcast ? self.podCollectionView : self.collectionView;

    UIViewAnimationOptions option = showPodcast ? UIViewAnimationOptionTransitionFlipFromRight : UIViewAnimationOptionTransitionFlipFromLeft;

    [UIView transitionFromView:fromView toView:toView duration:0.35 options:option | UIViewAnimationOptionShowHideTransitionViews completion:nil];
}

- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath {
    return CGSizeMake(collectionView.frame.size.width, 90);
}


- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return 6;
}


- (__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {

    if (collectionView == self.collectionView) {

        CellViewController3 *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"Cell3" forIndexPath:indexPath];

        NSArray *musicTitles = @[@"我喜欢的音乐", @"战地五原声带", @"璃月LiYue", @"精灵与萤火意志", @"收藏专辑", @"收藏歌手"];
        NSArray *musicImages = @[@"1", @"25", @"26", @"27", @"5", @"6"];

        cell.name.text = musicTitles[indexPath.item];
        cell.image.image = [UIImage imageNamed:musicImages[indexPath.item]];

        return cell;

    } else {

        CellViewController3 *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"PodcastCell" forIndexPath:indexPath];

        NSArray *podcastTitles = @[@"我的播客", @"最近收听", @"订阅节目", @"下载节目", @"科技播客", @"音乐播客"];
        NSArray *podcastImages = @[@"25", @"26", @"27", @"5", @"6", @"7"];

        cell.name.text = podcastTitles[indexPath.item];
        cell.image.image = [UIImage imageNamed:podcastImages[indexPath.item]];

        return cell;
    }
}

- (void)handleSegmentSwipe:(UISwipeGestureRecognizer *)gesture {

    if (gesture.direction == UISwipeGestureRecognizerDirectionLeft) {

        if (!self.collectionView.hidden) {
            UIButton *podcastButton = [self.tableHeader viewWithTag:101];
            if (podcastButton) {
                [self segmentClick:podcastButton];
            }
        }

    } else if (gesture.direction == UISwipeGestureRecognizerDirectionRight) {

        if (!self.podCollectionView.hidden) {
            UIButton *musicButton = [self.tableHeader viewWithTag:100];
            if (musicButton) {
                [self segmentClick:musicButton];
            }
        }
    }
}

@end
