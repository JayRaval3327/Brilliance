// Copyright © 2022 LVMH. All rights reserved.

import Foundation

struct AppointmentsCalendarScene: Scene {

    init() { }

    func createViewController() -> AppointmentsCalendarViewController {
        return AppointmentsCalendarViewController()
    }

    func configure(controller: AppointmentsCalendarViewController, using factory: SceneFactory) {
        let router = DefaultAppointmentsCalendarRouter(controller: controller, factory: factory)
        let viewModel = AppointmentsCalendarViewModel(router: router)
        controller.viewModel = viewModel
    }
}
