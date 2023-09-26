//  Copyright © 2023 LVMH. All rights reserved.

public protocol AppointmentsContainerRouter: ActionScenePresenterRouter {

    /// Presents the book an appointment scene
    func presentBookAppointment()

    /// Presents the notification permissions modal
    /// - Parameter onDone: a closure invoked when the modal has finished its work. Receives one parameter (a boolean) indicating whether the user canceled the flow.
    func presentNotificationPermissions(onDone: @escaping (_ cancelled: Bool) -> Void)

    /// Presents the appointment details scene
    /// - Parameter appointmentID: The ID of the appointment to present
    func presentAppointmentDetails(appointmentID: String)

    /// Presents the unassigned appointments scene
    func presentUnassignedAppointments()

    /// Presents the assigned appointments scene
    func presentAssignedAppointments()
}

final class DefaultAppointmentsContainerRouter: Router<AppointmentsContainerViewController>, AppointmentsContainerRouter, DefaultActionScenePresenterRouter {
    func presentBookAppointment() {
        let descriptor = BookAppointmentRouteDescriptor(onDone: { [weak self] doneData, controller in
            controller.dismiss(animated: true) {
                if let doneData {
                    if Features.manager.isEnabled(.showClientAwarness) {
                        self?.presentClientAwarenessScene(doneData: doneData)
                    } else {
                        self?.presentAppointmentDetails(appointmentID: doneData.appointmentID)
                    }
                }
            }
        })
        let scene = self.factory.retrieveScene(with: descriptor)
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller)
    }

    private func presentClientAwarenessScene(doneData: BookAppointmentDoneData) {
        let descriptor = ClientAwarenessRouteDescriptor(appointmentID: doneData.appointmentID,
                                                        clientID: doneData.clientID,
                                                        context: .book) { [weak self] controller in
            controller.dismiss(animated: true, completion: {
                self?.presentAppointmentDetails(appointmentID: doneData.appointmentID)
            })
        }
        let scene = self.factory.retrieveScene(with: descriptor)
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }

    func presentAppointmentDetails(appointmentID: String) {
        let scene = self.factory.retrieveScene(with: AppointmentDetailsRouteDescriptor(appointmentID: appointmentID))
        let controller = self.factory.createViewController(scene)
        self.push(controller)
    }

    func presentNotificationPermissions(onDone: @escaping (_ canceled: Bool) -> Void) {
        let descriptor = NotificationsPermissionsRouteDescriptor(onDone: { controller, didCancel in
            controller.dismiss(animated: true) {
                onDone(didCancel)
            }
        })
        let scene = self.factory.retrieveScene(with: descriptor)
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller)
    }

    func presentUnassignedAppointments() {
        let scene = self.factory.retrieveScene(with: UnassignedAppointmentsRouteDescriptor())
        let controller = self.factory.createViewController(scene)
        self.push(controller)
    }

    func presentAssignedAppointments() {
        let scene = self.factory.retrieveScene(with: AppointmentsRouteDescriptor())
        let controller = self.factory.createViewController(scene)
        self.push(controller)
    }
}
