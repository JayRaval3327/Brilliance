// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

/// The tertiary tag style.
public struct TertiaryTagStyle: TagStyle {

    /// Creates a new `TertiaryTagStyle`.
    public init() { }

    @ViewBuilder
    public func makeBody(configuration: Configuration) -> some View {
        self.buildDefaultLayout(configuration: configuration,
                                tagPath: "tag-tertiary",
                                variant: configuration.variant,
                                padded: configuration.padded)
    }
}

public extension TagStyle where Self == TertiaryTagStyle {

    /// Convenience var to create a new `TagStyle` of type `TertiaryTagStyle`
    static var tertiary: some TagStyle { return TertiaryTagStyle() }
}
