//
//  PhotoViewController.m
//  网易云仿写
//
//  Created by 王子鸣 on 2026/6/2.
//

#import "PhotoViewController.h"

static NSString* const kCellID = @"photoCell";

@interface PhotoViewController () <UICollectionViewDataSource, UICollectionViewDelegate>

@property (nonatomic, strong) UICollectionView* collectionView;
@property (nonatomic, strong) NSArray<NSString *> *imageNames;

@end

@implementation PhotoViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title = @"照片";
    self.view.backgroundColor = [UIColor whiteColor];
    
    NSMutableArray* names = [NSMutableArray array];
    for (int i = 0; i <= 8; i++) {
        [names addObject:[NSString stringWithFormat:@"%d.jpg", i]];
    }
    self.imageNames = names;
    
    UICollectionViewFlowLayout* layout = [[UICollectionViewFlowLayout alloc] init];
    CGFloat spacing = 5;
    CGFloat width = (self.view.bounds.size.width - spacing * 4) / 3;
    layout.itemSize = CGSizeMake(width, width);
    layout.sectionInset = UIEdgeInsetsMake(spacing, spacing, spacing, spacing);
    layout.minimumLineSpacing = spacing;
    layout.minimumInteritemSpacing = spacing;
    
    self.collectionView = [[UICollectionView alloc] initWithFrame:self.view.bounds collectionViewLayout:layout];
    self.collectionView.backgroundColor = [UIColor whiteColor];
    self.collectionView.backgroundColor = [UIColor whiteColor];
    self.collectionView.dataSource = self;
    self.collectionView.delegate = self;
    [self.collectionView registerClass:[UICollectionViewCell class] forCellWithReuseIdentifier:kCellID];
    [self.view addSubview:self.collectionView];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    self.collectionView.frame = self.view.bounds;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.imageNames.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    UICollectionViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:kCellID forIndexPath:indexPath];
    // 清除旧内容，避免重用残留
    for (UIView *sub in cell.contentView.subviews) {
        [sub removeFromSuperview];
    }
    
    UIImageView *imageView = [[UIImageView alloc] initWithFrame:cell.contentView.bounds];
    imageView.image = [UIImage imageNamed:self.imageNames[indexPath.item]];
    imageView.contentMode = UIViewContentModeScaleAspectFill;
    imageView.clipsToBounds = YES;
    [cell.contentView addSubview:imageView];
    
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    NSString *imageName = self.imageNames[indexPath.item];
    UIImage *selectedImage = [UIImage imageNamed:imageName];
    if (selectedImage && self.onSelectImage) {
        self.onSelectImage(selectedImage);
    }
    [self.navigationController popViewControllerAnimated:YES]; // 返回个人主页
}
@end
