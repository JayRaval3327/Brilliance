// Copyright © 2022 LVMH. All rights reserved.

import SwiftUI
import StylableSwiftUI

/// A styled button with a title and optional icon and badge.
public struct ToolbarButton: View {

    private enum Constants {
        static let iconSize: CGFloat = 20
    }

    private let title: String
    private let icon: ImageSource?
    private let badge: String?
    private let onTap: () -> Void

    /// Creates a new `ToolbarButton`
    /// - Parameters:
    ///   - title: The title to show for the button. This is displayed between the icon and the badge.
    ///   - icon: An image to show in the leading edge of the button
    ///   - badge: A badge to show on the trailign edge of the button
    ///   - onTap: a closure to invoke when the button is tapped
    public init(title: String,
                icon: ImageSource? = nil,
                badge: String? = nil,
                onTap: @escaping () -> Void) {
        self.title = title
        self.icon = icon
        self.badge = badge
        self.onTap = onTap
    }

    private var buttonLabel: some View {
        HStack(spacing: 3) {
            icon.map { MaisonKitImage(source: $0).frame(width: Constants.iconSize, height: Constants.iconSize) }
            Text.title(self.title)
            badge.map { Badge(value: $0) }
        }
    }

    public var body: some View {
        StylableGroup("button-toolbar") {
            Button(action: self.onTap,
                   label: {
                self.buttonLabel
                    .padding(.vertical, 5)
                    .style("background")

            })
            .buttonStyle(.plain)
        }
    }
}

#if DEBUG
struct ToolbarButton_Previews: PreviewProvider {
    static var previews: some View {
        VStack {
            ToolbarButton(title: "Example", icon: nil, badge: nil, onTap: { })
            ToolbarButton(title: "Example", icon: .system(name: "star"), badge: nil, onTap: { })
            ToolbarButton(title: "Example", icon: .system(name: "star"), badge: "3", onTap: { })
        }
        .fixedSize()
        .inAllModes(stylist: .defaultStylist, darkModeStylist: .darkModeStylist)
    }
}
#endif
