#import <UIKit/UIKit.h>

@interface UIKBBackdropView : UIView
@end

@interface UIKeyboard : UIView
@end

static BOOL isSystemDarkMode() {
    return [UIScreen mainScreen].traitCollection.userInterfaceStyle == UIUserInterfaceStyleDark;
}

%hook UIKBBackdropView
- (void)layoutSubviews {
    %orig;
    if(isSystemDarkMode()){
        self.backgroundColor = [UIColor blackColor];
        self.layer.backgroundColor = [UIColor blackColor].CGColor;
    } else {
        self.backgroundColor = nil;
        self.layer.backgroundColor = nil;
    }
}
%end

%hook UIKeyboard
- (void)layoutSubviews {
    %orig;
    if(isSystemDarkMode()){
        self.backgroundColor = [UIColor blackColor];
    } else {
        self.backgroundColor = nil;
    }
}
%end