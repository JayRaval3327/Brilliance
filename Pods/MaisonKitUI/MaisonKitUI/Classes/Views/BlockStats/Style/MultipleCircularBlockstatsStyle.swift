// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
/// Displays an `Horizontal` blockStat  of  vertical view contains graphs with `.circular` graphShape, title and subtitle of each graph.
public struct MultipleCircularBlockstatsStyle: BlockStatsStyle {

    private enum Constants {
        static let graphSpacing: Double = 16
        static let titleSpacing: Double = 9
    }

    /// Create new `MultipleCircularBlockstatsStyle`
    public init() { }

    @ViewBuilder
    public func makeBody(configuration: Configuration) -> some View {
        if let graphsData = configuration.multipleBlockStatsItems {
            HStack(alignment: .top, spacing: Constants.graphSpacing) {
                ForEach(graphsData, id: \.id) { item in
                    VStack(spacing: Constants.titleSpacing) {
                        Graph(items: item.statItems.map({$0.graphItem}))
                            .graphShape(.circular)
                        if let statItem = item.statItems.first?.statItem {
                            self.buildTextSection(with: statItem)
                        }
                    }
                }
            }
        }
        if let graphs = configuration.blockStatsItems {
            HStack(alignment: .top, spacing: Constants.graphSpacing) {
                ForEach(graphs.prefix(4), id: \.id) { item in
                    VStack(spacing: Constants.titleSpacing) {
                        Graph(item: item.graphItem)
                            .graphShape(.circular)
                        if let statItem = item.statItem {
                            self.buildTextSection(with: statItem)
                        }
                    }
                }
            }
        }
    }

    @ViewBuilder
    private func buildTextSection(with data: StatItemData) -> some View {
        VStack(spacing: 4) {
            Text(data.title)
                .style("subtitle")
            Text(data.subtitle)
                .style("body")
        }
    }
}

extension BlockStatsStyle where Self == MultipleCircularBlockstatsStyle {
    /// Convenience var to create a new `BlockStatsStyle` of type `MultipleCircularBlockstatsStyle`
    public static var multiple: some BlockStatsStyle { return MultipleCircularBlockstatsStyle() }
}
