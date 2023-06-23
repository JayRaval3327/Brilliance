// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI

/// The configuration for a given `BlockStats` view's style.
/// This configuration object holds the views that are available for any given `BlockStatsStyle` to work with.
public struct BlockStatsStyleConfiguration {
    /// The data used to create the graphs and stats
    public let blockStatsItems: [BlockStatsItem]?
    /// The data used to create multiple graphs and stats
    public let multipleBlockStatsItems: [MultipleBlockStatsItem]?
    /// Will be added to block as body
    public let value: String?
    /// Will be added to block as subtitle
    public let subtitle: String?

    /// Holds the values will be used in different configs
    /// - Parameters:
    ///   - value: will be added to block as body
    ///   - subTitle: will be added to block as subtitle
    ///   - blockStatsItems: The data used to create the graphs and stats
    ///   - multipleBlockStatsItems: The data used to create  multiple graphs and stats
    public init(value: String? = nil,
                subTitle: String? = nil,
                blockStatsItems: [BlockStatsItem]? = nil,
                multipleBlockStatsItems: [MultipleBlockStatsItem]? = nil) {
        self.blockStatsItems = blockStatsItems
        self.multipleBlockStatsItems = multipleBlockStatsItems
        self.value = value
        self.subtitle = subTitle
    }
}
