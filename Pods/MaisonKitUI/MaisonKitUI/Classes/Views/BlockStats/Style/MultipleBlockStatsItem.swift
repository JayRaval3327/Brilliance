// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI

/// The `MultipleBlockStatsItem` is used to hold the data of the nultiple Graphs and Stats of `BlockStats` component.
public struct MultipleBlockStatsItem: Identifiable {
    public let id = UUID()
    /// The text to show above the graph and items in a multi-graph block stat
    public let subtitle: String
    /// The array of items that are shown in a multi-graph block stat row
    public let statItems: [BlockStatsItem]

    /// Creates a new `MultipleBlockStatsItem`
    /// - Parameters:
    ///   - subtitle: The text to show above the graph and items in a multi-graph block stat
    ///   - statItems: The array of items that are shown in a multi-graph block stat row
    public init(subtitle: String, statItems: [BlockStatsItem]) {
        self.subtitle = subtitle
        self.statItems = statItems
    }
}
