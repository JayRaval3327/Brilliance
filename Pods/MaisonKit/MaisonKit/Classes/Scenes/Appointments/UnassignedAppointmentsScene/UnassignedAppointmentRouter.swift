// Copyright © 2023 LVMH. All rights reserved.

import Foundation
public protocol UnassignedAppointmentsRouterProtocol: ActionScenePresenterRouter {

    /// Presents a set of filters for the unassigned appointments
    /// - Parameters:
    ///   - filters: The set of available filters.
    ///   - selectedFilters: A set of selected filters to initialise the scene with
    ///   - onDone: A closure to invoke when the user has finished filtering and wants to apply the newly selected filters
    func presentAppointmentsFilters(filters: [FilterData], selectedFilters: SelectedFilters, onDone: @escaping (SelectedFilters) -> Void)

}
final class UnassignedAppointmentsRouter: Router<UnassignedAppointmentsViewController>, UnassignedAppointmentsRouterProtocol, DefaultActionScenePresenterRouter {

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
