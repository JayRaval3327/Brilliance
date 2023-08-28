// Copyright © 2022 LVMH. All rights reserved.

import Foundation

struct AppointmentDetailsScene: Scene {

    private let appointmentID: String
    private let shouldAllowClient360Navigation: Bool
    private let onClose: ((UIViewController) -> Void)?

    init(appointmentID: String,
         shouldAllowClient360Navigation: Bool,
         onClose: ((UIViewController) -> Void)?) {
        self.appointmentID = appointmentID
        self.shouldAllowClient360Navigation = shouldAllowClient360Navigation
        self.onClose = onClose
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
        controller.onClose = onClose
    }
}
