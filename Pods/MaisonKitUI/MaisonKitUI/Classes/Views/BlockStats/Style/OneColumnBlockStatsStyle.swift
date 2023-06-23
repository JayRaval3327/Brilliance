// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// The default `blockStats` style. Displays a blockStat title that contains subtitle and values
/// Also can displays the single graph with default `GraphShape`
/// in addition it can be used to display multiple graph with default `GraphShape` and it's stats. the stats will be displayed as one clolumn.
/// Also it can be used to display list of multiple graphs with default `GraphShape` and it's stats. the stats of each graph will be displayed as one clolumn.
public struct OneColumnBlockStatsStyle: BlockStatsStyle {

    /// Create new `OneColumnBlockStatsStyle`
    public init() { }

    @ViewBuilder
    public func makeBody(configuration: Configuration) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            BlockStats.Title(value: configuration.value ?? "",
                             subtitle: configuration.subtitle)
            if let graphsData = configuration.multipleBlockStatsItems {
                ForEach(graphsData, id: \.id) { graphData in
                    VStack(alignment: .leading, spacing: 0) {
                        Text(graphData.subtitle)
                            .style("subtitle")
                        if graphData.statItems.count == 1, let data = graphData.statItems.first?.graphItem {
                            Graph(item: data)
                                .frame(height: 5)
                        } else {
                            let data = graphData.statItems.map({$0.graphItem})
                            Graph(items: data)
                                .frame(height: 5)
                        }
                        let stats = graphData.statItems.compactMap({$0.statItem})
                        if stats.count > 0 {
                            VStack(spacing: 0) {
                                ForEach(stats, id: \.id) { data in
                                    StatItem(data: data)
                                }
                            }
                        }
                    }
                }

            } else if let graphData = configuration.blockStatsItems {
                VStack(spacing: 0) {
                    if graphData.count == 1, let data = graphData.first?.graphItem {
                        Graph(item: data)
                            .frame(height: 5)
                    } else {
                        Graph(items: graphData.map({$0.graphItem}))
                            .frame(height: 5)
                    }
                    let stats = graphData.compactMap({$0.statItem})
                    if stats.count > 0 {
                        VStack(spacing: 0) {
                            ForEach(stats, id: \.id) { data in
                                StatItem(data: data)
                            }
                        }
                    }
                }
            }
        }
    }
}

extension BlockStatsStyle where Self == OneColumnBlockStatsStyle {
    /// Convenience var to create a new `BlockStatsStyle` of type `OneColumnBlockStatsStyle`
    public static var oneColumn: some BlockStatsStyle { return OneColumnBlockStatsStyle() }
}
