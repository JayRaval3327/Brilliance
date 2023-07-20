// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI

/// The `BlockStatsItem` is used to hold the data of the Graphs and Stats of `BlockStats` component.
public struct BlockStatsItem: Identifiable {
    public let id = UUID()

    /// Holds the data that will be used to create the `Graph`
    public let graphItem: Graph.Item
    /// Holds the data that will be used to create the`StatItem`
    public let statItem: StatItemData?

    /// Create the object that holds the data used to generate the graphItem and statItems
    /// - Parameters:
    ///   - itemTitle: Will be used to describe the stats title in the `StatItem`
    ///   - itemValue: Will be used to describe the stats value in `StatItem`
    ///   - value: Will be used to show the progress of the `Graph`
    ///   - color: The variant will be applied to show the progress color and stat indication color.
    public init (itemTitle: String? = nil, itemValue: String? = nil, value: Double, color: Color) {
        self.graphItem = .init(value: value, color: color)
        if itemTitle == nil && itemValue == nil {
            self.statItem = nil
        } else {
            self.statItem = .init(title: itemTitle ?? "", subtitle: itemValue ?? "", color: color)
        }
    }
    /// Create the object that holds the data used to generate the graphItem and statItems
    /// - Parameters:
    ///   - itemTitle: Will be used to describe the stats title in the `StatItem`
    ///   - itemValue: Will be used to describe the stats value in `StatItem`
    ///   - value: Will be used to show the progress of the `Graph`
    ///   - variant: The variant will be applied to show the progress and stat indication color.
    public init (itemTitle: String? = nil, itemValue: String? = nil, value: Double, variant: GraphItemVariant = .accent) {
        self.graphItem = .init(value: value, variant: variant)
        if itemTitle == nil && itemValue == nil {
            self.statItem = nil
        } else {
            self.statItem = .init(title: itemTitle ?? "", subtitle: itemValue ?? "", itemVariant: variant)
        }
    }
}
