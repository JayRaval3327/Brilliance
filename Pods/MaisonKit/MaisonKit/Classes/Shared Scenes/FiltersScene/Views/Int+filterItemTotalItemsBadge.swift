// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI
import MaisonKitUI

enum FilterLabels {
    private static let filterItemTotalItems = MKLocalizedString("filters.item.total-items.title",
                                                                comment: "The total matched items title in filter item. The placeholder is the total items intager.")

    static func filterItemTotalItemsBadge(value: Int) -> String {
        String(format: Self.filterItemTotalItems, value)
    }
}

// TODO: To remove after removing from all the places that use it
struct FilterItemTotalItemsView: View {

    let totalItems: Int

    var body: some View {
        Badge(value: FilterLabels.filterItemTotalItemsBadge(value: self.totalItems))
    }
}
