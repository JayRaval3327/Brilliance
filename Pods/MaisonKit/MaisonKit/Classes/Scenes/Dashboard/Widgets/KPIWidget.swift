// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI

/// A built-in widget that presents user's KPI information
public struct KPIWidget: WidgetDisplayable {

    private let title: String
    private let dataHandler: WidgetDataHandler<[KPIWidgetItem]>

    /// Creates a new `KPIWidget`
    /// - Parameters:
    ///   - title: The title of the widget. Usually you will use this to describe the contents of the KPIs.
    ///   - dataHandler: A handler for the KPI widget data.
    public init(title: String, dataHandler: WidgetDataHandler<[KPIWidgetItem]>) {
        self.title = title
        self.dataHandler = dataHandler
    }

    public func buildWidget() -> some View {
        return KPIWidgetView(title: self.title, dataHandler: self.dataHandler)
    }
}
