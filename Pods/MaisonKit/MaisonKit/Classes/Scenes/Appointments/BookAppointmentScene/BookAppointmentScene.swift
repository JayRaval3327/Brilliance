// Copyright © 2021 LVMH. All rights reserved.

import Foundation

struct BookAppointmentScene: Scene {

    let clientID: String?
    let onDone: (BookAppointmentDoneData?, UIViewController) -> Void

    init(clientID: String? = nil,
         onDone: @escaping (BookAppointmentDoneData?, UIViewController) -> Void) {
        self.clientID = clientID
        self.onDone = onDone
    }

    func createViewController() -> BookAppointmentViewController {
        return BookAppointmentViewController()
    }

    func configure(controller: BookAppointmentViewController, using factory: SceneFactory) {
        let router = DefaultGenericFormRouter(controller: controller, factory: factory)
        let viewModel = BookAppointmentViewModel(
            clientID: self.clientID,
            onDone: { [weak controller] doneData in
                guard let controller = controller else { return }
                self.onDone(doneData, controller)
            },
            router: router)
        controller.viewModel = viewModel
    }
}
