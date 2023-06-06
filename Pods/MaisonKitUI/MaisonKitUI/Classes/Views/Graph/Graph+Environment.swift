// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI

extension EnvironmentValues {
    var graphShape: any GraphShape {
        get { self[GraphShapeKey.self] }
        set { self[GraphShapeKey.self] = newValue }
    }
}

struct GraphShapeKey: EnvironmentKey {
    static var defaultValue: any GraphShape = BarGraphShape()
}

public extension View {

    /// Sets the shape for `Graph`s within this view to a graph shape with a
    /// custom appearance and custom interaction behavior.
    /// - Parameter shape: the shape to apply to the graphs in this view
    /// - Returns: this view, with the environment modified to include the given shape
    func graphShape<S: GraphShape>(_ shape: S) -> some View {
        self.environment(\.graphShape, shape)
    }
}
