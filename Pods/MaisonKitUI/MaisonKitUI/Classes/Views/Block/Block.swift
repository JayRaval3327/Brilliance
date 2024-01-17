// Copyright © 2022 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// A small component that usually has a title and subtitle. Usually used to display individual key-value pairs where the
/// value requires a more prominent display than the key.
public struct Block: View {

    private let title: String?
    private let subtitle: String?
    private let iconIdentifier: StylistIdentifier?
    private let bodyText: String?

    @Environment(\.blockStyle) private var style

    /// Creates a new `Block`. The view is wrapped in a `block` identifier with the given variant.
    /// - Parameters:
    ///   - title: The more prominent of the text displays in the view. Usually displayed above the subtitle.
    ///   - subtitle: The less prominent of the text displays in the view. Usually dislplayed below the title.
    ///   - iconIdentifier: If the style of this block shows the icon, usually it will replace the title. This is an icon identifier.
    ///   - body: The least prominent of the text displays in the view. Only some styles will implement showing this.
    public init(title: String? = nil,
                subtitle: String? = nil,
                iconIdentifier: StylistIdentifier? = nil,
                body: String? = nil) {
        self.title = title
        self.subtitle = subtitle
        self.iconIdentifier = iconIdentifier
        self.bodyText = body
    }

    public var body: some View {
        StylableGroup("block") {
            self.style.makeBody(configuration: BlockStyleConfiguration(title: self.title.map {  BlockStyleConfiguration.Title(text: $0) },
                                                                       subtitle: self.subtitle.map { BlockStyleConfiguration.Subtitle(text: $0) },
                                                                       icon: self.iconIdentifier.map { BlockStyleConfiguration.Icon(identifier: $0) },
                                                                       body: self.bodyText.map { BlockStyleConfiguration.Body(text: $0) }))
            .eraseToAnyView()
        }
    }
}

#if DEBUG
struct Block_Previews: PreviewProvider {
    static var previews: some View {
        VStack {
            Group {
                MaisonKitUI.Divider(title: "Default")
                Block(title: "Value", subtitle: "Label")
                MaisonKitUI.Divider(title: "Availability")
                HStack(alignment: .bottom) {
                    Block(title: "Value", subtitle: "Label").blockStyle(.available)
                    Block(subtitle: "Label", iconIdentifier: "icon-success").blockStyle(.availableIcon)
                    Block(title: "Value", subtitle: "Label").blockStyle(.outOfStock)
                    Block(subtitle: "Label", iconIdentifier: "icon-fail").blockStyle(.outOfStockIcon)
                }
                MaisonKitUI.Divider(title: "Icon")
                Block(iconIdentifier: "icon-info").blockStyle(.icon)
                MaisonKitUI.Divider(title: "Icon + Label")
                HStack {
                    Block(subtitle: "Label", iconIdentifier: "icon-info")
                    Block(subtitle: "Label", iconIdentifier: "icon-add")
                }.blockStyle(.labeledIcon)
                MaisonKitUI.Divider(title: "Counter")
            }
            Group {
                HStack {
                    Block(title: "00", subtitle: "Label", body: "00").blockStyle(.counter(phase: 1))
                    Block(title: "00", subtitle: "Label", body: "00").blockStyle(.counter(phase: 2))
                    Block(title: "00", subtitle: "Label", body: "00").blockStyle(.counter(phase: 3))
                }
                HStack {
                    Block(title: "00", subtitle: "Label", body: "00").blockStyle(.counter(phase: 4))
                    Block(title: "00", subtitle: "Label", body: "00").blockStyle(.counter(phase: 5))
                    Block(title: "00", subtitle: "Label", body: "00").blockStyle(.counter(phase: 6))
                }
                HStack {
                    Block(title: "00", subtitle: "Label", body: "00").blockStyle(.counter(phase: 7))
                    Block(title: "00", subtitle: "Label", body: "00").blockStyle(.counter(phase: 8))
                    Block(title: "00", subtitle: "Label", body: "00").blockStyle(.counter(phase: 9))
                    Block(title: "00", subtitle: "Label", body: "00").blockStyle(.counter(phase: 10))
                }
                MaisonKitUI.Divider(title: "Action")
                Block(title: "Title", subtitle: "Subtitle", iconIdentifier: "icon-right", body: "Action").blockStyle(.action)
            }
        }
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
        .background(Color(.systemGroupedBackground))
    }
}
#endif
