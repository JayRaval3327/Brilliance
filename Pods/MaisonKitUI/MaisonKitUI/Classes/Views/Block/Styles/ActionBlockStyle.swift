// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

/// The action block style. Displays a vertical stack of title, subtitle, body and an icon.
public struct ActionBlockStyle: BlockStyle {

    /// Creates a new `ActionBlockStyle`.
    public init() { }

    @ViewBuilder
    public func makeBody(configuration: Configuration) -> some View {
        StylableGroup("action") {
            VStack(alignment: .leading, spacing: 0) {
                configuration.title?
                    .padding(.bottom, 2)
                configuration.subtitle?
                    .lineLimit(2)
                HStack(spacing: 0) {
                    Spacer()
                    configuration.body
                    configuration.icon?
                        .frame(width: 12, height: 12)
                }
            }
            .padding(.horizontal, 8)
            .padding(.top, 8)
            .padding(.bottom, 11)
            .style("background")
        }
    }
}

public extension BlockStyle where Self == DefaultBlockStyle {

    /// Convenience var to create a new `BlockStyle` of type `ActionBlockStyle`
    static var action: some BlockStyle { return ActionBlockStyle() }
}

#if DEBUG
struct ActionBlockStyle_Previews: PreviewProvider {
    static var previews: some View {
        VStack {
            Block(title: "Title",
                  subtitle: "Subtitle",
                  iconIdentifier: "icon-right",
                  body: "Action")
            Block(title: "Title is long and should be over multiple lines maybe",
                  subtitle: "Subtitle",
                  iconIdentifier: "icon-right",
                  body: "Action")
            Block(title: "Title",
                  subtitle: "Subtitle is long and should be over multiple lines maybe",
                  iconIdentifier: "icon-right",
                  body: "Action")
            Block(title: "Title",
                  subtitle: "Subtitle",
                  iconIdentifier: "icon-right",
                  body: "Action is long and should be over multiple lines maybe")
            Block(title: "Title is long and should be over multiple lines maybe",
                  subtitle: "Subtitle is long and should be over multiple lines maybe",
                  iconIdentifier: "icon-right",
                  body: "Action is long and should be over multiple lines maybe")
        }
        .blockStyle(.action)
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
        .background(Color(.systemGroupedBackground))
    }
}
#endif
