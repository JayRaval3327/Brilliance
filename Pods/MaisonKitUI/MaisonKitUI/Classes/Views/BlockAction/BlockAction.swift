// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// A BlockAction component conatians title and subtitle with action name
public struct BlockAction: View {

    private let title: String
    private let subtitle: String?
    private let actionTitle: String
    private let iconIdentifier: StylistIdentifier?
    private let onTap: () -> Void

    /// Creates a new `BlockAction`. The view is wrapped in a `block/action` identifier.
    /// - Parameters:
    ///   - title: The more prominent of the text displays in the view. Usually displayed above the subtitle.
    ///   - subtitle: The less prominent of the text displays in the view. Usually dislplayed below the title.
    ///   - actionTitle: Display the action name.
    ///   - iconIdentifier: If the style of this block shows the icon, usually it will replace the title. This is an icon identifier.
    ///   - onTap: a closure to invoke when the button is tapped
    public init(title: String,
                subtitle: String?,
                actionTitle: String,
                iconIdentifier: StylistIdentifier? = nil,
                onTap: @escaping () -> Void) {
        self.title = title
        self.subtitle = subtitle
        self.actionTitle = actionTitle
        self.iconIdentifier = iconIdentifier
        self.onTap = onTap
    }

    public var body: some View {
        StylableGroup("block/action") {
            Button(action: self.onTap) {
                VStack(alignment: .leading, spacing: 0) {
                    VStack(alignment: .leading) {
                        Text.title(title)
                        if let subtitle {
                            Text.subtitle(subtitle)
                                .fixedSize(horizontal: false, vertical: true)
                                .lineLimit(2)
                        }
                    }
                    Spacer()
                    HStack(spacing: 0) {
                        Spacer()
                        Text.body(actionTitle)
                        if let iconIdentifier {
                            MaisonKitImage(source: .styledImage(identifier: iconIdentifier))
                                .frame(width: 12, height: 12)
                        }
                    }
                }
            }
            .buttonStyle(.plain)
            .padding(.horizontal, 8)
            .padding(.top, 8)
            .padding(.bottom, 11)
            .style("background")
        }
        .eraseToAnyView()

    }
}

#if DEBUG
struct BlockAction_Previews: PreviewProvider {
    static var previews: some View {
        Group {
            VStack {
                BlockAction(title: "Unassigned",
                            subtitle: "Appointment",
                            actionTitle: "verify",
                            iconIdentifier: "icon-right",
                            onTap: {})
                .frame(height: 80)
                BlockAction(title: "27/10/2023",
                            subtitle: "Ivan raki longer name",
                            actionTitle: "12:00-13:00",
                            iconIdentifier: "icon-right",
                            onTap: {})
                    .frame(width: 95, height: 80)
            }.frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
