// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import MaisonKitUI

public extension ProductAttributeItem {
    /// Creates a new ProductAttributeItem to be used to in product details select attribute screen.
    /// - Parameters:
    ///   - id: the id for the product attribute item to identify the item selection.
    ///   - title: the title for the product attribute item.
    ///   - availability: the product availability in stock to show next to the item.
    init(id: String, title: String, availability: ProductAvailability) {
        let tag = Tag(title: availability.displayName,
                      variant: availability.stockLevelVariant.stylistVariant.map { .init(rawValue: $0) } ?? nil)
            .tagStyle(.status(indicatorColor: availability.stockLevelVariant.color))
        self.init(id: id, title: title, subtitle: nil, image: nil, tag: tag)
    }
}
