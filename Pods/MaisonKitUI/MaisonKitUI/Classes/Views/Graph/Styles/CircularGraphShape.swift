// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

/// An implementation of `GraphShape` that displays the graph as a circular graph.
public struct CircularGraphShape: GraphShape {

    /// Creates a new `CircularGraphShape`.
    public init() { }

    @ViewBuilder
    public func makeBody(configuration: Configuration) -> some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(for: "graph", variant: "circle")) {
            ZStack(alignment: .center) {
                self.buildValueForGraph(lineStroke: configuration.lineStroke, valuePercent: 1, variant: nil)
                switch configuration.style {
                case .single(let item):
                    self.buildValueForGraph(lineStroke: configuration.lineStroke,
                                            valuePercent: item.value,
                                            variant: item.variant,
                                            color: item.color)
                case .multiValue(let values):
                    self.buildMultiValue(lineStroke: configuration.lineStroke,
                                         items: values)
                }
            }
        }
    }

    @ViewBuilder
    private func buildValueForGraph(lineStroke: CGFloat,
                                    valuePercent: CGFloat,
                                    variant: GraphItemVariant?,
                                    color: Color = .clear) -> some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(for: "graph-item", variant: variant)) {
            color
                .style("background")
                .mask(Circle()
                    .trim(from: 0, to: valuePercent)
                    .stroke(style: StrokeStyle(lineWidth: lineStroke,
                                               lineCap: .round,
                                               lineJoin: .round))
                        .rotationEffect(Angle(degrees: 270.0))
                        .padding(ceil(lineStroke/2)))
                .scaledToFit()
        }
    }

    @ViewBuilder
    private func buildMultiValue(lineStroke: CGFloat, items: [Graph.Item]) -> some View {
        ForEach(self.getMultiValueItems(values: items)) { item in
            self.buildValueForGraph(lineStroke: lineStroke,
                                    valuePercent: item.valuePercent,
                                    variant: item.variant,
                                    color: item.color)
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
}

public extension GraphShape where Self == CircularGraphShape {

    /// Convenience var to create a new `GraphShape` of type `CircularGraphShape`
    static var `circular`: some GraphShape { return CircularGraphShape() }
}

#if DEBUG
struct CircularGraphShape_Previews: PreviewProvider {
    static var previews: some View {
        ScrollView {
            VStack {
                Graph(items: [
                    Graph.Item(value: 0.2, variant: .two),
                    Graph.Item(value: 0.3, variant: .three),
                    Graph.Item(value: 0.5, variant: .five)
                ])
                .frame(height: 100)
                HStack(alignment: .center) {
                    Graph(items: [
                        Graph.Item(value: 0.1, variant: .ten),
                        Graph.Item(value: 0.4, variant: .nine),
                        Graph.Item(value: 0.5, variant: .eight)
                    ], lineStroke: 5)
                    .frame(height: 100)
                    Graph(items: [
                        Graph.Item(value: 0.4, color: .red),
                        Graph.Item(value: 0.2, variant: .nine),
                        Graph.Item(value: 0.4, color: .blue)
                    ])
                    .frame(height: 100)
                    Graph(items: [
                        Graph.Item(value: 0.4, variant: .four),
                        Graph.Item(value: 0.2, variant: .six),
                        Graph.Item(value: 0.4, variant: .seven)
                    ])
                    .frame(height: 100)
                }
                Graph(item: 0.5, lineStroke: 10)
                    .frame(width: 120)
            }.graphShape(.circular)
        }
        .padding(8)
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
