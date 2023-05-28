// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

/// The quaternary tag style.
public struct QuaternaryTagStyle: TagStyle {

    /// Creates a new `QuaternaryTagStyle`.
    public init() { }

    @ViewBuilder
    public func makeBody(configuration: Configuration) -> some View {
        self.buildDefaultLayout(configuration: configuration,
                                tagPath: "tag-quaternary",
                                variant: configuration.variant,
                                padded: configuration.padded)
    }
}

public extension TagStyle where Self == QuaternaryTagStyle {

    /// Convenience var to create a new `TagStyle` of type `QuaternaryTagStyle`
    static var quaternary: some TagStyle { return QuaternaryTagStyle() }
}
