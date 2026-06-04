//
//  CycleScrollView.h
//  网易云仿写
//
//  Created by 王子鸣 on 2026/6/4.
//

#import <UIKit/UIKit.h>

@interface CycleScrollView : UIView

@property (nonatomic, strong) NSArray <UIImage *> *images;
@property (nonatomic, assign) NSTimeInterval autoScrollInterval;

-(void) startTimer;
-(void) stopTimer;
@end
