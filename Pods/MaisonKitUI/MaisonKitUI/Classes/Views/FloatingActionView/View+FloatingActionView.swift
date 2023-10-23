// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI

private struct FloatingActionViewModifier<FABContent: View>: ViewModifier {

    /// The content that will be shown on the FAB
    private let fabContent: () -> FABContent
    /// Any stylist variant that should be applied to the FAB
    private let fabVariant: String?

    @State private var contentSize: CGSize = .zero

    init(fabVariant: String? = nil, content: @escaping () -> FABContent) {
        self.fabVariant = fabVariant
        self.fabContent = content
    }

    // Creates a ZStack with the FAB on top, and insets the content by the same height as the FAB has
    func body(content: Content) -> some View {
        ZStack {
            content
                .safeAreaInset(edge: .bottom) {
                    Color.clear.frame(maxHeight: self.contentSize.height)
                }
            FloatingActionView(contentSize: self.$contentSize,
                               variant: self.fabVariant,
                               content: self.fabContent)
        }
    }
}

public extension View {

    /// Embeds a FAB into the calling view. It does this by adding a safe area inset to the calling view the same size as
    /// the fab's content.
    /// - Parameters:
    ///   - fabVariant: Optional. The variant to assign to the FAB.
    ///   - fabContent: The content to display inside the FAB area.
    /// - Returns: A new view, modified to include the FAB over the current view, and this current view inset from the bottom by the amount of the height of the FAB's content.
    func withFloatingActionView<FABContent: View>(fabVariant: String? = nil,
                                                  @ViewBuilder fabContent: @escaping () -> FABContent) -> some View {
        self.modifier(FloatingActionViewModifier(fabVariant: fabVariant, content: fabContent))
    }
}

#if DEBUG
struct FloatingActionViewModifier_Previews: PreviewProvider {
    static var previews: some View {
        ScrollView {
            Color.red
                .frame(width: 300, height: 900)
        }.withFloatingActionView {
            VStack {
                Text.title("This is a FAB")
                Text.title("It has two lines")
            }.background(.clear)
        }
        .frame(width: 300, height: 600)
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
