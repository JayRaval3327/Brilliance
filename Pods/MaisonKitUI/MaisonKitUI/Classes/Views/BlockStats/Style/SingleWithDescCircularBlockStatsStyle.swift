// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI

/// Displays an `Horizontal` blockStat  that contains a vertical  subtitle and description then  a graph with `.circular` graphShape in the trailing of the view.
public struct SingleWithDescCircularBlockStatsStyle: BlockStatsStyle {

    /// Create new `SingleWithDescCircularBlockStatsStyle`
    public init() { }

    @ViewBuilder
    public func makeBody(configuration: Configuration) -> some View {
        HStack(alignment: .top, spacing: 16) {
            if let subtitle = configuration.subtitle {
                Text(subtitle)
                    .style("subtitle")
            }
            Spacer()
            ZStack(alignment: .center) {
                if let graphData = configuration.blockStatsItems {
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
                if let value = configuration.value {
                    Text(value)
                        .style("body")
                }
            }
        }
    }
}

extension BlockStatsStyle where Self == SingleWithDescCircularBlockStatsStyle {
    /// Convenience var to create a new `BlockStatsStyle` of type `SingleWithDescCircularBlockStatsStyle`
    public static var singleWithDesc: some BlockStatsStyle { return SingleWithDescCircularBlockStatsStyle() }
}
