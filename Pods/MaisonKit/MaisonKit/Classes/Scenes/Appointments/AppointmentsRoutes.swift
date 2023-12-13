// Copyright © 2022 LVMH. All rights reserved.

import Foundation

/// This class is automatically invoked when a user calls `MaisonKit.initialize()`
@objc private final class AppointmentsRoutes: NSObject, RouteRegistering {
    /// Registers all appointments routes.
    /// - Parameter registry: a `SceneRegistry` to register the routes onto.
    static func registerRoutes(onto registry: SceneRegistry) {
        registry.registerScene { (descriptor: BookAppointmentRouteDescriptor) in
            return BookAppointmentScene(clientID: descriptor.clientID, onDone: descriptor.onDone)
        }
        registry.registerScene { (descriptor: ClientAwarenessRouteDescriptor) in
            return ClientAwarenessScene(appointmentID: descriptor.appointmentID, clientID: descriptor.clientID,
                                        context: descriptor.context, onDone: descriptor.onDone)
        }
        registry.registerScene { (descriptor: AppointmentDetailsRouteDescriptor) in
            return AppointmentDetailsScene(appointmentID: descriptor.appointmentID,
                                           allowClient360Navigation: descriptor.allowClient360Navigation,
                                           onClose: descriptor.onClose)
        }
        registry.registerScene { (_: AppointmentsCalendarRouteDescriptor) in
            return AppointmentsCalendarScene()
        }
        registry.registerScene { (_: AppointmentsRouteDescriptor) in
            return AppointmentsScene()
        }
        registry.registerScene { (descriptor: EditAppointmentRouteDescriptor) in
            return EditAppointmentScene(appointmentID: descriptor.appointmentID,
                                        onDismiss: descriptor.onDismiss,
                                        onEditAppointment: descriptor.onEditAppointment,
                                        onFinishCancelAppointment: descriptor.onFinishCancelAppointment)
        }
        registry.registerScene { (descriptor: AppointmentsFiltersRouteDescriptor) in
            return FiltersScene(selectedFilters: descriptor.selectedFilters,
                                filters: descriptor.filters,
                                title: MKLocalizedString("appointments.filters.navigation-bar.title",
                                                         comment: "The title for the navigation bar in the filters screen for appointments"),
                                doneButtonTitle: MKLocalizedString("appointments.filters.navigation-bar.done.title",
                                                                   comment: "The title for the done button in the navigation bar"),
                                stylistHostingPath: "appointments",
                                onDone: descriptor.onDone)
        }

        registry.registerScene { (descriptor: NotificationsPermissionsRouteDescriptor) in
            return NotificationsPermissionsScene(onDone: descriptor.onDone)
        }
        registry.registerScene { (descriptor: AvatarPickerRouteDescriptor) in
            return AvatarPickerScene(title: descriptor.title,
                                     noteTitle: descriptor.noteTitle,
                                     noteSubtitle: descriptor.noteSubtitle,
                                     stylistSection: descriptor.stylistSection,
                                     data: descriptor.data,
                                     selectedAvatar: descriptor.selectedAvatar,
                                     onDismiss: descriptor.onDismiss,
                                     onApply: descriptor.onApply)
        }
        registry.registerScene { (_: UnassignedAppointmentsRouteDescriptor) in
            return UnassignedAppointmentsScene()
        }
    }
}
