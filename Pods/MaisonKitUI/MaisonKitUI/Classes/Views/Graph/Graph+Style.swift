// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI

public extension Graph {
    /// Determines the way in which the graph would show values
    enum Style {
        /// Drawing a single value on the graph
        /// - Parameter item: the item to show on the graph.
        case single(Item)
        /// Drawing several values to be shown on the same graph filled relatively to the total
        /// - Parameter values: the array of values to stack on the axis to display a stacked graph.
        case multiValue([Item])
    }
}
