// 
//  NotesAndPreferencesTabFormScene.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 29/05/2023.
//

import MaisonKit

struct NotesAndPreferencesTabFormScene: Scene {
    
    private let recordTypeId: String
    private let preferenceId: String?
    
    init(recordTypeId: String, preferenceId: String? = nil) {
        self.recordTypeId = recordTypeId
        self.preferenceId = preferenceId
    }

    func createViewController() -> NotesAndPreferencesTabFormViewController {
        return NotesAndPreferencesTabFormViewController()
    }

    func configure(controller: NotesAndPreferencesTabFormViewController,
                   using factory: SceneFactory) {
        let router = DefaultGenericFormRouter(controller: controller, factory: factory)
        let viewModel = NotesAndPreferencesTabFormViewModel(router: router,
                                                            recordTypeId: self.recordTypeId,
                                                            preferenceId: self.preferenceId)
        controller.viewModel = viewModel
    }
}
