//
//  CellViewController.m
//  网易云仿写
//
//  Created by 王子鸣 on 2026/5/19.
//

#import "CellViewController.h"

@interface CellViewController ()

@end

@implementation CellViewController

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void) setupUI {
    self.backgroundColor = [UIColor clearColor];
    self.layer.cornerRadius = 12;
    self.clipsToBounds = YES;
    
    _imageView = [[UIImageView alloc] initWithFrame:self.bounds];
    _imageView.contentMode = UIViewContentModeScaleAspectFill;
    [self.contentView addSubview:_imageView];
    
    _titleLabel = [[UILabel alloc] init];
    _titleLabel.textColor = [UIColor clearColor];
    _titleLabel.font = [UIFont boldSystemFontOfSize:15];
    _titleLabel.numberOfLines = 2;
    [self.contentView addSubview:_titleLabel];
    
    _playButton = [UIButton buttonWithType:UIButtonTypeSystem];
    [_playButton setImage:[UIImage systemImageNamed:@"play.circle.fill"] forState:UIControlStateNormal];
    _playButton.tintColor = [UIColor whiteColor];
    _playButton.backgroundColor = [UIColor colorWithWhite:0 alpha:0.6];
    _playButton.layer.cornerRadius = 18;
    [self.contentView addSubview:_playButton];
    
    _titleLabel.translatesAutoresizingMaskIntoConstraints = NO;
    _playButton.translatesAutoresizingMaskIntoConstraints = NO;
    
    [NSLayoutConstraint activateConstraints:@[
        [_titleLabel.leadingAnchor constraintEqualToAnchor:self.contentView.leadingAnchor constant:12],
        [_titleLabel.bottomAnchor constraintEqualToAnchor:self.contentView.bottomAnchor constant:-12],
        [_titleLabel.trailingAnchor constraintEqualToAnchor:self.contentView.trailingAnchor constant:-12],
        
        [_playButton.trailingAnchor constraintEqualToAnchor:self.contentView.trailingAnchor constant:-12],
        [_playButton.bottomAnchor constraintEqualToAnchor:self.contentView.bottomAnchor constant:-12],
        [_playButton.widthAnchor constraintEqualToConstant:36],
        [_playButton.heightAnchor constraintEqualToConstant:36]
    ]];
}

- (void)configureWithImage:(UIImage *)image title:(NSString *)title{
    self.imageView.image = image;
    self.titleLabel.text = title;
}


@end
