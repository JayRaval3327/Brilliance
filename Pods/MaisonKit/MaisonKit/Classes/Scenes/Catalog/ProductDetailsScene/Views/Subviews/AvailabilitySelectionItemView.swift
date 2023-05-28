// Copyright © 2021 LVMH. All rights reserved.

import SwiftUI
import MaisonKitUI

struct AvailabilitySelectionItemView: SelectionItemContentView {
    let availability: ProductAvailability

    func makeBody() -> AnyView {
        Tag(title: self.availability.displayName,
            variant: self.availability.stockLevelVariant.stylistVariant.map { .init(rawValue: $0) } ?? nil)
                .tagStyle(.status(indicatorColor: self.availability.stockLevelVariant.color))
            .eraseToAnyView()
    }
}
