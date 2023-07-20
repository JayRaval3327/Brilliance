// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI

public struct StatItemData: Identifiable {
    public let id = UUID()
    /// The title to display on the leading edge of the component, after the color
    public let title: String
    /// The subtitle to display on the trailing edge of the component
    public let subtitle: String
    /// A color indicator to display on the leading edge of the component
    public let color: Color
    ///  A variant to use for the background color of the small indicator.
    public let graphItemVariant: GraphItemVariant?

    /// Creates a new `StatItemData`
    /// A component that displays a color, a title and a subtitle on a horzontal axis.
    /// - Parameters:
    ///   - title: The title to display on the leading edge of the component, after the color
    ///   - subtitle: The subtitle to display on the trailing edge of the component
    ///   - color: A color indicator to display on the leading edge of the component
    public init(title: String,
                subtitle: String,
                color: Color) {
        self.title = title
        self.subtitle = subtitle
        self.color = color
        self.graphItemVariant = nil
    }

    /// Creates a new `StatItemData`
    /// A component that displays a color (from a variant applied to `graph-item`), a title and a subtitle on a horzontal axis.
    /// - Parameters:
    ///   - title: The title to display on the leading edge of the component, after the color
    ///   - subtitle: The subtitle to display on the trailing edge of the component
    ///   - itemVariant: A variant to use for the background color of the small indicator.
    public init(title: String,
                subtitle: String,
                itemVariant: GraphItemVariant) {
        self.title = title
        self.subtitle = subtitle
        self.graphItemVariant = itemVariant
        self.color = .clear
    }
}
