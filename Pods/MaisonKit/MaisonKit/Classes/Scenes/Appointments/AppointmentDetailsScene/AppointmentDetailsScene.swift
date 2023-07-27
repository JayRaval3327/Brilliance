// Copyright © 2022 LVMH. All rights reserved.

import Foundation

struct AppointmentDetailsScene: Scene {

    private let appointmentID: String
    private let shouldAllowClient360Navigation: Bool

    init(appointmentID: String, shouldAllowClient360Navigation: Bool) {
        self.appointmentID = appointmentID
        self.shouldAllowClient360Navigation = shouldAllowClient360Navigation
    }

    func createViewController() -> AppointmentDetailsFormViewController {
        return AppointmentDetailsFormViewController()
    }

    func configure(controller: AppointmentDetailsFormViewController, using factory: SceneFactory) {
        let router = DefaultAppointmentDetailsRouter(controller: controller, factory: factory)
        let viewModel = AppointmentDetailsFormViewModel(appointmentID: self.appointmentID,
                                                    mode: .read(shouldAllowClient360Navigation: self.shouldAllowClient360Navigation),
                                                    router: router)
        controller.viewModel = viewModel
    }
}
