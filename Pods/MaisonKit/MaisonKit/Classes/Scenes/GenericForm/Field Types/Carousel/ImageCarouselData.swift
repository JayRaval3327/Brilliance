// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI

/// An object used to create a carousel item that displays a large visual indicator and a text item below it.
public struct ImageCarouselData: Identifiable {

    /// The content in the image carousel
    public enum Content {
        /// A color to display
        case color(Color)
        /// A hex value to transform in to a `Color` to display
        case hex(String)
        /// An image to load
        case image(ImageSource)
        /// A string to show on the content. This is usually just a set of initials.
        case string(String)
    }

    public let id: String
    /// The content in the image carousel. This will be the item that is shown most prominently in the form.
    public let content: Content
    /// The subtitle to show in the form. This is displayed below the content.
    public let subtitle: String
    /// A badge value to display next to the subtitle.
    public let badge: String?

    /// Creates a new `ImageCarouselData` with the given parameters
    /// - Parameters:
    ///   - id: A stable identity to uniquely identify this item
    ///   - content: The content in the image carousel. This will be the item that is shown most prominently in the form.
    ///   - subtitle: The subtitle to show in the form. This is displayed below the content.
    ///   - badge: A badge value to display next to the subtitle.
    public init(id: String, content: Content, subtitle: String, badge: String?) {
        self.id = id
        self.content = content
        self.subtitle = subtitle
        self.badge = badge
    }
}

extension ImageCarouselData: Equatable {
    public static func == (lhs: ImageCarouselData, rhs: ImageCarouselData) -> Bool {
        return lhs.id == rhs.id
    }
}
