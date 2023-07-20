// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

/// The default icon block style. Displays only an icon of 40x40 dimensions.
public struct IconBlockStyle: BlockStyle {

    private let edgeInsets: EdgeInsets

    /// Creates a new `IconBlockStyle`.
    /// - Parameters:
    ///   - edgeInsets: add padding conformably with defined insets, defaults to .zero.
    public init(edgeInsets: EdgeInsets = EdgeInsets(vertical: 5, horizontal: 5)) {
        self.edgeInsets = edgeInsets
    }

    @ViewBuilder
    public func makeBody(configuration: Configuration) -> some View {
        configuration.icon
            .frame(width: 40, height: 40)
            .padding(self.edgeInsets)
    }
}

public extension BlockStyle where Self == IconBlockStyle {

    /// Convenience var to create a new `BlockStyle` of type `IconBlockStyle`
    static var icon: some BlockStyle { return IconBlockStyle() }
}
