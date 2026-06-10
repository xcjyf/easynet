//
//  FindViewController.m
//  网易云仿写
//
//  Created by 王子鸣 on 2026/5/19.
//

#import "FindViewController.h"
#import "Masonry/Masonry.h"
#import "CellViewController.h"
#import "MenuViewController.h"
@interface FindViewController () <UICollectionViewDelegate, UICollectionViewDataSource>
@property (nonatomic, strong) UICollectionView *collectionView1;
@property (nonatomic, strong) UIView *buttonview;

@property (nonatomic, strong) NSArray *imageNames;
@property (nonatomic, strong) NSArray *titles;
@property (nonatomic, strong) NSArray *titles2;

@property (nonatomic, strong) UITextField *searchText;
@property (nonatomic, strong) UIButton *option;
@property (nonatomic, strong) UIButton *sou;

@property (nonatomic, strong) UIScrollView *scrollView;
@property (nonatomic, strong) UIView *contentView;
@end

@implementation FindViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    UINavigationBarAppearance *appearance = [[UINavigationBarAppearance alloc] init];
    [appearance configureWithOpaqueBackground];
    appearance.backgroundColor = [UIColor clearColor];
    appearance.shadowColor = [UIColor clearColor];

    self.navigationController.navigationBar.standardAppearance = appearance;
    self.navigationController.navigationBar.scrollEdgeAppearance = appearance;
    self.navigationController.navigationBar.compactAppearance = appearance;
    [self setupScrollView];
    [self setupData];
    [self setFind];
    [self setPic];
    [self setupCollectionView1];
    [self setsou];
    [self setsetting];

    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(hideKeyboard)];
    tap.cancelsTouchesInView = NO;
    [self.view addGestureRecognizer:tap];

}

- (void) setupScrollView {
    self.scrollView = [[UIScrollView alloc] init];
    self.scrollView.showsVerticalScrollIndicator = NO;
    self.scrollView.alwaysBounceVertical = YES;
    [self.view addSubview:self.scrollView];
    
    self.contentView = [[UIView alloc] init];
    [self.scrollView addSubview:self.contentView];
    
    [self.scrollView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.view.mas_safeAreaLayoutGuideTop);
        make.left.right.bottom.equalTo(self.view);
    }];
    
    [self.contentView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.scrollView);
        make.width.equalTo(self.view);
    }];
}

- (void)setsetting {

    UIImage *image =
    [UIImage systemImageNamed:@"line.horizontal.3"];

    UIBarButtonItem *item =
    [[UIBarButtonItem alloc] initWithImage:image style:UIBarButtonItemStylePlain target:self action:@selector(menuClick)];

    self.navigationItem.leftBarButtonItem = item;
    if (@available(iOS 13.0, *)) {
        self.navigationController.navigationBar.tintColor = [UIColor labelColor];
    }
}

- (void)setsou {
    UIImage *image = [UIImage systemImageNamed:@"magnifyingglass"];

    UIBarButtonItem *item =
    [[UIBarButtonItem alloc] initWithImage:image style:UIBarButtonItemStylePlain target:self action:@selector(searchClick)];

    self.navigationItem.rightBarButtonItem = item;
    if (@available(iOS 13.0, *)) {
        self.navigationController.navigationBar.tintColor = [UIColor labelColor];
    }
}

- (void) setFind {
    
    self.searchText = [[UITextField alloc] init];
    self.searchText.placeholder = @"搜索歌曲，歌手，专辑";
    self.searchText.font = [UIFont systemFontOfSize:22];
    self.searchText.backgroundColor = [UIColor clearColor];
    self.searchText.borderStyle = UITextBorderStyleRoundedRect;
    self.searchText.frame = CGRectMake(0, 0, 220, 40);
    self.navigationItem.titleView = self.searchText;
    self.searchText.layer.cornerRadius = 22;
    self.searchText.layer.shadowColor = [UIColor blackColor].CGColor;
    self.searchText.layer.shadowOpacity = 0.5;
    self.searchText.layer.shadowOffset = CGSizeMake(0, 3);
    self.searchText.layer.shadowRadius = 8;
    self.searchText.layer.masksToBounds = NO;
    
    [self.searchText resignFirstResponder];
    
}

- (void) setPic {
    self.buttonview = [[UIView alloc] init];
    [self.contentView addSubview: self.buttonview];
    [self.buttonview mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.contentView).offset(10);
        make.left.right.equalTo(self.contentView);
        make.height.mas_equalTo(100);
    }];
    NSArray *title = @[@"排行榜", @"歌手", @"曲风", @"新歌新媒", @"听书"];
    NSArray *images = @[@"list.number", @"person.fill", @"book.pages.fill", @"circle.circle", @"waveform"];
    CGFloat width = [UIScreen mainScreen].bounds.size.width / 5.0;
    for (int i = 0; i < 5; i++) {
        UIButton *button = [UIButton buttonWithType:UIButtonTypeSystem];
        button.frame = CGRectMake(i * width, 10, width, 80);
        UIImage *image = [UIImage systemImageNamed:images[i]];
        [button setImage:image forState:UIControlStateNormal];
        [button setTitle:title[i] forState:UIControlStateNormal];
        button.tintColor = [UIColor labelColor];
        button.titleLabel.font = [UIFont systemFontOfSize:13];
        button.contentHorizontalAlignment = UIControlContentHorizontalAlignmentCenter;
        button.titleEdgeInsets = UIEdgeInsetsMake(50, -25, 0, 0);
        button.imageEdgeInsets = UIEdgeInsetsMake(-20, 20, 10, 0);
        [self.buttonview addSubview:button];
    }
    
}

