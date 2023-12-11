// Copyright © 2022 LVMH. All rights reserved.

import Foundation

struct EditAppointmentScene: Scene {

    private let appointmentID: String
    private let onDismiss: (UIViewController) -> Void
    private let onEditAppointment: (UIViewController, _ previousData: AppointmentDetailsDisplayable) -> Void
    private let onFinishCancelAppointment: (UIViewController) -> Void

    init(appointmentID: String,
         onDismiss: @escaping (UIViewController) -> Void,
         onEditAppointment: @escaping (UIViewController, _ previousData: AppointmentDetailsDisplayable) -> Void,
         onFinishCancelAppointment: @escaping (UIViewController) -> Void) {
        self.appointmentID = appointmentID
        self.onDismiss = onDismiss
        self.onEditAppointment = onEditAppointment
        self.onFinishCancelAppointment = onFinishCancelAppointment
    }

    func createViewController() -> EditAppointmentViewController {
        return EditAppointmentViewController()
    }

    func configure(controller: EditAppointmentViewController, using factory: SceneFactory) {
        let router = DefaultGenericFormRouter(controller: controller, factory: factory)
        let viewModel = EditAppointmentViewModel(
            appointmentID: self.appointmentID,
            onDismiss: { [weak controller] in
                guard let controller else { return }
                self.onDismiss(controller)
            },
            onEditAppointment: { [weak controller] previousData in
                guard let controller else { return }
                self.onEditAppointment(controller, previousData)
            },
            onFinishCancelAppointment: { [weak controller] in
                guard let controller else { return }
                self.onFinishCancelAppointment(controller)
            },
            router: router)
        controller.viewModel = viewModel
    }
}
