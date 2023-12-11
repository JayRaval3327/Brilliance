// Copyright © 2022 LVMH. All rights reserved.

import Foundation

struct AppointmentDetailsScene: Scene {

    private let appointmentID: String
    private let allowClient360Navigation: Bool
    private let onClose: ((UIViewController) -> Void)?

    init(appointmentID: String,
         allowClient360Navigation: Bool,
         onClose: ((UIViewController) -> Void)?) {
        self.appointmentID = appointmentID
        self.allowClient360Navigation = allowClient360Navigation
        self.onClose = onClose
    }

    func createViewController() -> AppointmentDetailsViewController {
        return AppointmentDetailsViewController()
    }

    func configure(controller: AppointmentDetailsViewController, using factory: SceneFactory) {
        let router = DefaultAppointmentDetailsRouter(controller: controller, factory: factory)
        let viewModel = AppointmentDetailsViewModel(appointmentID: self.appointmentID,
                                                    allowClient360Navigation: self.allowClient360Navigation,
                                                    router: router)
        controller.viewModel = viewModel
        controller.onClose = onClose
    }
}
