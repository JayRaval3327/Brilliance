// Copyright © 2021 LVMH. All rights reserved.

import Foundation
import Biodag

/// A `Scene` to create and configure a `ClientListFormViewController` for creating new client lists
struct CreateClientListsScene: Scene {

    private let onDone: (ClientListFormViewController) -> Void
    private let context: ClientListFormContext
    /// Creates a new `CreateClientListScene`.
    /// - Parameter onDone: A closure to invoke when the user has finished creating the client list
    /// - Parameter context: The context of the client list form (dynamic or static)
    init(onDone: @escaping (ClientListFormViewController) -> Void, context: ClientListFormContext) {
        self.onDone = onDone
        self.context = context
    }

    func createViewController() -> ClientListFormViewController {
        return ClientListFormViewController()
    }

    func configure(controller: ClientListFormViewController,
                   using factory: SceneFactory) {
        let router = DefaultGenericFormRouter(controller: controller, factory: factory)
        let viewModel = ClientListFormViewModel(router: router, context: context, onDone: { [weak controller, onDone] in
            guard let controller = controller else { return }
            onDone(controller)
        })
        controller.viewModel = viewModel
    }
}
