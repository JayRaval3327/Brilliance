// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI

/// A variant of `TabView` that sets an appropriate `height` on its frame.
struct HeightPreservingTabView<SelectionValue: Hashable, Content: View>: View {
    @Binding var selection: SelectionValue
    @Binding var height: CGFloat

    @ViewBuilder var content: () -> Content

    var body: some View {
        TabView(selection: self.$selection) {
            self.content()
                .background {
                    GeometryReader { geometry in
                        Color.clear.preference(
                            key: TabViewMinHeightPreference.self,
                            value: geometry.frame(in: .local).height
                        )
                    }
                }
        }
        .frame(maxHeight: self.height)
        .onPreferenceChange(TabViewMinHeightPreference.self) { newHeight in
            self.height = newHeight
        }
    }
}

private struct TabViewMinHeightPreference: PreferenceKey {
    static var defaultValue: CGFloat = 1

    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
        // It took me so long to debug this line
        value = max(value, nextValue())
    }
}
