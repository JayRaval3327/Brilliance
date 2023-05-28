// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

public struct BlockStats: View {

    /// The title shown on top of the frame
    private let title: String
    /// This represent the main focus of the data you wants to show
    private let bodyText: String
    /// `Optional`. Use subtitle to give more context about the data
    private let subtitle: String?
    /// `Optional`.This image give context to the user and attract attention.
    private let icon: ImageSource?

    /// Create a new `BlockStats` View with a title, body and optional subtitle
    /// - Parameters:
    ///   - title: The title shown on top of the frame
    ///   - bodyText: This represent the main focus of the data you wants to show
    ///   - subtitle: `Optional`. Use subtitle to give more context about the data
    ///   - icon: `Optional`.This image give context to the user and attract attention.
    public init(title: String,
                bodyText: String,
                subtitle: String?,
                icon: ImageSource?) {
        self.title = title
        self.bodyText = bodyText
        self.subtitle = subtitle
        self.icon = icon
    }

    public var body: some View {
        StylableGroup(StylistIdentifier.buildFullIdentifier(for: "block-stats",
                                                            variant: nil)) {
            VStack(alignment: .leading) {
                HStack {
                    Text(self.title)
                        .lineLimit(2)
                        .fixedSize(horizontal: false, vertical: true)
                        .style("title")
                    Spacer()
                    if let icon {
                        MaisonKitImage(source: icon)
                            .frame(width: 12, height: 12)
                    }
                }
                HStack(alignment: .lastTextBaseline, spacing: 3) {
                    Text(self.bodyText)
                        .style("body")
                        .minimumScaleFactor(0.8)
                        .layoutPriority(1)
                    if let subtitle {
                        Text(subtitle)
                            .style("subtitle")
                            .minimumScaleFactor(0.8)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
            }
            .padding(.top, 6)
            .padding([.leading, .trailing, .bottom], 10)
            .style("background")
        }
    }
}

#if DEBUG
struct BlockStats_Previews: PreviewProvider {
    static var previews: some View {
        BlockStats(title: "number of prospects this month",
                   bodyText: "43",
                   subtitle: "of 150 prospects",
                   icon: .styledImage(identifier: "icon-right"))
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
