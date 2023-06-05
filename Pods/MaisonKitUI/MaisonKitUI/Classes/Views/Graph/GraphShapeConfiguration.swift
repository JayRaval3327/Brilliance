// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// The configuration for a given `Graph` view's style.
/// This configuration object holds the views that are available for any given `GraphStyle` to work with.
public struct GraphShapeConfiguration {

    /// Used to show the progress value.
    public private(set) var style: Graph.Style
    /// The width to use to draw the progress. The default value for this is `5`
    public private(set) var lineStroke: CGFloat

    /// Creates a new `GraphShapeConfiguration`
    /// - Parameters:
    ///   - style: The style of the graph. This is whether the graph is a single or multi value.
    ///   - lineStroke: The thickness of the stroke for the graph.
    public init(style: Graph.Style, lineStroke: CGFloat = 5) {
        self.style = style
        self.lineStroke = lineStroke
    }
}
