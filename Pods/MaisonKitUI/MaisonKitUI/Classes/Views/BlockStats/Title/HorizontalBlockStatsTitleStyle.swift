// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI
/// Displays a horizontal stack of title and subtitle.
public struct HorizontalBlockStatsTitleStyle: BlockStatsTitleStyle {
    /// Creates a new `HorizontalBlockStatsTitleStyle`.
    init() { }

    @ViewBuilder
    public func makeBody(configuration: Configuration) -> some View {
        HStack(alignment: .lastTextBaseline, spacing: 3) {
            configuration.body
                .style("body")
                .minimumScaleFactor(0.8)
                .layoutPriority(1)
            configuration.subtitle?
                .style("subtitle")
                .minimumScaleFactor(0.8)
                .fixedSize(horizontal: false, vertical: true)
        }
    }
}

extension BlockStatsTitleStyle where Self == HorizontalBlockStatsTitleStyle {
    /// Convenience var to create a new `BlockStatsTitleStyle` of type `HorizontalBlockStatsTitleStyle`
    public static var horizontal: some BlockStatsTitleStyle { return HorizontalBlockStatsTitleStyle() }
}
