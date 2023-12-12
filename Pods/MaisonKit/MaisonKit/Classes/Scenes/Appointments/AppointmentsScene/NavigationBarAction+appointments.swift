// Copyright © 2023 LVMH. All rights reserved.

import Foundation

public extension NavigationBarAction {

    /// The navigation bar button for navigating to appointments root controller
    static var appointments: NavigationBarAction? {
        Self.appointments()
    }

    /// Creates an instance of `NavigationBarAction` for appointments
    /// - Parameter badge: The notification amount to be presented in the button badge
    /// - Returns: The navigation bar button
    static func appointments(badge: Int = 0) -> NavigationBarAction? {
        guard Features.manager.isEnabled(.appointments, defaultValue: false) else {
            return nil
        }
        let descriptor: RouteDescriptor = {
            if (Features.manager.isEnabled(.showUnassignedAppointment, defaultValue: false) && Grants.manager.contains(.viewUnassignedAppointments))
                || Grants.manager.contains(.viewStoreAppointments) {
                return AppointmentsRouteDescriptor()
            } else {
                return AppointmentsCalendarRouteDescriptor()
            }
        }()
        return .single(title: .image(.styledImage(identifier: "icon-calendar")),
                       action: .routeDescriptorProvider(routeDescriptorFactory: { _ in
            return descriptor
        }, preferredPresentationStyle: .push),
                       badge: badge > 0 ? "\(badge)" : nil)
    }
}
