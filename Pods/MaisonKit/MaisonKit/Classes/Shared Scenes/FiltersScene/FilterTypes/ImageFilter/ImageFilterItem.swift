// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI

/// The object to model each filter option
public struct ImageFilterItem: Identifiable, Equatable {

    /// The content of the item
    public enum Content {
        case image(ImageSource)
        case text(String)
        case color(Color)
    }

    /// The ID for this filter option.
    public let id: FilterValue
    /// The optional text to display beneath the content of this item
    public let title: String?
    /// The content that defines whether we will show an image, text or color in this filter option view.
    public let content: Content
    /// Whether this filter is enabled or not
    public let isEnabled: Bool
    /// The total matched items if the user will choose this filter item. In case of zero this item will be disabled.
    public let totalItems: Int?

    /// Creates a new `ImageFilterItemView.Item`
    /// - Parameters:
    ///   - id: The ID for this filter option.
    ///   - title: The optional text to display beneath the content of this item
    ///   - content: The content that defines whether we will show an image, text or color in this filter option view.
    ///   - isEnabled: Whether this filter is enabled or not
    public init(id: String, title: String?, content: Content, isEnabled: Bool = true) {
        self.id = id
        self.title = title
        self.content = content
        self.isEnabled = isEnabled
        self.totalItems = nil
    }

    /// Creates a new `ImageFilterItemView.Item`
    /// - Parameters:
    ///   - id: The ID for this filter option.
    ///   - title: The optional text to display beneath the content of this item
    ///   - content: The content that defines whether we will show an image, text or color in this filter option view.
    ///   - totalItems: The total matched items if the user will choose this filter item. In case of zero this item will be disabled.
    public init(id: String, title: String, content: Content, totalItems: Int) {
        self.id = id
        self.title = title
        self.content = content
        self.isEnabled = totalItems > 0
        self.totalItems = totalItems
    }

    // swiftlint:disable:next operator_whitespace
    public static func ==(lhs: Self, rhs: Self) -> Bool {
        return lhs.id == rhs.id
    }
}
