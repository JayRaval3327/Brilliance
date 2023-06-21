// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

public struct BlockStats: View {

    /// The title shown on top of the frame
    private let title: String
    /// This represent the main focus of the data you wants to show
    private let value: String
    /// `Optional`. Use subtitle to give more context about the data
    private let subtitle: String?
    /// `Optional`.This image give context to the user and attract attention.
    private let icon: ImageSource?
    /// Holds the data of the block
    private var blockStatsItem: [BlockStatsItem]?
    /// Holds the data of the block
    private var multipleBlockStatItem: [MultipleBlockStatsItem]?
    /// `Optional`. to apply to the block
    private let variant: BlockStatsVariant?

    @Environment(\.blockStatsStyle) private var style

    /// Create a new `BlockStats` View with a title, vaue and optional subtitle
    /// - Parameters:
    ///   - title: The title shown on top of the frame
    ///   - subtitle: `Optional`. Use subtitle to give more context about the data
    ///   - value: This represent the main focus of the data you wants to show
    ///   - icon: `Optional`.This image give context to the user and attract attention.
    ///   - variant: `Optional`. to apply to the block
    public init (title: String,
                 subtitle: String?,
                 value: String,
                 icon: ImageSource?,
                 variant: BlockStatsVariant? = nil) {
        self.title = title
        self.value = value
        self.subtitle = subtitle
        self.icon = icon
        self.variant = variant
    }

    /// Create a new `BlockStats` View with a title, value, optional subtitle, graph and stats.
    /// This initializer should be used when you want to create a `BlockStat` with a one graph or  a `BlockStat` with a one graph and stats
    /// - Parameters:
    ///   - title: The title shown on top of the frame
    ///   - subtitle: `Optional`. Use subtitle to give more context about the data
    ///   - value: This represent the main focus of the data you wants to show
    ///   - icon: `Optional`.This image give context to the user and attract attention.
    ///   - items: Holds the information to display one graphs or one graphs and it's stats
    ///   - variant: `Optional`. to apply to the block
    public init (title: String,
                 subtitle: String?,
                 value: String,
                 icon: ImageSource?,
                 items: [BlockStatsItem] = [],
                 variant: BlockStatsVariant? = nil) {
        self.title = title
        self.value = value
        self.subtitle = subtitle
        self.icon = icon
        self.blockStatsItem = items
        self.variant = variant
    }

    /// Create a new `BlockStats` View with a title, value, optional subtitle, list of graph and it's stats.
    /// This initializer should be used when you want to create a `BlockStat` with a list of graphs and stats
    /// - Parameters:
    ///   - title: The title shown on top of the frame
    ///   - subtitle: `Optional`. Use subtitle to give more context about the data
    ///   - value: This represent the main focus of the data you wants to show
    ///   - icon: `Optional`.This image give context to the user and attract attention.
    ///   - items: Holds the information to display the multple graphs and stats
    ///   - variant: `Optional`. to apply to the block
    public init (title: String,
                 subtitle: String?,
                 value: String,
                 icon: ImageSource?,
                 items: [MultipleBlockStatsItem] = [],
                 variant: BlockStatsVariant? = nil) {
        self.title = title
        self.value = value
        self.subtitle = subtitle
        self.icon = icon
        self.multipleBlockStatItem = items
        self.variant = variant
    }

    public var body: some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(for: "block-stats", variant: self.variant)) {
            VStack(alignment: .leading, spacing: 2) {
                HStack {
                    Text(self.title)
                        .lineLimit(2)
                        .fixedSize(horizontal: false, vertical: true)
                        .style("title")
                    Spacer()
                    if let icon {
                        MaisonKitImage(source: icon)
                            .frame(width: 12, height: 12)
                    }
                }
                self.style.makeBody(configuration: BlockStatsStyleConfiguration(value: self.value,
                                                                                subTitle: self.subtitle,
                                                                                blockStatsItems: self.blockStatsItem,
                                                                                multipleBlockStatsItems: self.multipleBlockStatItem))
                .eraseToAnyView()
            }
            .padding(.vertical, 6)
            .padding(.horizontal, 10)
            .style("background")
        }
    }
}

