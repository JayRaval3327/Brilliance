// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// An item of news to be displayed on the widget
public struct NewsWidgetItem {

    /// The content of the news item. This is either an HTML string or the URL to open in a different app.
    public enum Content {
        /// The content of this news item is an HTML string to be loaded in an embedded web view
        case html(String)
        /// The content of this news item is a URL to be opened in a third party app
        case url(URL)
    }

    /// The item's ID
    public let id: String
    /// The article's title
    public let title: String
    /// A subtitle to display on the news item.
    public let subtitle: String?
    /// The image to display that is related to the article
    public let image: ImageSource?
    /// The content of the news item. This is either an HTML string or the URL to open in a different app.
    public let content: Content

    /// Creates a news article
    /// - Parameters:
    ///   - id: The item's ID
    ///   - title: Description of the article
    ///   - image: The image to display that is related to the article
    ///   - subtitle: Optional. A subtitle to display below the title in the news item. Defaults to `nil`.
    ///   - content: the html text to display in an embedded web view
    public init(id: String, title: String, image: ImageSource?, subtitle: String? = nil, content: String) {
        self.id = id
        self.title = title
        self.image = image
        self.subtitle = subtitle
        self.content = .html(content)
    }

    /// Creates a news article
    /// - Parameters:
    ///   - id: The item's ID
    ///   - title: Description of the article
    ///   - image: The image to display that is related to the article
    ///   - subtitle: Optional. A subtitle to display below the title in the news item. Defaults to `nil`.
    ///   - url: The link to redirect to the article's details
    public init(id: String, title: String, image: ImageSource?, subtitle: String? = nil, url: URL) {
        self.id = id
        self.title = title
        self.image = image
        self.subtitle = subtitle
        self.content = .url(url)
    }
}
