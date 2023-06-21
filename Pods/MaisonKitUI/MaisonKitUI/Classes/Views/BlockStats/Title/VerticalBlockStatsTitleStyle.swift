// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI
/// Displays a vertical stack of title and subtitle.
public struct VerticalBlockStatsTitleStyle: BlockStatsTitleStyle {
    /// Creates a new `VerticalBlockStatsTitleStyle`.
    init() { }

    @ViewBuilder
    public func makeBody(configuration: Configuration) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            configuration.body.style("body")
            configuration.subtitle?.style("subtitle")
        }
    }
}

extension BlockStatsTitleStyle where Self == VerticalBlockStatsTitleStyle {
    /// Convenience var to create a new `BlockStatsTitleStyle` of type `VerticalBlockStatsTitleStyle`
    public static var vertical: some BlockStatsTitleStyle { return VerticalBlockStatsTitleStyle() }
}
