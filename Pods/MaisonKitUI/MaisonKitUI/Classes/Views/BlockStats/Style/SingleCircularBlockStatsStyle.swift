// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
/// Displays an `Horizontal` blockStat  that contains a vertical  subtitle and value then a
/// list of stats displayed vertically and a graph with `.circular` graphShape in the trailing of the view
public struct SingleCircularBlockStatsStyle: BlockStatsStyle {

    /// Create new `SingleCircularBlockStatsStyle `
    public init() { }

    @ViewBuilder
    public func makeBody(configuration: Configuration) -> some View {
        HStack(alignment: .top, spacing: 8) {
            BlockStats.Title(value: configuration.value ?? "",
                             subtitle: configuration.subtitle)
                .blockStatsTitleStyle(.vertical)

            if let graphData = configuration.blockStatsItems {
                let stats = graphData.compactMap({$0.statItem})
                if stats.count > 0 {
                    VStack(spacing: 0) {
                        ForEach(stats, id: \.id) { data in
                            StatItem(data: data)
                        }
                    }
                }
                if graphData.count == 1, let data = graphData.first?.graphItem {
                    Graph(item: data)
                        .graphShape(.circular)
                        .frame(height: 80)
                } else {
                    let data = graphData.map({$0.graphItem})
                    Graph(items: data)
                        .graphShape(.circular)
                        .frame(height: 80)
                }
            }
        }
    }
}

extension BlockStatsStyle where Self == SingleCircularBlockStatsStyle {
    /// Convenience var to create a new `BlockStatsStyle` of type `SingleCircularBlockStatsStyle`
    public static var single: some BlockStatsStyle { return SingleCircularBlockStatsStyle() }
}
