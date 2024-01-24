// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

/// The default icon block style. Displays only an icon of 40x40 dimensions.
public struct IconBlockStyle: BlockStyle {

    private let edgeInsets: EdgeInsets
    private let variant: BlockVariant?

    /// Creates a new `IconBlockStyle`.
    /// - Parameters:
    ///   - edgeInsets: add padding conformably with defined insets, defaults to .zero.
    ///   - variant: A variant to use to customise the block.
    public init(edgeInsets: EdgeInsets = EdgeInsets(vertical: 10, horizontal: 14), variant: BlockVariant? = nil) {
        self.edgeInsets = edgeInsets
        self.variant = variant
    }

    @ViewBuilder
    public func makeBody(configuration: Configuration) -> some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(for: "icon", variant: self.variant)) {
            configuration.icon
                .frame(width: 40, height: 40)
                .padding(self.edgeInsets)
                .style("background")
        }
    }
}

public extension BlockStyle where Self == IconBlockStyle {

    /// Convenience var to create a new `BlockStyle` of type `IconBlockStyle`
    static var icon: some BlockStyle { return IconBlockStyle() }
}
