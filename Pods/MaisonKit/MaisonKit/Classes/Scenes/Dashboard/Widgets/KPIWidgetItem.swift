// Copyright © 2023 LVMH. All rights reserved.

import Foundation

public struct KPIWidgetItem {

    /// The name/title of the KPI
    public let title: String
    /// The lower text under the KPI
    public let subtitle: String

    /// Creates a new `KPIWidgetItem`
    /// - Parameters:
    ///   - title: The name/title of the KPI
    ///   - subtitle: The value that appears as text under the KPI
    public init(title: String, subtitle: String) {
        self.title = title
        self.subtitle = subtitle
    }
}
