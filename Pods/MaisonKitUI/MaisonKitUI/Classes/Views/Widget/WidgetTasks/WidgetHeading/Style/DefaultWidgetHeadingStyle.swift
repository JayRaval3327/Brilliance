// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

/// The default form type Select style.
public struct DefaultWidgetHeadingStyle: WidgetHeadingStyle {

    public init() {}

    @ViewBuilder
    public func makeBody(configuration: Configuration) -> some View {
        StylableGroup("default") {
            HStack(alignment: .firstTextBaseline, spacing: 0) {
                configuration.title
                    .padding(.trailing, 6)
                configuration.subtitle
                Spacer()
                configuration.trailingView?
                    .eraseToAnyView()
            }
        }
    }
}

public extension WidgetHeadingStyle where Self == DefaultWidgetHeadingStyle {
    /// Convenience var to create a new `WidgetHeadingStyle` of type `DefaultWidgetHeadingStyle`
    static var `default`: some WidgetHeadingStyle { return DefaultWidgetHeadingStyle() }
}
