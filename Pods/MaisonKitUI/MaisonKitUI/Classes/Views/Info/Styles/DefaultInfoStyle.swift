// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

/// The default info style.
public struct DefaultInfoStyle: InfoStyle {

    /// Creates a new `DefaultInfoStyle`.
    public init() { }

    @ViewBuilder
    public func makeBody(configuration: Configuration) -> some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(
            for: configuration.stylistIdentifier,
            variant: configuration.variant)) {
                HStack(alignment: configuration.verticalAlignment, spacing: 3) {
                    self.createBody(configuration: configuration)
                }
                .padding(1)
                .style("background")
            }
    }
}

public extension InfoStyle where Self == DefaultInfoStyle {
    /// Convenience var to create a new `InfoStyle` of type `DefaultInfoStyle`
    static var `default`: some InfoStyle { return DefaultInfoStyle() }
}
