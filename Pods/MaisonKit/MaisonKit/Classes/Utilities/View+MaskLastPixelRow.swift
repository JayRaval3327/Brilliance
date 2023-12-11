// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI

extension View {
    @ViewBuilder
    func maskLastRowOfPixels() -> some View {
        self.mask(alignment: .top, {
            Rectangle()
                .offset(y: -1)
        })
    }
}
