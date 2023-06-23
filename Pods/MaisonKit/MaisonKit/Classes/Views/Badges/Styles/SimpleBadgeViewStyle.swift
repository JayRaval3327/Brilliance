// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

// swiftlint:disable line_length
/// A style for `BadgeView` that only shows the title with a `badge` stylable group
@available(*, deprecated, message: "Deprecated on version 0.26.0. `SimpleBadgeViewStyle` has been deprecated in favor of `MaisonKitUI.Badge` view, without using the style modifier.")
// swiftlint:enable line_length
struct SimpleBadgeViewStyle: BadgeViewStyle {

    @ViewBuilder
    func makeBody(configuration: Configuration) -> some View {
        StylableGroup("badge") {
            configuration.title?
                .style("title")
                .padding(.horizontal, 4.5)
                .style("background")
        }
    }
}
