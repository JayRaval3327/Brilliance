// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI

/// A built-in widget that presents user's KPI information
public struct KPIWidget {

    private enum Labels {
        static let kpiTitle = MKLocalizedString("dashboard.widget.title",
                                                comment: "The title to display above the KPIs widget")
    }

    /// The title of the widget. Usually you will use this to describe the contents of the KPIs.
    public let title: String
    /// The KPIs that will be shown in this widget
    public let items: [KPIWidgetItem]

    /// Creates a new `KPIWidget`
    /// - Parameters:
    ///   - title: The title of the widget. Usually you will use this to describe the contents of the KPIs.
    ///   - items: The KPIs that will be shown in this widget
    public init(title: String, items: [KPIWidgetItem]) {
        self.title = title
        self.items = items
    }

    /// Creates a new `KPIWidget` with a default title
    /// - Parameters:
    ///   - items: The KPIs that will be shown in this widget
    public init(items: [KPIWidgetItem]) {
        self.title = Labels.kpiTitle
        self.items = items
    }
}
