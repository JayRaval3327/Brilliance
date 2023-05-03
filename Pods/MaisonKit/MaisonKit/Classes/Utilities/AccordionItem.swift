// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// An item that is displayed inside an accordion.
/// These items are collapsable and show the title if in collapsed mode and the title and content if in expanded mode.
public struct AccordionItem: Identifiable {

    /// The content type for the accordion item.
    /// The two options are plain-text and HTML.
    /// Depending on this type, the view that presents this will either be a webview or a regular text view.
    public enum ContentType {
        /// A text content type, with the text as the associated value
        case text(String)
        /// An HTML content type, with the HTML content as the associated value
        case html(String)
    }

    public let id: String
    /// The title for the item
    public let title: String
    /// The content for the item. If presented in an accordion this will be collapsible.
    public let content: ContentType

    /// Creates a new `AccordionItem`.
    /// - Parameters:
    ///   - id: The stable identifier for this accordion item
    ///   - title: The title for the item.
    ///   - content: The string content for the item. If presented in an accordion, this will be collapsible.
    public init(id: String = UUID().uuidString, title: String, content: ContentType) {
        self.id = id
        self.title = title
        self.content = content
    }
}
