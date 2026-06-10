//
//  HomeViewController.m
//  网易云仿写
//
//  Created by 王子鸣 on 2026/5/19.
//
#import "HomeViewController.h"
#import "CellViewController.h"
#import "CellViewController2.h"
#import "MenuViewController.h"
#import "CycleScrollView.h"
@interface HomeViewController () <UICollectionViewDataSource, UICollectionViewDelegate, UICollectionViewDelegateFlowLayout, UIGestureRecognizerDelegate>

@property (nonatomic, strong) UICollectionView *collectionView1;
@property (nonatomic, strong) UICollectionView *collectionView2;
@property (nonatomic, strong) UICollectionView *collectionView3;

@property (nonatomic, strong) NSArray *imageNames;
@property (nonatomic, strong) NSArray *titles;
@property (nonatomic, strong) NSArray *titles2;
@property (nonatomic, strong) NSArray *songGroups;

@property (nonatomic, strong) UITextField *searchText;
@property (nonatomic, strong) UIButton *option;
@property (nonatomic, strong) UIButton *sou;

@property (nonatomic, strong) UIScrollView *scrollView;
@property (nonatomic, strong) UIView *contentView;

@property (nonatomic, strong) UILabel *recommendLabel;
@property (nonatomic, strong) UILabel *subLabel;

@property (nonatomic, strong) CycleScrollView* bannerView;
@end

@implementation HomeViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor systemBackgroundColor];

    UINavigationBarAppearance *appearance = [[UINavigationBarAppearance alloc] init];
    [appearance configureWithOpaqueBackground];
    appearance.backgroundColor = [UIColor systemBackgroundColor];
    appearance.shadowColor = [UIColor clearColor];

    self.navigationController.navigationBar.standardAppearance = appearance;
    self.navigationController.navigationBar.scrollEdgeAppearance = appearance;
    self.navigationController.navigationBar.compactAppearance = appearance;
    
    [self setupScrollView];
    [self setCycle];
    [self setupData];
    [self setFind];
    [self setupCollectionView1];
    [self setupWord1];
    [self setupCollectionView2];
    [self setupWord2];
    [self setupCollectionView3];
    [self setsou];
    [self setsetting];

    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(hideKeyboard)];

    tap.cancelsTouchesInView = NO;

    [self.view addGestureRecognizer:tap];

    UISwipeGestureRecognizer *rightSwipe = [[UISwipeGestureRecognizer alloc] initWithTarget:self action:@selector(menuClick)];
    rightSwipe.direction = UISwipeGestureRecognizerDirectionRight;
    [self.view addGestureRecognizer:rightSwipe];
}

- (void) setupScrollView {
    self.scrollView = [[UIScrollView alloc] init];
    self.scrollView.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
    self.scrollView.showsVerticalScrollIndicator = NO;
    self.scrollView.alwaysBounceVertical = YES;
    [self.view addSubview:self.scrollView];
    
    self.contentView = [[UIView alloc] init];
    [self.scrollView addSubview:self.contentView];
    
    [self.scrollView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
    
    [self.contentView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.scrollView);
        make.width.equalTo(self.scrollView);
        make.height.greaterThanOrEqualTo(self.scrollView);
    }];
    //self.scrollView.keyboardDismissMode = UIScrollViewKeyboardDismissModeOnDrag;
}

- (void) setCycle {
    CGFloat bannerHeight = 180;
    self.bannerView = [[CycleScrollView alloc] initWithFrame:CGRectMake(0, 0, self.view.bounds.size.width, bannerHeight)];
    
    // 加载本地图片
    NSArray *imageNames = @[@"6.jpg", @"7.jpg", @"8.jpg"];
    NSMutableArray *images = [NSMutableArray array];
    for (NSString *name in imageNames) {
        UIImage *img = [UIImage imageNamed:name];
        if (img) [images addObject:img];
    }
    self.bannerView.images = images;
    [self.contentView addSubview:self.bannerView];
}

- (void)setsetting {

    UIImage *image = [UIImage systemImageNamed:@"line.horizontal.3"];

    UIBarButtonItem *item = [[UIBarButtonItem alloc] initWithImage:image style:UIBarButtonItemStylePlain target:self action:@selector(menuClick)];

    self.navigationItem.leftBarButtonItem = item;
}

- (void)setsou {

    UIImage *image = [UIImage systemImageNamed:@"magnifyingglass"];

    UIBarButtonItem *item = [[UIBarButtonItem alloc] initWithImage:image style:UIBarButtonItemStylePlain target:self action:@selector(searchClick)];

    self.navigationItem.rightBarButtonItem = item;
}

