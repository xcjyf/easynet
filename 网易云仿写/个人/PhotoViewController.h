//
//  PhotoViewController.h
//  网易云仿写
//
//  Created by 王子鸣 on 2026/6/2.
//

#import <UIKit/UIKit.h>

typedef void (^SelectImageBlock)(UIImage *selectedImage);

@interface PhotoViewController : UIViewController

@property (nonatomic, copy) SelectImageBlock onSelectImage;

@end
