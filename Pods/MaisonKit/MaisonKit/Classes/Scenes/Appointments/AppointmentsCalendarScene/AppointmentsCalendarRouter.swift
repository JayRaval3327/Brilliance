// Copyright © 2022 LVMH. All rights reserved.

import Foundation

public protocol AppointmentsCalendarRouter: ActionScenePresenterRouter {

    /// Presents the book an appointment scene
    func presentBookAppointment()

    /// Presents a set of filters for the available appointments
    /// - Parameters:
    ///   - filters: The set of available filters.
    ///   - selectedFilters: A set of selected filters to initialise the scene with
    ///   - onDone: A closure to invoke when the user has finished filtering and wants to apply the newly selected filters
    func presentAppointmentsFilters(filters: [FilterData], selectedFilters: SelectedFilters, onDone: @escaping (SelectedFilters) -> Void)

    /// Presents the notification permissions modal
    /// - Parameter onDone: a closure invoked when the modal has finished its work. Receives one parameter (a boolean) indicating whether the user canceled the flow.
    func presentNotificationPermissions(onDone: @escaping (_ cancelled: Bool) -> Void)
}

final class DefaultAppointmentsCalendarRouter: Router<AppointmentsCalendarViewController>, AppointmentsCalendarRouter, DefaultActionScenePresenterRouter {

    func presentBookAppointment() {
        let descriptor = BookAppointmentRouteDescriptor(onDone: {[weak self] doneData, controller in
            controller.dismiss(animated: true) {
                if let doneData {
                    if Features.manager.isEnabled(.showClientAwareness) {
                        self?.presentClientAwarenessScene(doneData: doneData)
                    } else {
                        self?.pushAppointmentDetails(appointmentID: doneData.appointmentID)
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
                self?.pushAppointmentDetails(appointmentID: doneData.appointmentID)
            })
        }
        let scene = self.factory.retrieveScene(with: descriptor)
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }

    private func pushAppointmentDetails(appointmentID: String) {
        let scene = self.factory.retrieveScene(with: AppointmentDetailsRouteDescriptor(appointmentID: appointmentID))
        let controller = self.factory.createViewController(scene)
        self.push(controller)
    }

    func presentAppointmentsFilters(filters: [FilterData], selectedFilters: SelectedFilters, onDone: @escaping (SelectedFilters) -> Void) {
        let scene = self.factory.retrieveScene(with: AppointmentsFiltersRouteDescriptor(filters: filters,
                                                                                        selectedFilters: selectedFilters,
                                                                                        onDone: { controller, newFilters in
            controller.dismiss(animated: true)
            onDone(newFilters)
        }))
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller)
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
}
