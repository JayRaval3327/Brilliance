// Copyright © 2023 LVMH. All rights reserved.

import Foundation

public struct NewsWidgetItem {
    /// The item's ID
    let id: String
    /// The article's title
    let title: String
    /// The image to display that is related to the article
    let image: ImageSource
    /// The description (for example, a summary of the article)
    let content: String
    /// The link to redirect to the article's details
    let url: URL
    /// Creates a news article
    /// - Parameters:
    ///   - id: The item's ID
    ///   - title: Description of the article
    ///   - image: The image to display that is related to the article
    ///   - content: the description (for example, a summary of the article)
    ///   - url: The link to redirect to the article's details
    public init(id: String, title: String, image: ImageSource, content: String, url: URL) {
        self.id = id
        self.title = title
        self.image = image
        self.content = content
        self.url = url
    }
}
