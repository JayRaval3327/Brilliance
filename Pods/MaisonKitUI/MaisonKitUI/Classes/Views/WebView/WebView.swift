// Copyright © 2020 LVMH. All rights reserved.

import SwiftUI
import WebKit

/// A container for using a WKWebView in SwiftUI
public struct WebView: View {

    private let htmlSource: HTMLSource
    private let didTapLink: ((URL) -> Void)?
    /// The configuration for the webview
    private let configuration: WKWebViewConfiguration?
    private weak var navigationDelegate: WebViewNavigationDelegate?
    @Binding private var contentHeight: CGFloat

    /// Web view that can present an HTML or a content of a page from a link
    /// - Parameters:
    ///   - htmlSource: The source of HTML.
    ///   - didTapLink: Optional. A closure to perform on tapping a link inside the web view. 
    ///   In case it's nil the navigation wil be applied inside the `WebView`.
    ///   - configuration: A collection of properties that you use to initialize a web view.
    ///   - navigationDelegate: A protocol to handle the `WebView` navigation.
    ///   - contentHeight: A binding to report back the height of the content in the web view.
    public init(htmlSource: HTMLSource,
                didTapLink: ((URL) -> Void)? = nil,
                configuration: WKWebViewConfiguration? = nil,
                navigationDelegate: WebViewNavigationDelegate? = nil,
                contentHeight: Binding<CGFloat>? = nil) {
        self.htmlSource = htmlSource
        self.didTapLink = didTapLink
        self.configuration = configuration
        self.navigationDelegate = navigationDelegate
        self._contentHeight = contentHeight ?? .constant(0)
    }

    public var body: some View {
        WebViewRepresentable(htmlSource: self.htmlSource,
                             didTapLink: self.didTapLink,
                             configuration: self.configuration,
                             navigationDelegate: self.navigationDelegate,
                             contentHeight: self.$contentHeight)
    }
}

#if DEBUG

// swiftlint:disable line_length
private let html = """
<html><head>
<meta name="viewport" content="width=device-width, initial-scale=1">
<style>
html {
  line-height: 1.25;
  font-size: 1.25em;
}
a {
  color: red;
  font-style: italic;
}
</style>
</head><body>Sed ut perspiciatis, unde omnis iste natus error sit voluptatem accusantium doloremque laudantium, totam rem aperiam eaque ipsa, quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt, explicabo. Nemo enim ipsam voluptatem, quia voluptas sit, aspernatur aut odit aut fugit, sed quia consequuntur magni dolores eos, qui ratione voluptatem sequi nesciunt, neque porro quisquam est, qui dolorem ipsum, quia dolor sit amet consectetur adipisci[ng] velit, sed quia non numquam [do] eius modi tempora inci[di]dunt, ut labore et dolore magnam aliquam quaerat voluptatem <a href="https://example.com">Privacy Policy</a></body></html>
"""
// swiftlint:enable line_length

struct WebView_Previews: PreviewProvider {
    static var previews: some View {
        VStack {
            WebView(htmlSource: .string(html))
        }.inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
