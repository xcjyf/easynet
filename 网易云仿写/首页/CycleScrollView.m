//
//  CycleScrollView.m
//  网易云仿写
//
//  Created by 王子鸣 on 2026/6/4.
//

#import "CycleScrollView.h"

@interface CycleScrollView () <UIScrollViewDelegate>
@property (nonatomic, strong) UIScrollView *scrollView;
@property (nonatomic, strong) UIPageControl *pageControl;
@property (nonatomic, strong) NSMutableArray<UIImageView *> *imageViews;
@property (nonatomic, strong) NSTimer *timer;
@property (nonatomic, assign) NSInteger realPage; // 真实页码
@end

@implementation CycleScrollView

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        UIScrollView *scrollView = [[UIScrollView alloc] initWithFrame:self.bounds];
                scrollView.pagingEnabled = YES;
                scrollView.showsHorizontalScrollIndicator = NO;
                scrollView.showsVerticalScrollIndicator = NO;
                scrollView.bounces = NO;                // 关键
                scrollView.alwaysBounceVertical = NO;   // 关键
                scrollView.delegate = self;
                [self addSubview:scrollView];
                self.scrollView = scrollView;
        [self setup];
    }
    return self;
}

- (void)setup {
    // 滚动视图
    _scrollView = [[UIScrollView alloc] initWithFrame:self.bounds];
    _scrollView.pagingEnabled = YES;
    _scrollView.showsHorizontalScrollIndicator = NO;
    _scrollView.bounces = NO;
    _scrollView.delegate = self;
    [self addSubview:_scrollView];
    
    // 分页控件
    _pageControl = [[UIPageControl alloc] init];
    _pageControl.currentPageIndicatorTintColor = [UIColor whiteColor];
    _pageControl.pageIndicatorTintColor = [UIColor lightGrayColor];
    _pageControl.hidesForSinglePage = YES;
    [self addSubview:_pageControl];
    
    // 默认自动滚动间隔 2 秒
    _autoScrollInterval = 2.0;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat w = self.bounds.size.width;
    CGFloat h = self.bounds.size.height;
    self.scrollView.frame = self.bounds;
    
    if (self.imageViews.count > 0) {
        self.scrollView.contentSize = CGSizeMake(w * self.imageViews.count, h);
        for (NSInteger i = 0; i < self.imageViews.count; i++) {
            self.imageViews[i].frame = CGRectMake(w * i, 0, w, h);
        }
        // 默认显示真实的第一张（索引 1）
        [self.scrollView setContentOffset:CGPointMake(w, 0) animated:NO];
    }
    
    // PageControl 位置：底部居中
    CGFloat pageW = 100;
    CGFloat pageH = 30;
    self.pageControl.frame = CGRectMake((w - pageW) / 2, h - pageH, pageW, pageH);
}

- (void)setImages:(NSArray<UIImage *> *)images {
    _images = images;
    if (images.count == 0) return;
    
    // 扩展数据源：[最后一张, 原图0, 原图1, ..., 原图n-1, 第一张]
    NSMutableArray *extended = [NSMutableArray array];
    [extended addObject:images.lastObject];
    [extended addObjectsFromArray:images];
    [extended addObject:images.firstObject];
    
    // 移除旧子视图
    for (UIView *sub in self.scrollView.subviews) {
        [sub removeFromSuperview];
    }
    self.imageViews = [NSMutableArray array];
    for (UIImage *img in extended) {
        UIImageView *iv = [[UIImageView alloc] initWithImage:img];
        iv.contentMode = UIViewContentModeScaleAspectFill;
        iv.clipsToBounds = YES;
        [self.scrollView addSubview:iv];
        [self.imageViews addObject:iv];
    }
    
    self.pageControl.numberOfPages = images.count;
    self.realPage = 0;
    self.pageControl.currentPage = 0;
    [self setNeedsLayout];
}

- (void)setAutoScrollInterval:(NSTimeInterval)autoScrollInterval {
    _autoScrollInterval = autoScrollInterval;
    [self startTimer];
}

- (void)startTimer {
    [self stopTimer];
    if (self.autoScrollInterval <= 0 || self.images.count <= 1) return;
    self.timer = [NSTimer scheduledTimerWithTimeInterval:self.autoScrollInterval target:self selector:@selector(nextPage) userInfo:nil repeats:YES];
    [[NSRunLoop mainRunLoop] addTimer:self.timer forMode:NSRunLoopCommonModes];
}

- (void)stopTimer {
    if (self.timer) {
        [self.timer invalidate];
        self.timer = nil;
    }
}

- (void)nextPage {
    CGFloat w = self.scrollView.bounds.size.width;
    if (w == 0) return;
    NSInteger currentIdx = (NSInteger)(self.scrollView.contentOffset.x / w + 0.5);
    NSInteger total = self.imageViews.count;
    if (currentIdx + 1 >= total) {
        // 滚动到最后一张（副本），带动画，由代理校正
        [self.scrollView setContentOffset:CGPointMake(w * (total - 1), 0) animated:YES];
    } else {
        [self.scrollView setContentOffset:CGPointMake(w * (currentIdx + 1), 0) animated:YES];
    }
}

- (void)scrollViewWillBeginDragging:(UIScrollView *)scrollView {
    [self stopTimer];
}

- (void)scrollViewDidEndDragging:(UIScrollView *)scrollView willDecelerate:(BOOL)decelerate {
    if (!decelerate) {
        [self adjustAfterScroll:scrollView];
    }
}

- (void)scrollViewDidEndDecelerating:(UIScrollView *)scrollView {
    [self adjustAfterScroll:scrollView];
}

- (void)scrollViewDidEndScrollingAnimation:(UIScrollView *)scrollView {
    [self adjustAfterScroll:scrollView];
}

- (void)adjustAfterScroll:(UIScrollView *)scrollView {
    CGFloat w = scrollView.bounds.size.width;
    if (w == 0) return;
    NSInteger idx = (NSInteger)(scrollView.contentOffset.x / w + 0.5);
    NSInteger total = self.imageViews.count;
    
    if (idx == 0) {
        // 滑到最左边（最后一张的副本），跳转到真实最后一张
        [scrollView setContentOffset:CGPointMake(w * (total - 2), 0) animated:NO];
        self.realPage = self.images.count - 1;
    } else if (idx == total - 1) {
        // 滑到最右边（第一张的副本），跳转到真实第一张
        [scrollView setContentOffset:CGPointMake(w, 0) animated:NO];
        self.realPage = 0;
    } else {
        self.realPage = idx - 1;
    }
    self.pageControl.currentPage = self.realPage;
    [self startTimer];
}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    CGFloat w = scrollView.bounds.size.width;
    if (w == 0) return;
    NSInteger idx = (NSInteger)(scrollView.contentOffset.x / w + 0.5);
    NSInteger total = self.imageViews.count;
    if (idx == 0) {
        self.pageControl.currentPage = self.images.count - 1;
    } else if (idx == total - 1) {
        self.pageControl.currentPage = 0;
    } else if (idx > 0 && idx < total - 1) {
        self.pageControl.currentPage = idx - 1;
    }
}

- (void)dealloc {
    [self stopTimer];
}

@end