- (void) setupData {
    self.imageNames = @[@"1.jpg", @"2.jpg", @"3.jpg", @"4.jpg", @"5.jpg", @"6.jpg", @"7.jpg", @"8.jpg", @"9.jpg", @"10.jpg", @"11.jpg", @"12.jpg", @"13.jpg", @"14.jpg", @"15.jpg", @"16.jpg", @"17.jpg", @"18.jpg", @"19.jpg", @"20.jpg", @"21.jpg", @"22.jpg"];
    self.titles = @[@"每日推荐", @"雷达歌单", @"热歌榜", @"漫游", @"相似歌曲", @"每日博客", @"相似歌手"];
}
- (void) setupCollectionView1 {
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.scrollDirection = UICollectionViewScrollDirectionVertical;
    layout.itemSize = CGSizeMake(175, 175);//卡片大小
    layout.minimumLineSpacing = 5;//间距
    layout.sectionInset = UIEdgeInsetsMake(10, 16, 20, 16);//边距
    
    self.collectionView1 = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    self.collectionView1.dataSource = self;
    self.collectionView1.delegate = self;
    self.collectionView1.showsHorizontalScrollIndicator = NO;
    self.collectionView1.backgroundColor = [UIColor clearColor];
    
    [self.collectionView1 registerClass:[CellViewController class]
            forCellWithReuseIdentifier:@"HorizontalCell"];
    
    [self.contentView addSubview:self.collectionView1];
    
    [self.collectionView1 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.buttonview.mas_bottom).offset(0);
        make.left.right.equalTo(self.contentView);
        make.bottom.equalTo(self.contentView).offset(-20);
        make.height.mas_equalTo(1800);
    }];
    self.collectionView1.scrollEnabled = NO;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return 20;
}


- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    CellViewController *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"HorizontalCell"
                                                                         forIndexPath:indexPath];
    NSInteger index = indexPath.item;
    UIImage *image = [UIImage imageNamed:self.imageNames[index % self.imageNames.count]];
    NSString *title = self.titles[index % self.titles.count];
    title = self.titles[indexPath.item % self.titles.count];
    [cell configureWithImage:image title:title];
    return cell;
}



- (void)menuClick {
    UIView *existView = [self.tabBarController.view viewWithTag:9999];
    if (existView) {
        [self closeMenu];
        return;
    }
    CGFloat width = [UIScreen mainScreen].bounds.size.width * 0.8;
    CGFloat navHeight = CGRectGetMaxY(self.navigationController.navigationBar.frame);
    CGFloat height = self.tabBarController.view.bounds.size.height - navHeight;
    UIView *backgroundView = [[UIView alloc] initWithFrame:CGRectMake(0, navHeight, self.tabBarController.view.bounds.size.width, self.tabBarController.view.bounds.size.height - navHeight)];
    backgroundView.backgroundColor = [[UIColor blackColor]  colorWithAlphaComponent:0.0];
    backgroundView.tag = 9999;
    [self.tabBarController.view addSubview:backgroundView];
    MenuViewController *menuVC =
    [[MenuViewController alloc] init];
    [self.tabBarController addChildViewController:menuVC];
    menuVC.view.frame = CGRectMake(0, 0, width, height);
    menuVC.view.layer.cornerCurve =  kCACornerCurveContinuous;
    menuVC.view.clipsToBounds = YES;
    menuVC.view.transform =
    CGAffineTransformMakeTranslation(-width, 0);
    [backgroundView addSubview:menuVC.view];
    [menuVC didMoveToParentViewController:self.tabBarController];
    UITapGestureRecognizer *tap =
    [[UITapGestureRecognizer alloc]
     initWithTarget:self
     action:@selector(closeMenu)];
    tap.delegate = self;
    [backgroundView addGestureRecognizer:tap];
    UISwipeGestureRecognizer *leftSwipe = [[UISwipeGestureRecognizer alloc] initWithTarget:self action:@selector(closeMenu)];

    leftSwipe.direction = UISwipeGestureRecognizerDirectionLeft;

    [menuVC.view addGestureRecognizer:leftSwipe];
    [UIView animateWithDuration:0.35 animations:^{

        backgroundView.backgroundColor = [[UIColor blackColor]  colorWithAlphaComponent:0.3];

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

// Replaced implementation
- (BOOL)gestureRecognizer:(UIGestureRecognizer *)gestureRecognizer
       shouldReceiveTouch:(UITouch *)touch {

    CGPoint point = [touch locationInView:self.view];

    UIView *backgroundView = [self.tabBarController.view viewWithTag:9999];

    MenuViewController *menuVC = nil;
    for (UIViewController *vc in self.tabBarController.childViewControllers) {
        if ([vc isKindOfClass:[MenuViewController class]]) {
            menuVC = (MenuViewController *)vc;
            break;
        }
    }

    CGPoint pointInMenu =
    [backgroundView convertPoint:point toView:menuVC.view];

    if ([menuVC.view pointInside:pointInMenu withEvent:nil]) {
        return NO;
    }

    return YES;
}

- (void)hideKeyboard {
    [self.navigationController.view endEditing:YES];
}

- (void) searchClick {
    [self.navigationController.view endEditing:YES];
}
@end
