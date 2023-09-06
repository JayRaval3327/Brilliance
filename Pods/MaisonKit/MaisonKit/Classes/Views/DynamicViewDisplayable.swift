// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI

public struct DynamicViewDisplayable {
    /// A closure that generates and returns the dynamic view
    public let makeView: (@escaping (ActionType) -> Void) -> any View

    /// Creates a new DynamicViewDisplayable object
    /// - Parameter makeView: A closure that takes an actionHandler closure and returns the dynamic view to be displayed.
    public init(@ViewBuilder makeView: @escaping (@escaping (ActionType) -> Void) -> (any View)) {
        self.makeView = makeView
    }
}
