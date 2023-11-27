// Copyright © 2021 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

extension View {
    func asImageBackground(variant: String? = nil) -> some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(for: "image", variant: variant)) {
            self.style("background")
                .unredacted()
        }
    }
}
