// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

public struct StatItem: View {
    private let title: String
    private let subtitle: String
    private let color: Color
    private let graphItemVariant: GraphItemVariant?

    /// Creates a new `StatItem`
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

    /// Creates a new `StatItem`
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

    /// Creates a new `StatItem`
    /// - Parameter data: Holds the data will be used to create a `StatItem`
    public init(data: StatItemData) {
        self.title = data.title
        self.subtitle = data.subtitle
        self.graphItemVariant = data.graphItemVariant
        self.color = data.color
    }

    public var body: some View {
        StylableGroup("stat-item") {
            HStack(alignment: .firstTextBaseline) {
                Label(title: {
                    Text(self.title)
                        .style("title")
                }, icon: {
                    StylableGroup(StylistIdentifier.buildFullIdentifier(for: "graph-item", variant: self.graphItemVariant)) {
                        self.color
                            .frame(width: 5, height: 5)
                            .style("background")
                    }
                })
                Spacer()
                Text(self.subtitle)
                    .style("subtitle")
            }
            .style("background")
        }
    }
}

#if DEBUG
struct StatItem_Previews: PreviewProvider {
    static var previews: some View {
        VStack(spacing: 0) {
            StatItem(title: "Title", subtitle: "Value", color: .blue)
            StatItem(title: "Title", subtitle: "Value", color: .yellow)
            StatItem(title: "Title", subtitle: "Value", color: .red)
            StatItem(title: "Title", subtitle: "Value", itemVariant: .accent)
            StatItem(title: "Title", subtitle: "Value", itemVariant: .one)
            StatItem(title: "Title", subtitle: "Value", itemVariant: .four)
            VStack(spacing: 0) {
                StatItem(title: "Title is very long yes, Nehora asked me to do it", subtitle: "Value is very long yes, Nehora asked me to do it", color: .blue)
                StatItem(title: "Title is very long yes, Nehora asked me to do it", subtitle: "Value", color: .yellow)
                StatItem(title: "Title", subtitle: "Value is very long yes, Nehora asked me to do it", itemVariant: .two)
            }
        }
        .frame(width: 200)
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
