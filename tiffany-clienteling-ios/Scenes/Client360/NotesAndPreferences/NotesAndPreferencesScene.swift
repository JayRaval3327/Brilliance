// 
//  NotesAndPreferencesScene.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 29/05/2023.
//
import MaisonKit

struct NotesAndPreferencesScene: Scene {

    private let clientId: String
    
    init(clientId: String) {
        self.clientId = clientId
    }
    
    func createViewController() -> NotesAndPreferencesViewController {
        return NotesAndPreferencesViewController()
    }

    @MainActor
    func configure(controller: NotesAndPreferencesViewController,
                   using factory: SceneFactory) {
        let router = DefaultNotesAndPreferencesRouter(controller: controller, factory: factory)
        let viewModel = NotesAndPreferencesViewModel(router: router, clientId: self.clientId)
        controller.viewModel = viewModel
    }
}
