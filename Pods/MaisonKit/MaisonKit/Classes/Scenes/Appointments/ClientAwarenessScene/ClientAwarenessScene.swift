// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct ClientAwarenessScene: Scene {

    let clientID: String
    let onDone: (UIViewController) -> Void

    init(clientID: String,
         onDone: @escaping (UIViewController) -> Void) {
        self.clientID = clientID
        self.onDone = onDone
    }

    func createViewController() -> ClientAwarenessViewController {
        return ClientAwarenessViewController()
    }

    func configure(controller: ClientAwarenessViewController, using factory: SceneFactory) {
        let router = ClientAwarenessRouter(controller: controller, factory: factory)
        let viewModel = ClientAwarenessViewModel(
            clientID: self.clientID,
            onDone: { [weak controller] in
                guard let controller = controller else { return }
                self.onDone(controller)
            },
            router: router)
        controller.viewModel = viewModel
    }
}
