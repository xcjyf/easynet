//
//  CellViewController2.m
//  网易云仿写
//
//  Created by 王子鸣 on 2026/5/20.
//

#import "CellViewController2.h"
#import <Masonry/Masonry.h>

@interface CellViewController2 ()
@property (nonatomic, strong) NSMutableArray *songViews;

@end

@implementation CellViewController2

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [UIColor clearColor];
        self.contentView.backgroundColor = [UIColor systemBackgroundColor];
        [self setupUI];
    }
    return self;
}

- (void)setupUI {

    self.songViews = [NSMutableArray array];

    for (int i = 0; i < 3; i++) {

        UIView *songView = [[UIView alloc] init];
        [self.contentView addSubview:songView];

        UIImageView *imageView = [[UIImageView alloc] init];
        imageView.tag = 100;
        imageView.layer.cornerRadius = 8;
        imageView.clipsToBounds = YES;

        UILabel *titleLabel = [[UILabel alloc] init];
        titleLabel.tag = 101;
        titleLabel.font = [UIFont boldSystemFontOfSize:16];
        titleLabel.textColor = [UIColor labelColor];

        UILabel *artistLabel = [[UILabel alloc] init];
        artistLabel.tag = 102;
        artistLabel.font = [UIFont systemFontOfSize:13];
        artistLabel.textColor = [UIColor secondaryLabelColor];

        UIButton *playButton = [UIButton buttonWithType:UIButtonTypeSystem];
        [playButton setImage:[UIImage systemImageNamed:@"play.fill"] forState:UIControlStateNormal];

        [songView addSubview:imageView];
        [songView addSubview:titleLabel];
        [songView addSubview:artistLabel];
        [songView addSubview:playButton];

        [self.songViews addObject:songView];

        [songView mas_makeConstraints:^(MASConstraintMaker *make) {

            make.left.right.equalTo(self.contentView);

            make.height.mas_equalTo(80);

            make.top.equalTo(self.contentView).offset(i * 90);
        }];

        [imageView mas_makeConstraints:^(MASConstraintMaker *make) {

            make.left.equalTo(songView).offset(10);

            make.centerY.equalTo(songView);

            make.width.height.mas_equalTo(60);
        }];

        
        [titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {

            make.top.equalTo(imageView).offset(5);

            make.left.equalTo(imageView.mas_right).offset(12);
        }];

        
        [artistLabel mas_makeConstraints:^(MASConstraintMaker *make) {

            make.left.equalTo(titleLabel);

            make.top.equalTo(titleLabel.mas_bottom).offset(8);
        }];

        
        [playButton mas_makeConstraints:^(MASConstraintMaker *make) {

            make.right.equalTo(songView).offset(-15);

            make.centerY.equalTo(songView);

            make.width.height.mas_equalTo(30);
        }];
    }
}
- (UILabel *)createSongLabel {
    UILabel *label = [[UILabel alloc] init];
    label.font = [UIFont systemFontOfSize:14];
    label.textColor = [UIColor secondaryLabelColor];
    return label;
}

- (void)configureWithSongs:(NSArray *)songs {

    for (int i = 0; i < songs.count; i++) {

        UIView *songView = self.songViews[i];

        NSDictionary *dict = songs[i];

        UIImageView *imageView = [songView viewWithTag:100];
        UILabel *titleLabel = [songView viewWithTag:101];
        UILabel *artistLabel = [songView viewWithTag:102];

        imageView.image = [UIImage imageNamed:dict[@"image"]];
        titleLabel.text = dict[@"title"];
        artistLabel.text = dict[@"artist"];
    }
}

@end
