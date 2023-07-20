// Copyright © 2021 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

// swiftlint:disable line_length
/// A style or `BadgeView`s that only shows the icon.
@available(*, deprecated, message: "Deprecated on version 0.26.0. `IconBadgeViewStyle` has been deprecated in favor of `MaisonKitUI.PrimaryIconTagStyle` while using `MaisonKitUI.Tag`.")
// swiftlint:enable line_length
public struct IconBadgeViewStyle: BadgeViewStyle {

    @ViewBuilder
    public func makeBody(configuration: Configuration) -> some View {
        StylableGroup("tag-primary-icon") {
            configuration.icon
                .frame(width: 12, height: 12)
                .padding(.horizontal, 2)
                .style("background")
        }
    }
}
