//
//  CellViewController3.m
//  网易云仿写
//
//  Created by 王子鸣 on 2026/6/2.
//

#import "CellViewController3.h"
#import "Masonry/Masonry.h"
@interface CellViewController3 ()

@end

@implementation CellViewController3
- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        [self setupUI];
    }
    return self;
}

- (void) setupUI {
    self.image = [[UIImageView alloc] init];
    self.image.layer.cornerRadius = 8;
    self.image.clipsToBounds = YES;
    [self.contentView addSubview:self.image];
    self.name = [[UILabel alloc] init];
    self.name.numberOfLines = 2;
    self.name.font = [UIFont systemFontOfSize:14];
    [self.contentView addSubview:self.name];
    [self.image mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.contentView).offset(10);
        make.centerY.equalTo(self.contentView);
        make.width.height.mas_equalTo(60);
        }];

    [self.name mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.image.mas_right).offset(10);
        make.centerY.equalTo(self.contentView);
        make.right.equalTo(self.contentView).offset(-10);
        }];
}
@end
