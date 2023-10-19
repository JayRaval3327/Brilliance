//  Copyright © 2023 LVMH. All rights reserved.

import MaisonKitUI
import WebKit

/// A desciptor for presenting html page in a web view.
public struct HTMLRouteDescriptor: RouteDescriptor {
    public static let identifier: Identifier = "HTMLRouteDescriptor"

    /// The source of HTML.
    public let htmlSource: HTMLSceneSource

    /// Creates a new instance of `HTMLRouteDescriptor`
    /// - Parameter htmlSource: The source of HTML.
    public init(htmlSource: HTMLSceneSource) {
        self.htmlSource = htmlSource
    }
}
