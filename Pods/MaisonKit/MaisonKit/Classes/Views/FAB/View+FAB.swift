// Copyright © 2021 LVMH. All rights reserved.

import SwiftUI

struct FloatingActionViewModifier<FABContent: View>: ViewModifier {

    /// The content that will be shown on the FAB
    var fabContent: () -> FABContent
    /// Any stylist variant that should be applied to the FAB
    var fabVariant: String?

    @State private var contentSize: CGSize = .zero

    // Creates a ZStack with the FAB on top, and insets the content by the same height as the FAB has
    func body(content: Content) -> some View {
        ZStack {
            content
                .safeAreaInset(edge: .bottom) {
                    Color.clear.frame(maxHeight: self.contentSize.height)
                }
            FloatingActionView(content: self.fabContent,
                               variant: self.fabVariant,
                               contentSize: self.$contentSize)
        }
    }
}

extension View {
    func withFloatingActionView<FABContent: View>(fabVariant: String? = nil,
                                                  @ViewBuilder fabContent: @escaping () -> FABContent) -> some View {
        self.modifier(FloatingActionViewModifier(fabContent: fabContent, fabVariant: fabVariant))
    }
}
