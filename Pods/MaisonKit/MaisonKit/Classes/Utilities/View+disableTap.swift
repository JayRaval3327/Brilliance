// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI

private struct DisableTapModifier: ViewModifier {

    @Binding var condition: Bool

    func body(content: Content) -> some View {
        content.overlay {
            if self.condition {
                Color.clear
                    .contentShape(Rectangle())
                    .ignoresSafeArea()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .onTapGesture {
                        self.condition = false
                    }
            }
        }
    }
}

extension View {
    func disableTap(if condition: Binding<Bool>) -> some View {
        self.modifier(DisableTapModifier(condition: condition))
    }
}
