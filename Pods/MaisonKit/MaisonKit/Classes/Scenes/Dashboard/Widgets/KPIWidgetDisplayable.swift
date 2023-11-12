// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI

/// A built-in widget that presents user's KPI information
public struct KPIWidgetDisplayable: WidgetDisplayable {

    private let dataHandler: WidgetDataHandler<KPIWidget>

    /// Creates a new `KPIWidget`
    /// - Parameters:
    ///   - dataHandler: A handler for the KPI widget data.
    public init(dataHandler: WidgetDataHandler<KPIWidget>) {
        self.dataHandler = dataHandler
    }

    public func buildWidget() -> some View {
        return KPIWidgetView(dataHandler: self.dataHandler)
    }
}
