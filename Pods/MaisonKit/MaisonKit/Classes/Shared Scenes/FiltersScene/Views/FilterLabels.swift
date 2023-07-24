// Copyright © 2022 LVMH. All rights reserved.

import Foundation

enum FilterLabels {
    private static let filterItemTotalItems = MKLocalizedString("filters.item.total-items.title",
                                                                comment: "The total matched items title in filter item. The placeholder is the total items intager.")

    static func filterItemTotalItemsBadge(value: Int) -> String {
        String(format: Self.filterItemTotalItems, value)
    }
}
