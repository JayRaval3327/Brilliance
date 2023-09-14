// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import SwiftUI
import StylableSwiftUI

/// A structure that defines a displayable for a settings action that has a title, subtitle, and an icon.
public struct SettingsActionDisplayable {
    /// The title for this action. This will be shown prominently on the leading edge of the cell.
    public let title: String
    /// Optional. The subtitle for this action. This will be shown on the trailing edge of the cell, with a muted style.
    public let subtitle: String?
    /// Optional. An icon to show on the trailing edge of the cell.
    public let icon: StylistIdentifier?

    /// Creates a new `SettingsActionDisplayable`
    /// - Parameters:
    ///   - title: The title for this action. This will be shown prominently on the leading edge of the cell.
    ///   - subtitle: Optional. The subtitle for this action. This will be shown on the trailing edge of the cell, with a muted style. Defaults to `nil`.
    ///   - icon: Optional. An icon to show on the trailing edge of the cell. Defaults to `nil`.
    public init(title: String,
                subtitle: String? = nil,
                icon: StylistIdentifier? = nil) {
        self.title = title
        self.subtitle = subtitle
        self.icon = icon
    }
}
