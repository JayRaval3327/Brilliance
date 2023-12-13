// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import WebKit

/// A protocol to handle the `WebView` navigation.
public protocol WebViewNavigationDelegate: AnyObject {

    /// Invoked when content starts arriving for the main frame.
    /// - Parameter url: The navigation URL.
    func didStartNavigating(to url: URL)

    /// Invoked when a main frame navigation completes.
    /// - Parameter url: The navigation URL.
    func didFinishNavigating(to url: URL)

    /// Invoked when an error occurs during a committed main frame
    /// - Parameters:
    ///   - url: The navigation URL.
    ///   - error: The error that occurred.
    func didFailNavigation(to url: URL, with error: Error)

    /// Decides whether to allow or cancel a navigation.
    /// - Parameter url: The navigation URL.
    /// - Returns: The navigation policy.
    func shouldAllowNavigation(to url: URL) -> WKNavigationActionPolicy
}

public extension WebViewNavigationDelegate {

    func didStartNavigating(to url: URL) { }

    func didFinishNavigating(to url: URL) { }

    func didFailNavigation(to url: URL, with error: Error) { }

    func shouldAllowNavigation(to url: URL) -> WKNavigationActionPolicy { return .allow }
}
