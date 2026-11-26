// ReChrome - experiment: make Google's sign-in page accept old Chrome (iOS 10).
// Approach borrowed from TubeReplacer (GPLv3, (c) Preloading): use the "lite" sign-in
// flow, hide the browser-upgrade box, and present a newer User-Agent.
#import <UIKit/UIKit.h>

static NSString *const kRCUserAgent =
    @"Mozilla/5.0 (iPhone; CPU iPhone OS 10_3 like Mac OS X) AppleWebKit/603.1.30 "
    @"(KHTML, like Gecko) Version/10.0 Mobile/14E277 Safari/602.1";

%hook UIWebView
- (void)loadRequest:(NSURLRequest *)request {
    NSURL *url = request.URL;
    if ([url.host isEqualToString:@"accounts.google.com"]) {
        NSMutableURLRequest *r = [request mutableCopy];
        NSString *old = [r valueForHTTPHeaderField:@"Cookie"];
        NSString *cookie = old.length ? [old stringByAppendingString:@"; hideBrowserUpgradeBox=true"]
                                      : @"hideBrowserUpgradeBox=true";
        [r setValue:cookie forHTTPHeaderField:@"Cookie"];
        [r setValue:kRCUserAgent forHTTPHeaderField:@"User-Agent"];
        NSLog(@"[ReChrome] UIWebView sign-in request: %@", url);
        %orig(r);
        return;
    }
    %orig;
}
%end

// Log every WKWebView navigation to accounts.google.com too, so we can tell which
// web view Chrome really uses for sign-in.
%hook WKWebView
- (id)loadRequest:(NSURLRequest *)request {
    if ([request.URL.host isEqualToString:@"accounts.google.com"]) {
        NSLog(@"[ReChrome] WKWebView sign-in request: %@", request.URL);
    }
    return %orig;
}
%end

%ctor {
    // newer default UA for anything that reads it from user defaults
    [[NSUserDefaults standardUserDefaults] registerDefaults:@{@"UserAgent": kRCUserAgent}];
    NSLog(@"[ReChrome] loaded");
}
