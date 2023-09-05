// Copyright © 2021 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

struct FloatingActionView<Content: View>: View {

    @ViewBuilder var content: () -> Content
    var variant: String?
    @Binding var contentSize: CGSize

    var body: some View {
        GeometryReader { proxy in
            StylableGroup(StylistIdentifier.buildFullIdentifier(for: "fab", variant: self.variant)) {
                VStack(spacing: 0) {
                    Spacer()
                    self.content()
                        .readSize { newSize in
                            self.contentSize = newSize
                        }
                        .padding(.bottom, proxy.safeAreaInsets.bottom)
                        .style("background")
                        .addStyledRowDivider(position: .top, dividerVariant: "full")
                }
            }.edgesIgnoringSafeArea( .bottom)
        }
    }
}
