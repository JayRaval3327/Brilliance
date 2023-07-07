// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI

extension View {

    // A function that returns a view modified to override taps on `self` with
    // executing the action passed in.
    @ViewBuilder func overlayAction(_ action: (() -> Void)?) -> some View {
        self
            .allowsHitTesting(action == nil)
            .overlay {
                if let action {
                    Color.clear
                        .contentShape(Rectangle())
                        .highPriorityGesture(TapGesture().onEnded {
                            action()
                        })
                }
            }
    }
}
