// Copyright © 2021 LVMH. All rights reserved.

import Foundation

/// The route descriptor used for the presentation of the Settings scene
public struct SettingsRouteDescriptor: RouteDescriptor {
    public static let identifier: Identifier = "SettingsRouteDescriptor"

    /// A closure to execute when the close button is tapped.
    /// Passing in this closure will make the settings scene have a close button on the leading navigation bar edge.
    public let onClose: ((UIViewController) -> Void)?

    /// Creates a new `SettingsRouteDescriptor`
    /// - Parameter onClose: A closure to execute when the close button is tapped.
    /// Passing in this closure will make the settings scene have a close button on the leading navigation bar edge.
    public init(onClose: ((UIViewController) -> Void)? = nil) {
        self.onClose = onClose
    }
}
