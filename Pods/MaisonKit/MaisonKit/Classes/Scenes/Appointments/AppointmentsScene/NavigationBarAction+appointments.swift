// Copyright © 2023 LVMH. All rights reserved.

import Foundation

public extension NavigationBarAction {

    /// The navigation bar button for navigating to appointments root controller
    static var appointments: NavigationBarAction {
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
        }, preferredPresentationStyle: .push))
    }
}
