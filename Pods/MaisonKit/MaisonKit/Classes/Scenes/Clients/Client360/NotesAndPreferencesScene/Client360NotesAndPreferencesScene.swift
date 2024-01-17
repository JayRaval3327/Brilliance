// Copyright © 2021 LVMH. All rights reserved.

import Foundation

struct Client360NotesAndPreferencesScene: Scene {

    private let clientID: String

    init(clientID: String) {
        self.clientID = clientID
    }

    func createViewController() -> Client360NotesAndPreferencesViewController {
        return Client360NotesAndPreferencesViewController()
    }

    func configure(controller: Client360NotesAndPreferencesViewController,
                   using factory: SceneFactory) {
        let router = DefaultGenericFormRouter(controller: controller, factory: factory)
        controller.viewModel = Client360NotesAndPreferencesViewModel(clientID: self.clientID, router: router)
    }
}
