// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import StylableSwiftUI
import SwiftUI
import MaisonKitUI

/// A built-in widget that presents news information
public struct NewsWidget {

    private enum Labels {
        static let newsTitle = MKLocalizedString("home.widgets.news.title",
                                                 comment: "The text to show above the news widget as a title.")
    }

    /// The text to display above the news widget
    public let title: String
    /// The news items to display in the content of the widget.
    public let items: [NewsWidgetItem]

    /// Creates a new `NewsWidget`
    /// - Parameters:
    ///   - title: The text to display above the news widget
    ///   - items: The news items to display in the content of the widget.
    public init(title: String, items: [NewsWidgetItem]) {
        self.title = title
        self.items = items
    }

    /// Creates a new `NewsWidget` with a default title
    /// - Parameter items: The news items to display in the content of the widget.
    public init(items: [NewsWidgetItem]) {
        self.title = Labels.newsTitle
        self.items = items
    }
}