- (void) setFind {
    
    self.searchText = [[UITextField alloc] init];
    self.searchText.placeholder = @"搜索歌曲，歌手，专辑";
    self.searchText.font = [UIFont systemFontOfSize:22];
    self.searchText.backgroundColor = [UIColor clearColor];
    if (@available(iOS 13.0, *)) {
        self.searchText.textColor = [UIColor labelColor];
    }
    self.navigationItem.titleView = self.searchText;
    self.searchText.layer.cornerRadius = 22;
    self.searchText.layer.shadowColor = [UIColor blackColor].CGColor;
    self.searchText.layer.shadowOpacity = 0.5;
    self.searchText.layer.shadowOffset = CGSizeMake(0, 3);
    self.searchText.layer.shadowRadius = 8;
    self.searchText.layer.masksToBounds = NO;
    
    [self.searchText resignFirstResponder];
    
}

- (void)setupData {
    self.imageNames = @[@"1.jpg", @"2.jpg", @"3.jpg", @"4.jpg", @"5.jpg", @"6.jpg", @"7.jpg", @"8.jpg", @"9.jpg", @"10.jpg", @"11.jpg", @"12.jpg", @"13.jpg", @"14.jpg", @"15.jpg", @"16.jpg", @"17.jpg", @"18.jpg", @"19.jpg", @"20.jpg", @"21.jpg", @"22.jpg"];
    self.titles = @[@"每日推荐", @"雷达歌单", @"热歌榜", @"漫游", @"相似歌曲", @"每日博客", @"相似歌手"];
    self.titles2 = @[@"朔望凝待之庭", @"闪耀的群星", @"珍珠之歌", @"遥古喁望之阳", @"金律永谐", @"幽暮衬映之月"];
    self.songGroups = @[
        @[
            @{@"image":@"17.jpg", @"title":@"Street Hawk", @"artist":@"Neon Nox"},
            @{@"image":@"18.jpg", @"title":@"NO Broke Boys", @"artist":@"Disco Lines"},
            @{@"image":@"19.jpg", @"title":@"EveryThing Black", @"artist":@"Unlike Pluto"}
        ],

        @[
            @{@"image":@"20.jpg", @"title":@"Take Me Home Country Roads", @"artist":@"John Denver"},
            @{@"image":@"21.jpg", @"title":@"Too Far", @"artist":@"Anna F"},
            @{@"image":@"22.jpg", @"title":@"Wild Child", @"artist":@"Enya"}
        ],

        @[
            @{@"image":@"14.jpg", @"title":@"Harder,Better,Faster,Stronger", @"artist":@"Daft Punk"},
            @{@"image":@"15.jpg", @"title":@"Pumped Up Kicks", @"artist":@"Foster The People"},
            @{@"image":@"16.jpg", @"title":@"My Heart Will Go On", @"artist":@"Celine Dion"}
        ]
    ];
    
}

- (void)setupCollectionView1 {
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;//横向滚动
    layout.itemSize = CGSizeMake(150, 180);//卡片大小
    layout.minimumLineSpacing = 15;//间距
    layout.sectionInset = UIEdgeInsetsMake(10, 16, 20, 16);//边距
    
    self.collectionView1 = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    //self.collectionView.backgroundColor = [UIColor clearColor];
    self.collectionView1.dataSource = self;
    self.collectionView1.delegate = self;
    self.collectionView1.showsHorizontalScrollIndicator = NO;
    
    [self.collectionView1 registerClass:[CellViewController class]
            forCellWithReuseIdentifier:@"HorizontalCell"];
    self.collectionView1.backgroundColor = [UIColor clearColor];
    
    [_contentView addSubview:self.collectionView1];
    
    [self.collectionView1 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.contentView).offset(200);
        make.left.right.equalTo(_contentView);
        make.height.mas_equalTo(220);
    }];
}


- (void)setupCollectionView2 {
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    layout.itemSize = CGSizeMake(140, 150);
    layout.minimumLineSpacing = 15;
    layout.sectionInset = UIEdgeInsetsMake(10, 16, 20, 16);
    
    self.collectionView2 = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    self.collectionView2.dataSource = self;
    self.collectionView2.delegate = self;
    self.collectionView2.showsHorizontalScrollIndicator = NO;
    self.collectionView2.backgroundColor = [UIColor clearColor];
    [self.collectionView2 registerClass:[CellViewController class] forCellWithReuseIdentifier:@"HorizontalCell"];
    [self.contentView addSubview:self.collectionView2];
    
    [self.collectionView2 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.collectionView1.mas_bottom).offset(60);  // 根据需要调整间距
        make.left.right.equalTo(self.contentView);
        make.height.mas_equalTo(190);
    }];
}

