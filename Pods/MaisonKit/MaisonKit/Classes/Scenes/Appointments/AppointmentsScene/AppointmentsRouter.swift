// Copyright © 2022 LVMH. All rights reserved.

import Foundation

public protocol AppointmentsRouter: ActionScenePresenterRouter {

    /// Presents the book an appointment scene
    func presentBookAppointment()

    /// Presents a set of filters for the available appointments
    /// - Parameters:
    ///   - filters: The set of available filters.
    ///   - selectedFilters: A set of selected filters to initialise the scene with
    ///   - onDone: A closure to invoke when the user has finished filtering and wants to apply the newly selected filters
    func presentAppointmentsFilters(filters: [FilterData], selectedFilters: SelectedFilters, onDone: @escaping (SelectedFilters) -> Void)
}

final class DefaultAppointmentsRouter: Router<AppointmentsViewController>, AppointmentsRouter, DefaultActionScenePresenterRouter {

    func presentBookAppointment() {
        let descriptor = BookAppointmentRouteDescriptor(onDone: { doneData, controller in
            controller.dismiss(animated: true) {
                if let doneData, Features.manager.isEnabled(.clientAwareness, defaultValue: true) {
                    self.presentClientAwarenessScene(doneData: doneData)
                }
            }
        })
        let scene = self.factory.retrieveScene(with: descriptor)
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller)
    }

    private func presentClientAwarenessScene(doneData: BookAppointmentDoneData) {
        let descriptor = ClientAwarenessRouteDescriptor(clientID: doneData.clientID) { [weak self] controller in
            controller.dismiss(animated: true, completion: {
                self?.pushAppointmentDetails(appointmentID: doneData.appointmentID)
            })
        }
        let scene = self.factory.retrieveScene(with: descriptor)
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }

    private func pushAppointmentDetails(appointmentID: String) {
        let scene = self.factory.retrieveScene(with: AppointmentDetailsRouteDescriptor(appointmentId: appointmentID))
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
}
