// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

/// An implementation of `GraphShape` that displays the graph as a horizontal bar graph.
public struct BarGraphShape: GraphShape {

    /// Creates a new `BarGraphShape`.
    public init() { }

    @ViewBuilder
    public func makeBody(configuration: Configuration) -> some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(for: "graph", variant: "bar")) {
            GeometryReader { geometry in
                switch configuration.style {
                case .single(let item):
                    self.buildValueForGraph(lineStroke: configuration.lineStroke,
                                            valuePercent: item.value,
                                            variant: item.variant,
                                            color: item.color,
                                            proxy: geometry)
                case .multiValue(let items):
                    self.buildMultiValue(lineStroke: configuration.lineStroke,
                                         items: items,
                                         proxy: geometry)
                }
            }
        }
    }

    @ViewBuilder
    private func buildValueForGraph(lineStroke: CGFloat,
                                    valuePercent: CGFloat,
                                    variant: GraphItemVariant?,
                                    color: Color = .clear,
                                    proxy: GeometryProxy) -> some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(for: "graph-item", variant: variant)) {
            Rectangle()
                .stroke(lineWidth: 0)
                .frame(width: self.fillWidth(valuePercent: valuePercent, proxy: proxy), height: lineStroke)
                .overlay(color.style("background"))
        }
    }

    @ViewBuilder
    private func buildMultiValue(lineStroke: CGFloat, items: [Graph.Item], proxy: GeometryProxy) -> some View {
        ForEach(self.getMultiValueItems(values: items)) { item in
            self.buildValueForGraph(lineStroke: lineStroke,
                                    valuePercent: item.valuePercent,
                                    variant: item.variant,
                                    color: item.color,
                                    proxy: proxy)
        }
    }

    private func getMultiValueItems(values: [Graph.Item]) -> [MultiValueItem] {
        let total = values.map(\.value).reduce(0, +)
        var lastValue: Double = 0

        return values.reversed().map { value -> MultiValueItem in
            let valuePercent = CGFloat((total-lastValue) / total)
            lastValue += value.value
            return MultiValueItem(valuePercent: valuePercent, color: value.color, variant: value.variant)
        }
    }

    private func fillWidth(valuePercent: CGFloat, proxy: GeometryProxy) -> CGFloat {
        return min(valuePercent * proxy.size.width, proxy.size.width)
    }
}

public extension GraphShape where Self == BarGraphShape {

    /// Convenience var to create a new `GraphShape` of type `BarGraphShape`
    static var `bar`: some GraphShape { return BarGraphShape() }
}

#if DEBUG
struct BarGraphShape_Previews: PreviewProvider {
    static var previews: some View {
        ScrollView {
            VStack {
                Graph(item: 0.2, lineStroke: 5)
                Graph(item: 0.3).graphShape(.bar)
                Graph(item: 0.8)

                Graph(items: [
                    Graph.Item(value: 0.4, variant: .ten),
                    Graph.Item(value: 0.2, variant: .nine),
                    Graph.Item(value: 0.4, variant: .eight)
                ])
            }
        }
        .padding(8)
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
