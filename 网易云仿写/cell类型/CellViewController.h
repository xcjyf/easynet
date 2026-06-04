//
//  CellViewController.h
//  网易云仿写
//
//  Created by 王子鸣 on 2026/5/19.
//

#import <UIKit/UIKit.h>

@interface CellViewController : UICollectionViewCell

@property (nonatomic, strong) UIImageView *imageView;
@property (nonatomic, strong) UILabel *titleLabel;
@property (nonatomic, strong) UILabel *subTitle;
@property (nonatomic, strong) UIButton *playButton;

- (void)configureWithImage:(UIImage *)image title:(NSString *)title;

@end
