// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

/// The stacked info style.
public struct StackedInfoStyle: InfoStyle {

    /// Creates a new `StackedInfoStyle`.
    public init() { }

    @ViewBuilder
    public func makeBody(configuration: Configuration) -> some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(
            for: configuration.stylistIdentifier,
            variant: configuration.variant)) {
                VStack(spacing: 0) {
                    configuration.value
                    switch configuration.mode {
                    case .icon:
                        configuration.icon
                    case .label, .none:
                        configuration.label
                    }
                }
                .padding(1)
                .style("background")
            }
    }
}

public extension InfoStyle where Self == StackedInfoStyle {

    /// Convenience var to create a new `InfoStyle` of type `StackedInfoStyle`
    static var stacked: some InfoStyle { return StackedInfoStyle() }
}
