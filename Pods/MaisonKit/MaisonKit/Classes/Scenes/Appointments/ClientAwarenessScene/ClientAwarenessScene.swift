// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct ClientAwarenessScene: Scene {

    private let appointmentID: String
    private let clientID: String
    private let context: AppointmentActionOutreachContext
    private let onDone: (UIViewController) -> Void

    init(appointmentID: String,
         clientID: String,
         context: AppointmentActionOutreachContext,
         onDone: @escaping (UIViewController) -> Void) {
        self.appointmentID = appointmentID
        self.clientID = clientID
        self.context = context
        self.onDone = onDone
    }

    func createViewController() -> ClientAwarenessViewController {
        return ClientAwarenessViewController()
    }

    func configure(controller: ClientAwarenessViewController, using factory: SceneFactory) {
        let router = ClientAwarenessRouter(controller: controller, factory: factory)
        let viewModel = ClientAwarenessViewModel(
            appointmentID: self.appointmentID,
            clientID: self.clientID,
            context: self.context,
            onDone: { [weak controller] in
                guard let controller = controller else { return }
                self.onDone(controller)
            },
            router: router)
        controller.viewModel = viewModel
    }
}
