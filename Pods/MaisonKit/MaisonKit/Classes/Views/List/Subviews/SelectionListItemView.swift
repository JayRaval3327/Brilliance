// Copyright © 2021 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI
import MaisonKitUI

/// The object to model each selection option
public struct SelectionListItem: Identifiable {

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
