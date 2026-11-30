#import <UIKit/UIKit.h>

@interface UIKBBackdropView : UIView
@end

@interface UIKeyboard : UIView
@end

static BOOL isDarkMode() {
    return UITraitCollection.currentTraitCollection.userInterfaceStyle == UIUserInterfaceStyleDark;
}

%hook UIKBBackdropView
- (void)layoutSubviews {
    %orig;
    if (isDarkMode()) {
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
    if (isDarkMode()) {
        self.backgroundColor = [UIColor blackColor];
    } else {
        self.backgroundColor = nil;
    }
}
%end