// Copyright © 2023 LVMH. All rights reserved.

import Foundation

public extension NavigationBarAction {

    /// Creates an instance of `NavigationBarAction` for notification center
    /// - Parameter badge: The notification amount to be presented in the button badge
    /// - Returns: The navigation bar button
    static func notificationCenter(badge: Int = 0) -> NavigationBarAction? {
        guard Features.manager.isEnabled(.notificationCenter, defaultValue: false) else {
            return nil
        }
        return .single(title: .image(.styledImage(identifier: "icon-notifications")),
                       action: .routeDescriptorProvider(routeDescriptorFactory: { _ in
                           return NotificationCenterRouteDescriptor()
                       }, preferredPresentationStyle: .push),
                       badge: badge > 0 ? "\(badge)" : nil)
    }
}
