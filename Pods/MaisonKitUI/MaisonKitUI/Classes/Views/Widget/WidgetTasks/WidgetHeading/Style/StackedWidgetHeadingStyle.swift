// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

/// The default form type Select style.
public struct StackedWidgetHeadingStyle: WidgetHeadingStyle {

    public init() {}

    @ViewBuilder
    public func makeBody(configuration: Configuration) -> some View {
        StylableGroup("stacked") {
            HStack(spacing: 0) {
                VStack(alignment: .leading, spacing: 0) {
                    configuration.title
                        .padding(.bottom, 4)
                    configuration.subtitle
                }
                Spacer()
                configuration.trailingView?
                    .eraseToAnyView()
            }
        }
    }
}

public extension WidgetHeadingStyle where Self == StackedWidgetHeadingStyle {
    /// Convenience var to create a new `WidgetHeadingStyle` of type `StackedWidgetHeadingStyle`
    static var stacked: some WidgetHeadingStyle { return StackedWidgetHeadingStyle() }
}
