// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// The type of stock information to show.
public enum StockInformationType {
    /// No stock to show
    case none
    /// Show only summary view in product details screen
    case onlySummary
    /// Show only details in a seperated screen
    case onlyDetails
    /// Show summary view in product details screen and also details in a seperated screen
    case summaryAndDetails
}
