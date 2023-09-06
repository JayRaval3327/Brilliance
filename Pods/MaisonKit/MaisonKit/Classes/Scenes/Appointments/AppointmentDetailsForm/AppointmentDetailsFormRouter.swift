// Copyright © 2022 LVMH. All rights reserved.

import Foundation

/// A router for the appointment details scene
public protocol AppointmentDetailsFormRouter: GenericFormRouter {

    /// Presents the client awareness scene to inform client about cancellation
    /// - Parameters:
    ///   - appointmentID: The cancelled appointment ID.
    ///   - clientID: client ID used to outreach the client
    func presentClientAwarenessForCancellation(appointmentID: String, clientID: String)

    /// Presents the edit appointment scene
    /// - Parameters:
    ///   - appointmentID: The appointment ID
    ///   - didCancel: A closure to invoke when the appointment has been cancelled
    func presentEditAppointment(appointmentID: String, didCancel: @escaping () -> Void)
}

final class DefaultAppointmentDetailsRouter: Router<AppointmentDetailsFormViewController>, AppointmentDetailsFormRouter, DefaultGenericFormPresenterRouter {

    func presentClientAwarenessForCancellation(appointmentID: String, clientID: String) {
        let descriptor = ClientAwarenessRouteDescriptor(appointmentID: appointmentID,
                                                        clientID: clientID,
                                                        context: .cancel) { controller in
            controller.dismiss(animated: true)
        }
        let scene = self.factory.retrieveScene(with: descriptor)
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }

    func presentEditAppointment(appointmentID: String, didCancel: @escaping () -> Void) {
        let descriptor = EditAppointmentRouteDescriptor(
            appointmentID: appointmentID,
            onDismiss: { controller in
                controller.dismiss(animated: true)
            },
            didCancel: { controller in
                controller.dismiss(animated: true)
                didCancel()
            })
        let scene = self.factory.retrieveScene(with: descriptor)
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller)
    }
}