#if DEBUG
struct BlockStats_Previews: PreviewProvider {
    static var previews: some View {
        ScrollView {
            VStack {
                BlockStats(title: "Title",
                           subtitle: "Subtitle",
                           value: "Value",
                           icon: .styledImage(identifier: "icon-right"),
                           variant: .large)
                .blockStatsTitleStyle(.vertical)

                BlockStats(title: "Title",
                           subtitle: "Subtitle",
                           value: "Value",
                           icon: .styledImage(identifier: "icon-right"),
                           items: [.init(value: 0.6)],
                           variant: .large)
                .blockStatsTitleStyle(.vertical)
                BlockStats(title: "Title",
                           subtitle: "Subtitle",
                           value: "Value",
                           icon: .styledImage(identifier: "icon-right"),
                           items: [.init(itemTitle: "One", itemValue: "60%", value: 0.6),
                                   .init(itemTitle: "Two", itemValue: "30%", value: 0.3, variant: .two),
                                   .init(itemTitle: "Three", itemValue: "10%", value: 0.1, variant: .three),
                                   .init(itemTitle: "Four", itemValue: "0%", value: 0.0, variant: .four),
                                   .init(itemTitle: "One", itemValue: "60%", value: 0.6),
                                   .init(itemTitle: "Two", itemValue: "30%", value: 0.3, variant: .two),
                                   .init(itemTitle: "Three", itemValue: "10%", value: 0.1, variant: .three),
                                   .init(itemTitle: "Four", itemValue: "0%", value: 0.0, variant: .four)],
                           variant: .large)
                .blockStatsStyle(.twoColumns)
                .blockStatsTitleStyle(.vertical)

                BlockStats(title: "Title",
                           subtitle: "Subtitle Block",
                           value: "Value",
                           icon: .styledImage(identifier: "icon-right"),
                           items: [.init(subtitle: "subTitle",
                                         statItems: [.init(itemTitle: "One", itemValue: "60%", value: 0.6),
                                                     .init(itemTitle: "Two", itemValue: "30%", value: 0.3, variant: .two),
                                                     .init(itemTitle: "Three", itemValue: "10%", value: 0.1, variant: .three),
                                                     .init(itemTitle: "Four", itemValue: "0%", value: 0.0, variant: .four)]),
                                   .init(subtitle: "subTitle2",
                                         statItems: [.init(itemTitle: "One", itemValue: "60%", value: 0.6),
                                                     .init(itemTitle: "Two", itemValue: "30%", value: 0.3, variant: .two),
                                                     .init(itemTitle: "Three", itemValue: "10%", value: 0.1, variant: .three),
                                                     .init(itemTitle: "Four", itemValue: "0%", value: 0.0, variant: .four)])],
                           variant: .large)
                .blockStatsStyle(.twoColumns)
                .blockStatsTitleStyle(.horizontal)
            }
            VStack {
                BlockStats(title: "Title",
                           subtitle: "Subtitle",
                           value: "Value",
                           icon: .styledImage(identifier: "icon-right"),
                           items: [.init(itemTitle: "One", itemValue: "60%", value: 0.6),
                                   .init(itemTitle: "Two", itemValue: "30%", value: 0.3, variant: .two),
                                   .init(itemTitle: "Three", itemValue: "10%", value: 0.1, variant: .three),
                                   .init(itemTitle: "Four", itemValue: "0%", value: 0.0, variant: .four)],
                           variant: .circleWide)
                .blockStatsStyle(.single)

                BlockStats(title: "Title",
                           subtitle: "long decs long desc long desc long desc long desc long desc long desc long desc long desc",
                           value: "Value",
                           icon: .styledImage(identifier: "icon-right"),
                           items: [.init(value: 0.6),
                                   .init(value: 0.3, variant: .two),
                                   .init(value: 0.1, variant: .three),
                                   .init(value: 0.0, variant: .four)],
                           variant: .circle2Wide)
                .blockStatsStyle(.singleWithDesc)

                BlockStats(title: "Title",
                           subtitle: "Subtitle",
                           value: "Value",
                           icon: .styledImage(identifier: "icon-right"),
                           items: [.init(itemTitle: "One", itemValue: "60%", value: 0.6),
                                   .init(itemTitle: "Two", itemValue: "30%", value: 0.3, variant: .two),
                                   .init(itemTitle: "Three", itemValue: "10%", value: 0.1, variant: .three),
                                   .init(itemTitle: "Four", itemValue: "0%", value: 0.0, variant: .four)],
                           variant: .circle3Wide)
                .blockStatsStyle(.multiple)
            }
        }.padding(10)
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
