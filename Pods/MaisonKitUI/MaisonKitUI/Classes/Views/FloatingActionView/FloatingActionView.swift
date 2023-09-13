// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// A FAB view that is usually put as an overlay on a different view.
/// This is usually a set of buttons that are displayed at the bottom of the screen.
public struct FloatingActionView<Content: View>: View {

    @Binding private var contentSize: CGSize
    private let content: () -> Content
    private let variant: String?

    /// Creates a new FloatingActionView
    /// - Parameters:
    ///   - contentSize: A binding that will report the size of the content of the FAB.
    ///   - variant: Optional. A variant to apply to the FAB. Defaults to `nil`.
    ///   - content: The view that will be placed as a FAB. Usuallt this is a button.
    public init(contentSize: Binding<CGSize>, variant: String? = nil, content: @escaping () -> Content) {
        self._contentSize = contentSize
        self.content = content
        self.variant = variant
    }

    public var body: some View {
        GeometryReader { proxy in
            StylableGroup(StylistIdentifier.buildFullIdentifier(for: "fab", variant: self.variant)) {
                VStack(spacing: 0) {
                    Spacer()
                    Divider(variant: "full")
                    self.content()
                        .readSize { newSize in
                            self.contentSize = newSize
                        }
                        .padding(.bottom, proxy.safeAreaInsets.bottom)
                        .style("background")
                }
            }.edgesIgnoringSafeArea( .bottom)
        }
    }
}
