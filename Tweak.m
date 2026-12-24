#import <UIKit/UIKit.h>
#import <objc/message.h>
#import <objc/runtime.h>
#import "acc.h"

static BOOL has(id obj, NSString *nam) {
    return [NSStringFromClass([obj class]) containsString:nam];
}

static BOOL own(UINavigationController *nav, id cur) {
    NSArray *all = nav.viewControllers;
    NSUInteger pos = [all indexOfObjectIdenticalTo:cur];
    id top = pos == NSNotFound ? all.lastObject : pos > 0 ? all[pos - 1] : nil;
    if (has(top, @"TabBarController")) top = ivr(top, "currentController");
    return has(top, @"PeerInfoScreen") || has(top, @"SettingsScreen");
}

static void sho(UIViewController *obj, SEL cmd, BOOL ani) {
    struct objc_super sup = { obj, class_getSuperclass(objc_getClass("_TtC9PremiumUI18PremiumLimitScreen")) };
    ((void (*)(struct objc_super *, SEL, BOOL))objc_msgSendSuper)(&sup, cmd, ani);
    UINavigationController *nav = obj.navigationController;
    if (obj.view.hidden || !own(nav, obj)) return;
    id ctx = ivr(ivr(obj, "context"), "sharedContextImpl");
    if (!add(ivr(ctx, "accountManager"))) return;
    obj.view.hidden = YES;
    dispatch_async(dispatch_get_main_queue(), ^{
        [nav popViewControllerAnimated:NO];
    });
}

__attribute__((constructor)) static void ini(void) {
    Class cls = objc_getClass("_TtC9PremiumUI18PremiumLimitScreen");
    if (cls) class_addMethod(cls, @selector(viewWillAppear:), (IMP)sho, "v@:B");
}
