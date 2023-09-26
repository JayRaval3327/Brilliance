// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI

/// A presentation protocol for a widget
public protocol WidgetDisplayable {

    associatedtype Body: View

    /// A widget View Builder
    /// - Returns: The view of the widget
    @ViewBuilder func buildWidget() -> Body
}
