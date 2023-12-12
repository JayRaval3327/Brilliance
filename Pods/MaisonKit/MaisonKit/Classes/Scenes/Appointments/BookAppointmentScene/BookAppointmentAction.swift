// Copyright © 2021 LVMH. All rights reserved.

import Combine

public extension MenuAction {
    /// Creates a new `MenuAction` that will be used to display the Client 360 book appointment scene
    /// - Parameters:
    ///   - clientID: The client ID the appointment should booked for
    /// - Returns: an instance of `MenuAction` that will return the book appointment scene.
    static func bookAppointmentAction(clientID: String) -> MenuAction {
        let title = MKLocalizedString("client360.actions.book-appointment.title",
                                      comment: "The title of the client 360 action for booking an appointment")
        let action = MenuAction( accessibilityIdentifier: "book_appointment",
                                 localizedTitle: title,
                                 imageIdentifier: Self.buildIdentifier(withToken: "icon-calendar"),
                                 preferredPresentationStyle: .modal,
                                 routeDescriptorFactory: { actionTypeHandler in
            return BookAppointmentRouteDescriptor(clientID: clientID, onDone: { doneData, viewController in
                actionTypeHandler.onDone?(viewController)
                guard let doneData else { return }
                if Features.manager.isEnabled(.showClientAwareness) {
                    actionTypeHandler.handleActionType?(self.getClientAwarenessAction(data: doneData))
                } else {
                    actionTypeHandler.handleActionType?(self.getAppointmentDetailsAction(appointmentID: doneData.appointmentID))
                }

            })
        })
        return action
    }

    private static func getClientAwarenessAction(data: BookAppointmentDoneData) -> ActionType {
        return ActionType.routeDescriptorProvider(routeDescriptorFactory: { actionTypeHandler in
            let descriptor = ClientAwarenessRouteDescriptor(appointmentID: data.appointmentID,
                                                            clientID: data.clientID,
                                                            context: .book) { controller in
                actionTypeHandler.onDone?(controller)
                actionTypeHandler.handleActionType?(self.getAppointmentDetailsAction(appointmentID: data.appointmentID))
            }
            return descriptor
        }, preferredPresentationStyle: .modal)
    }

    private static func getAppointmentDetailsAction(appointmentID: String) -> ActionType {
        return ActionType.routeDescriptorProvider(routeDescriptorFactory: { _ in
            return AppointmentDetailsRouteDescriptor(appointmentID: appointmentID, allowClient360Navigation: false)
        }, preferredPresentationStyle: .push)
    }
}
