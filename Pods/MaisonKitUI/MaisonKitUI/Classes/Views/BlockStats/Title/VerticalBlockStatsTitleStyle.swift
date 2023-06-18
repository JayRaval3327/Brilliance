// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

struct VerticalBlockStatsTitleStyle: BlockStatsTitleStyle {

    init() { }

    @ViewBuilder
    func makeBody(configuration: Configuration) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            configuration.body.style("body")
            configuration.subtitle?.style("subtitle")
        }
    }
}

extension BlockStatsTitleStyle where Self == VerticalBlockStatsTitleStyle {
    static var vertical: some BlockStatsTitleStyle { return VerticalBlockStatsTitleStyle() }
}
