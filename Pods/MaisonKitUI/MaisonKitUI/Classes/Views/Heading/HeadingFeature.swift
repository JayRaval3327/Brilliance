// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// A view that displays a header-like text with an optional icon and subtitle.
public struct HeadingFeature: View {

    private let icon: ImageSource?
    private let title: String
    private let subtitle: String?

    /// Creates a new `HeadingFeature` view
    /// - Parameters:
    ///   - icon: Optional. An icon to display above the
    ///   - title: A title for this heading. This is displayed prominently in the heading.
    ///   - subtitle: A subtitle for this heading. Displayed as a secondary text to add context.
    public init(icon: ImageSource? = nil, title: String, subtitle: String? = nil) {
        self.icon = icon
        self.title = title
        self.subtitle = subtitle
    }

    public var body: some View {
        StylableGroup("heading-feature") {
            VStack(spacing: 0) {
                if let icon {
                    MaisonKitImage(source: icon)
                        .frame(width: 60, height: 60)
                        .padding(.bottom, 5)
                }
                Text(self.title).style("title")
                    .padding(.bottom, self.subtitle == nil ? 19 : 5)
                if let subtitle {
                    Text(subtitle).style("subtitle")
                        .padding(.bottom, 19)
                }
                Divider()
            }
            .padding(.top, 16)
            .style("background")
        }
    }
}

#if DEBUG
struct HeadingFeature_Previews: PreviewProvider {
    static var previews: some View {
        VStack {
            HeadingFeature(icon: .system(name: "star"), title: "Title", subtitle: "Subtitle")
            HeadingFeature(icon: .system(name: "star"), title: "Title")
            HeadingFeature(title: "Title", subtitle: "Subtitle")
            HeadingFeature(title: "Title")
        }.padding(.horizontal)
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
