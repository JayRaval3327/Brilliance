//  Copyright © 2023 LVMH. All rights reserved.

/// A router for the appointment details scene
public protocol AppointmentDetailsRouter: GenericFormRouter {

    /// Presents the client awareness scene to inform client about cancellation
    /// - Parameters:
    ///   - context: The context for which appointment details presents client awareness
    ///   - appointmentID: The cancelled appointment ID.
    ///   - clientID: client ID used to outreach the client
    func presentClientAwareness(for context: AppointmentActionOutreachContext, appointmentID: String, clientID: String)

    /// Presents the edit appointment scene
    /// - Parameters:
    ///   - appointmentID: The appointment ID
    ///   - onEditAppointment: A closure to invoke when the appointment has been edited.
    ///   The parameter passed in to the closure is the original data shown before editing.
    ///   - onFinishCancelAppointment: A closure to invoke when the appointment has been cancelled
    func presentEditAppointment(appointmentID: String,
                                onEditAppointment: @escaping (_ previousData: AppointmentDetailsDisplayable) -> Void,
                                onFinishCancelAppointment: @escaping () -> Void)
}

final class DefaultAppointmentDetailsRouter: Router<AppointmentDetailsViewController>, AppointmentDetailsRouter, DefaultGenericFormPresenterRouter {

    func presentClientAwareness(for context: AppointmentActionOutreachContext, appointmentID: String, clientID: String) {
        let descriptor = ClientAwarenessRouteDescriptor(appointmentID: appointmentID,
                                                        clientID: clientID,
                                                        context: context) { controller in
            controller.dismiss(animated: true)
        }
        let scene = self.factory.retrieveScene(with: descriptor)
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }

    func presentEditAppointment(appointmentID: String,
                                onEditAppointment: @escaping (_ previousData: AppointmentDetailsDisplayable) -> Void,
                                onFinishCancelAppointment: @escaping () -> Void) {
        let descriptor = EditAppointmentRouteDescriptor(
            appointmentID: appointmentID,
            onDismiss: { controller in
                controller.dismiss(animated: true)
            },
            onEditAppointment: { controller, previousData in
                controller.dismiss(animated: true)
                onEditAppointment(previousData)
            },
            onFinishCancelAppointment: { controller in
                controller.dismiss(animated: true)
                onFinishCancelAppointment()
            })
        let scene = self.factory.retrieveScene(with: descriptor)
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller)
    }
}
