// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI

/// MultiValueItem will hold the values to be passed to graph in case of multiple.
struct MultiValueItem: Identifiable {
    let id: UUID = UUID()
    let valuePercent: CGFloat
    let color: Color
    let variant: GraphItemVariant?

    init(valuePercent: CGFloat, color: Color, variant: GraphItemVariant? = nil) {
        self.valuePercent = valuePercent
        self.color = color
        self.variant = variant
    }
}
