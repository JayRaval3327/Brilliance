// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

struct HorizontalBlockStatsTitleStyle: BlockStatsTitleStyle {

    init() { }

    @ViewBuilder
    func makeBody(configuration: Configuration) -> some View {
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
    static var horizontal: some BlockStatsTitleStyle { return HorizontalBlockStatsTitleStyle() }
}
