// 
//  NotesAndPreferencesTabFormScene.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 29/05/2023.
//

import MaisonKit

struct NotesAndPreferencesTabFormScene: Scene {
    
    private let clientID: String
    private let recordTypeID: String
    private let preferenceID: String?

    private let onDone: (_ didSave: Bool) -> Void
    private let onDelete: () -> Void
    init(clientID: String,
         recordTypeID: String,
         preferenceID: String? = nil,
         onDone: @escaping (Bool) -> Void,
         onDelete: @escaping () -> Void = {}) {
        self.clientID = clientID
        self.recordTypeID = recordTypeID
        self.preferenceID = preferenceID
        self.onDone = onDone
        self.onDelete = onDelete
    }

    func createViewController() -> NotesAndPreferencesTabFormViewController {
        return NotesAndPreferencesTabFormViewController()
    }

    func configure(controller: NotesAndPreferencesTabFormViewController,
                   using factory: SceneFactory) {
        let router = DefaultGenericFormRouter(controller: controller, factory: factory)
        let viewModel = NotesAndPreferencesTabFormViewModel(router: router,
                                                            clientID: self.clientID,
                                                            recordTypeID: self.recordTypeID,
                                                            preferenceID: self.preferenceID) { [weak controller] result in
            controller?.dismiss(animated: true) {
                switch result {
                case .save(let success):
                    self.onDone(success)
                case .delete:
                    self.onDelete()
                }
            }
        }
        controller.viewModel = viewModel
    }
}
