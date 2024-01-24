// Copyright © 2021 LVMH. All rights reserved.

import Foundation

public extension Localization {
    /// Common localized strings to use
    struct Strings {
        /// A convenience to show a placeholder for a price that isn't set.
        public static let priceOnDemand = MKLocalizedString("product.price.on-demand",
                                                            comment: "The price is not available it is 'Price On Demand'")
        /// A convenience to show a "Not available" text. Usually a short string like "N/A".
        public static let notAvailable = MKLocalizedString("general.not-available",
                                                           comment: "Generic text to show when information is not available")
        /// A convenience to show a "Several filters selected" text.
        public static let severalFiltersSelected = MKLocalizedString("filters.many-selected.title",
                                                                     comment: "Generic text show as a fallback when many filters are selected")

        static let labelFormat = MKLocalizedString("labeled-value.label.format",
                                                   comment: "The format of a labeled value. In English, this will simply be the value passed in with a colon at the end.")
    }
}
