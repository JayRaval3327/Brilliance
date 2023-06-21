// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI

/// Displays a blockStat  with title that contains subtitle and values the a  multiple graph  with default `GraphShape` and it's stats. the stats will be displayed in two clolumns.
/// Also it can be used to display list of multiple graphs with default `GraphShape` and it's stats. the stats of each graph will be displayed in two clolumns.
public struct TwoColumnBlockStatsStyle: BlockStatsStyle {

    /// Creates a new `TwoColumnBlockStatsStyle`
    public init() { }

    @ViewBuilder
    public func makeBody(configuration: Configuration) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            BlockStats.Title(value: configuration.value ?? "",
                             subtitle: configuration.subtitle)
            if let graphsData = configuration.multipleBlockStatsItems {
                ForEach(graphsData, id: \.id) { graphData in
                    VStack(alignment: .leading, spacing: 4) {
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
                            LazyVGrid(columns: Array(repeating: GridItem(), count: 2), spacing: 5) {
                                ForEach(stats, id: \.id) { data in
                                    StatItem(data: data)
                                }
                            }
                        }
                    }
                }
            } else if let graphData = configuration.blockStatsItems {
                if graphData.count == 1, let data = graphData.first?.graphItem {
                    Graph(item: data)
                        .frame(height: 5)
                } else {
                    Graph(items: graphData.map({$0.graphItem}))
                        .frame(height: 5)
                }
                let stats = graphData.compactMap({$0.statItem})
                if stats.count > 0 {
                    LazyVGrid(columns: Array(repeating: GridItem(), count: 2), spacing: 5) {
                        ForEach(stats, id: \.id) { data in
                            StatItem(data: data)
                        }
                    }
                }
            }
        }
    }
}

extension BlockStatsStyle where Self == TwoColumnBlockStatsStyle {
    /// Convenience var to create a new `BlockStatsStyle` of type `TwoColumnBlockStatsStyle`
    public static var twoColumns: some BlockStatsStyle { return TwoColumnBlockStatsStyle() }
}
