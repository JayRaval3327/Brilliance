// Copyright © 2021 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI
import MaisonKitUI

/// The object to model each selection option
public struct SelectionListItem: Identifiable {
    @available(*, unavailable, message: "Deprecated on version 0.27.0. `content` has been deprecated in favor of initialising directly with a `color` or `image`")
    /// The content of the item
    public enum Content {
        case image(ImageSource)
        case color(Color)
        case custom(SelectionItemContentView)
    }

    /// The ID for this selection option.
    public let id: String
    /// The item title to display.
    public let title: String
    /// The subtitle to be displayed in the trailing view..
    public let subtitle: String?
    /// The optional badge view to display next to the title
    public let badge: String?
    /// Defines whether or not this selection list item should be enabled.
    public let isEnabled: Bool
    /// A view to show leading to the title it can be image or color
    public let image: ImageSource?
    /// A view to show leading to the title it can be image or color
    public let color: Color?
    /// The tag view builder to show at the row traling
    public let tag: (any View)?

    /// Creates a new `SelectionListItem`
    /// - Parameters:
    ///   - id: The ID for this selection option.
    ///   - title: The item title to display.
    ///   - content: The content that defines whether we will show an image or color in this selection option view.
    ///   - isEnabled: Defines whether or not this selection list item should be enabled.
    @available(*, unavailable, message: """
                Deprecated on version 0.27.0. has been deprecated in favor
                of init(id:title:subtitle:badge:image:tag:isEnabled:)
                or init(id:title:subtitle:badge:color:tag:isEnabled:)
                """)
    public init(id: String, title: String, content: Content? = nil, isEnabled: Bool = true) {
        self.id = id
        self.title = title
        self.isEnabled = isEnabled
        switch content {
        case .image(let image):
            self.image = image
            self.color = nil
            self.tag = nil
        case .color(let color):
            self.color = color
            self.image = nil
            self.tag = nil
        case .custom(let custom):
            self.tag = custom.makeBody()
            self.image = nil
            self.color = nil
        default:
            self.image = nil
            self.color = nil
            self.tag = nil
        }
        self.badge = nil
        self.subtitle = nil
    }
    /// Creates a new `SelectionListItem`
    /// - Parameters:
    ///   - id: The ID for this selection option.
    ///   - title: The item title to display.
    ///   - subtitle: The optional subtitle view to display next to the title.
    ///   - content: The content that defines whether we will show an image or color in this selection option view.
    ///   - isEnabled: Defines whether or not this selection list item should be enabled.
    @available(*, unavailable, message: """
                Deprecated on version 0.27.0. has been deprecated in favor
                of init(id:title:subtitle:badge:image:tag:isEnabled:)
                or init(id:title:subtitle:badge:color:tag:isEnabled:)
                """)
    public init(id: String,
                title: String,
                subtitle: String?,
                content: Content? = nil,
                isEnabled: Bool = true) {
        self.id = id
        self.title = title
        self.badge = subtitle
        self.isEnabled = isEnabled
        switch content {
        case .image(let image):
            self.image = image
            self.color = nil
            self.tag = nil
        case .color(let color):
            self.color = color
            self.image = nil
            self.tag = nil
        case .custom(let custom):
            self.tag = custom.makeBody()
            self.image = nil
            self.color = nil
        default:
            self.image = nil
            self.color = nil
            self.tag = nil
        }
        self.subtitle = nil
    }

    /// Creates a new `SelectionListItem`
    /// - Parameters:
    ///   - id: The ID for this selection option.
    ///   - title: The item title to display.
    ///   - subtitle: The optional subtitle view to display next to the title.
    ///   - badge: `Optional` badge value to display next to the title.
    ///   - image: optional. an image to show leading to the title
    ///   - tag: the tag view builder to show at the row traling
    ///   - isEnabled: Defines whether or not this selection list item should be enabled.
    public init(id: String,
                title: String,
                subtitle: String? = nil,
                badge: String? = nil,
                image: ImageSource? = nil,
                tag: (any View)? = nil,
                isEnabled: Bool = true) {
        self.id = id
        self.title = title
        self.subtitle = subtitle
        self.badge = badge
        self.isEnabled = isEnabled
        self.image = image
        self.tag = tag
        self.color = nil
    }

    /// Creates a new `SelectionListItem`
    /// - Parameters:
    ///   - id: The ID for this selection option.
    ///   - title: The item title to display.
    ///   - subtitle: The optional subtitle view to display next to the title.
    ///   - badge: `Optional` badge value to display next to the title.
    ///   - color: color to show leading to the title
    ///   - tag: the tag view builder to show at the row traling
    ///   - isEnabled: Defines whether or not this selection list item should be enabled.
    public init(id: String,
                title: String,
                subtitle: String? = nil,
                badge: String? = nil,
                color: Color? = nil,
                tag: (any View)? = nil,
                isEnabled: Bool = true) {
        self.id = id
        self.title = title
        self.subtitle = subtitle
        self.badge = badge
        self.isEnabled = isEnabled
        self.color = color
        self.tag = tag
        self.image = nil
    }

    /// Creates a new `SelectionListItem`
    /// - Parameters:
    ///   - id: The ID for this selection option.
    ///   - title: The item title to display.
    public init(id: String, title: String) {
        self.id = id
        self.title = title
        self.subtitle = nil
        self.badge = nil
        self.isEnabled = true
        self.color = nil
        self.tag = nil
        self.image = nil
    }
}

@available(*, unavailable, message: "Deprecated on version 0.27.0. `SelectionListItem` no longer supports custom views for content.")
/// A protocol for implementing a custom content of selection list item
public protocol SelectionItemContentView {
    /// Build the view for the custom content of selection list item
    /// - Returns: A type-erased `View` for the content
    func makeBody() -> AnyView
}

extension SelectionListItem: Equatable {
    public static func == (lhs: SelectionListItem, rhs: SelectionListItem) -> Bool {
        return lhs.id == rhs.id
    }
}

struct SelectionListItemView: View {

    private let item: SelectionListItem

    init(item: SelectionListItem) {
        self.item = item
    }

    var body: some View {
        HStack(spacing: 2) {
            Text(verbatim: self.item.title)
                .style("title")
                .padding(.vertical, 15)
            if let badge = self.item.badge {
                Badge(value: badge)
            }
            Spacer()
            if let itemContent = self.item.tag {
                itemContent.eraseToAnyView()
            }
        }
    }
}
