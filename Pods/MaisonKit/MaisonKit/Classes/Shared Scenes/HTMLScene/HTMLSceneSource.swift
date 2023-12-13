// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// The source of HTML
public enum HTMLSceneSource {
    /// Load the HTML from a given URL
    case url(URL)
    /// The HTML is the associated value in this case
    /// - Parameters:
    ///   - html: The HTML is the associated value in this case.
    ///   - pageTitle: The navigation title.
    ///   - onClose: A closure to execute when the close button is tapped.
    ///   Passing in this closure will make the settings scene have a close button on the leading navigation bar edge.
    case string(html: String, pageTitle: String, onClose: ((UIViewController) -> Void)? = nil)
}
