// Copyright © 2021 LVMH. All rights reserved.

import SwiftUI
import MaisonKitUI

public struct ProductImageViewAvailabilityModifier: ViewModifier {

    var availability: ProductAvailability?

    public func body(content: Content) -> some View {
        ZStack(alignment: .topLeading) {
            content
            if let availability = availability {
                Tag(title: availability.displayName,
                    variant: availability.stockLevelVariant.stylistVariant.map { .init(rawValue: $0) } ?? nil)
                        .tagStyle(.status(indicatorColor: availability.stockLevelVariant.color))
                    .padding(.leading, 10)
                    .padding(.top, 10)
            }
        }
    }
}

extension View {
    func setProductAvailability(_ availability: ProductAvailability?) -> some View {
        self.modifier(ProductImageViewAvailabilityModifier(availability: availability))
    }
}
