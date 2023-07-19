// Copyright © 2022 LVMH. All rights reserved.

import Foundation

struct EditAppointmentScene: Scene {

    private let appointmentID: String
    private let onDismiss: (UIViewController) -> Void
    private let didCancel: (UIViewController) -> Void

    init(appointmentID: String,
         onDismiss: @escaping (UIViewController) -> Void,
         didCancel: @escaping (UIViewController) -> Void) {
        self.appointmentID = appointmentID
        self.onDismiss = onDismiss
        self.didCancel = didCancel
    }

    func createViewController() -> AppointmentDetailsFormViewController {
        return AppointmentDetailsFormViewController()
    }

    func configure(controller: AppointmentDetailsFormViewController, using factory: SceneFactory) {
        let router = DefaultAppointmentDetailsRouter(controller: controller, factory: factory)
        let viewModel = AppointmentDetailsFormViewModel(
            appointmentID: self.appointmentID,
            mode: .edit(didCancel: { [weak controller] in
                guard let controller = controller else { return }
                self.didCancel(controller)
            }, onDismiss: { [weak controller] in
                guard let controller = controller else { return }
                self.onDismiss(controller)
            }),
            router: router)
        controller.viewModel = viewModel
    }
}
