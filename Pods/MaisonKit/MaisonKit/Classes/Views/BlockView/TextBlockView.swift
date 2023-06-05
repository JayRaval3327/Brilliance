// Copyright © 2021 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// A view that displays a centered piece of text over another text, with a small spacing between them.
struct TextBlockView: View {

    let title: String
    let subtitle: String?
    let alignment: HorizontalAlignment

    init(title: String, subtitle: String?, alignment: HorizontalAlignment? = nil) {
        self.title = title
        self.subtitle = subtitle
        self.alignment = alignment ?? .center
    }

    var body: some View {
        BlockView(titleView: {
            Text(verbatim: self.title)
                .style("title")
        }, subtitle: self.subtitle, alignment: self.alignment)
        .frame(maxWidth: .infinity, alignment: alignment.viewAlignment)
    }
}

struct TextBlockView_Previews: PreviewProvider {
    static var previews: some View {
        TextBlockView(title: "Test", subtitle: "This is a subtitle")
    }
}

private extension HorizontalAlignment {
    var viewAlignment: Alignment {
        switch self {
        case .leading:
            return .leading
        case .center:
            return .center
        case .trailing:
            return .trailing
        default:
            return .leading
        }
    }
}
