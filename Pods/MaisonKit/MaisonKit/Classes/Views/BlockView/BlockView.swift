// Copyright © 2021 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// A view that displays a view over  text, with a small spacing between them.
struct BlockView<TitleView: View>: View {

    let titleView: TitleView
    let subtitle: String?
    let alignment: HorizontalAlignment

    init(titleView: () -> TitleView, subtitle: String?, alignment: HorizontalAlignment = .center) {
        self.titleView = titleView()
        self.subtitle = subtitle
        self.alignment = alignment
    }

    var body: some View {
        VStack(alignment: self.alignment, spacing: 5) {
            self.titleView
                .frame(maxHeight: .infinity)
            if let subtitle = subtitle {
                Text(verbatim: subtitle)
                    .frame(alignment: .bottom)
                    .style("subtitle")
            }
        }
    }
}
