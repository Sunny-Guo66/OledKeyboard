#import <UIKit/UIKit.h>

@interface UIKeyboard : UIView
+ (instancetype)activeKeyboard;
@end

%hook UIKeyboard
- (void)displayLayer:(id)arg1 {
    %orig;
    self.backgroundColor = [UIColor blackColor];
}
// 兜底拦截，防止系统后面改回浅色
- (void)setBackgroundColor:(UIColor *)color {
    %orig([UIColor blackColor]);
}
%end

@interface UIPredictionViewController : UIViewController
@end

%hook UIPredictionViewController
- (id)_currentTextSuggestions {
    UIKeyboard *keyboard = [%c(UIKeyboard) activeKeyboard];
    [self.view setBackgroundColor:[UIColor blackColor]];
    keyboard.backgroundColor = [UIColor blackColor];
    return %orig;
}
%end

@interface UIKeyboardDockView : UIView
@end

%hook UIKeyboardDockView
- (void)layoutSubviews {
    %orig;
    self.backgroundColor = [UIColor blackColor];
}
- (void)setBackgroundColor:(UIColor *)color {
    %orig([UIColor blackColor]);
}
%end

%hook UIInputView
- (void)layoutSubviews {
    %orig;
    if ([self isKindOfClass:NSClassFromString(@"TUIEmojiSearchInputView")]
     || [self isKindOfClass:NSClassFromString(@"_SFAutoFillInputView")]) {
        self.backgroundColor = [UIColor blackColor];
    }
}
%end

@interface UIKBVisualEffectView : UIVisualEffectView
@property (nonatomic, copy, readwrite) NSArray *backgroundEffects;
@end

%hook UIKBVisualEffectView
- (void)layoutSubviews {
    %orig;
    self.backgroundEffects = nil;
    self.backgroundColor = [UIColor blackColor];
}
- (void)setBackgroundColor:(UIColor *)color {
    %orig([UIColor blackColor]);
}
%end