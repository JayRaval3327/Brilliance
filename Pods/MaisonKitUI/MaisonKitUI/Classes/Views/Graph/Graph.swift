// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// A component to display a graph with a set of values. Usually these will be either in a horizontal bar, or a circular graph.
public struct Graph: View {
    /// Used to show the progress value.
    private let style: Graph.Style
    /// The width to use to draw the progress. The default value for this is `5`
    private let lineStroke: CGFloat

    @Environment(\.graphShape) private var graphShape

    /// Use this constructor to create a single item graph
    /// - Parameters:
    ///   - item: Used to show the progress value.
    ///   - lineStroke: The width/ height to use to draw the progress. The default value for this is `5`
    public init(item: Item, lineStroke: CGFloat = 5) {
        self.style = .single(item)
        self.lineStroke = lineStroke
    }

    /// Use this constructor to create a multi item graph
    /// - Parameters:
    ///   - items: Used to show the progress value.
    ///   - lineStroke: The width/ height to use to draw the progress. The default value for this is `5`
    public init(items: [Item], lineStroke: CGFloat = 5) {
        self.style = .multiValue(items)
        self.lineStroke = lineStroke
    }

    public var body: some View {
        self.graphShape.makeBody(configuration:
                                    GraphShapeConfiguration(style: self.style,
                                                            lineStroke: self.lineStroke))
        .eraseToAnyView()
    }
}
