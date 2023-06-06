// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI

public extension Graph {
    /// An object that holds the value and the color to show in the graph.
    struct Item: Identifiable {
        public let id: String
        /// The amount of progress of the value. This is a value between 0 and 1.
        public let value: Double
        /// The color to use to draw the progress amount in.
        public let color: Color
        /// Optional, used to set color to the graph item
        public let variant: GraphItemVariant?

        /// Creates a graph component.
        /// - Parameters:
        ///   - id: The ID for this object. Defaults to `UUID().uuidString`.
        ///   - value: The amount of progress of the value. This is a value between 0 and 1.
        ///   - color: The color to use to draw the progress amount in.
        public init(id: String = UUID().uuidString,
                    value: Double,
                    color: Color) {
            self.id = id
            self.value = value
            self.color = color
            self.variant = nil
        }

        /// Creates a graph component.
        /// - Parameters:
        ///   - id: The ID for this object. Defaults to `UUID().uuidString`.
        ///   - value: The amount of progress of the value. This is a value between 0 and 1.
        ///   - variant: Used to set color to the graph item. Defaults to `.accent`.
        public init(id: String = UUID().uuidString,
                    value: Double,
                    variant: GraphItemVariant = .accent) {
            self.id = id
            self.value = value
            self.color = .clear
            self.variant = variant
        }
    }
}

extension Graph.Item: ExpressibleByFloatLiteral {
    public init(floatLiteral value: Double) {
        self.init(value: value)
    }
}