- (void)setupCollectionView3 {
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
        layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
        layout.minimumLineSpacing = 15;
        layout.minimumInteritemSpacing = 15;
        
        CGFloat screenWidth = [UIScreen mainScreen].bounds.size.width;
        CGFloat padding = 20;
        
        layout.itemSize = CGSizeMake(screenWidth - 40, 260);
        layout.sectionInset = UIEdgeInsetsMake(10, padding, 20, padding);
        
        self.collectionView3 = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
        self.collectionView3.dataSource = self;
        self.collectionView3.delegate = self;
        self.collectionView3.showsHorizontalScrollIndicator = NO;
        self.collectionView3.backgroundColor = [UIColor clearColor];
        self.collectionView3.pagingEnabled = YES;        // 开启分页效果
        [self.collectionView3 registerClass:[CellViewController2 class] forCellWithReuseIdentifier:@"CellViewController2"];
        [self.contentView addSubview:self.collectionView3];
    
        [self.collectionView3 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.recommendLabel.mas_bottom).offset(15);
        make.left.right.equalTo(self.contentView);
        make.height.mas_equalTo(260);
        make.bottom.equalTo(self.contentView.mas_bottom).offset(-100);
    }];
}

- (void)setupWord1 {
    UILabel *label = [[UILabel alloc] init];
    label.text = @"推荐歌单 >";
    label.font = [UIFont systemFontOfSize:20];
    label.textColor = [UIColor labelColor];
    [self.contentView addSubview:label];
    
    [label mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.collectionView1.mas_bottom).offset(15);
        make.left.equalTo(self.contentView).offset(20);
    }];
}

- (void)setupWord2 {

    self.recommendLabel = [[UILabel alloc] init];
    self.recommendLabel.text = @"根据你喜爱的歌推荐 >";
    self.recommendLabel.font = [UIFont systemFontOfSize:20];
    self.recommendLabel.textColor = [UIColor labelColor];

    [self.contentView addSubview:self.recommendLabel];

    [self.recommendLabel mas_makeConstraints:^(MASConstraintMaker *make) {

        make.top.equalTo(self.collectionView2.mas_bottom).offset(15);

        make.left.equalTo(self.contentView).offset(20);
    }];
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    if (collectionView == self.collectionView1) {
        return 7;
    } else if (collectionView == self.collectionView2) {
        return 6;
    } else if (collectionView == self.collectionView3) {
        return self.songGroups.count;
    }
    return 0;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    if (collectionView == self.collectionView3) {
        CellViewController2 *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"CellViewController2" forIndexPath:indexPath];
        NSArray *songs = self.songGroups[indexPath.item];
        [cell configureWithSongs:songs];
            return cell;
    } else {
        CellViewController *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"HorizontalCell"
                                                                             forIndexPath:indexPath];
        NSInteger index = indexPath.item;
        if (collectionView == self.collectionView2) {
            index += 7;
        }
        
        UIImage *image = [UIImage imageNamed:self.imageNames[index % self.imageNames.count]];
        NSString *title = self.titles[index % self.titles.count];
        if (collectionView == self.collectionView1) {
            title = self.titles[indexPath.item % self.titles.count];
        } else if (collectionView == self.collectionView2) {
            title = self.titles2[indexPath.item % self.titles2.count];
        }
        [cell configureWithImage:image title:title];
        return cell;
    }
}

- (void)hideKeyboard {
    [self.navigationController.view endEditing:YES];
}

- (void)menuClick {

    UIView *existView = [self.tabBarController.view viewWithTag:9999];
    if (existView) {
        [self closeMenu];
        return;
    }

    CGFloat navHeight = CGRectGetMaxY(self.navigationController.navigationBar.frame);
    CGFloat width = [UIScreen mainScreen].bounds.size.width * 0.8;

    UIView *backgroundView = [[UIView alloc] initWithFrame:CGRectMake(0,
                                                                      navHeight,
                                                                      self.tabBarController.view.bounds.size.width,
                                                                      self.tabBarController.view.bounds.size.height - navHeight)];

    backgroundView.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.0];
    backgroundView.tag = 9999;

    [self.tabBarController.view addSubview:backgroundView];

    MenuViewController *menuVC = [[MenuViewController alloc] init];
    [self.tabBarController addChildViewController:menuVC];

    menuVC.view.frame = CGRectMake(0,
                                   0,
                                   width,
                                   backgroundView.bounds.size.height);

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

- (void) searchClick {
    
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self.bannerView startTimer];
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    [self.bannerView stopTimer];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    self.bannerView.frame = CGRectMake(0, 0, self.view.bounds.size.width, 180);
}
@end
