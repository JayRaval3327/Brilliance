// 
//  ManualInteractionFormScene.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 02/01/2024.
//
import MaisonKit

struct ManualInteractionFormScene: Scene {
    let clientID: String
    let onDone: (UIViewController, _ didCreate: Bool) -> Void
    
    func createViewController() -> ManualInteractionFormViewController {
        return ManualInteractionFormViewController()
    }

    func configure(controller: ManualInteractionFormViewController,
                   using factory: SceneFactory) {
        let router = DefaultGenericFormRouter(controller: controller, factory: factory)
        let viewModel = ManualInteractionFormViewModel(clientID: self.clientID, router: router) { [weak controller] didCreate in
            guard let controller else { return }
            self.onDone(controller, didCreate)
        }
        controller.viewModel = viewModel
    }
}

extension MenuAction {
    private enum Labels {
        static let menuActionTitle = MKLocalizedStringEnglishFallBack("offline-outreach.menu-action.title",
                                                                      comment: "The title for the create offline outreach button")
    }
    static func offlineOutreach(clientID: String, onDone: ((_ didCreate: Bool) -> Void)? = nil) -> MenuAction {
        return MenuAction(accessibilityIdentifier: "create_timeline_event",
                          localizedTitle: Labels.menuActionTitle,
                          preferredPresentationStyle: .modal,
                          sceneFactory: { handler in
            return ManualInteractionFormScene(clientID: clientID) { controller, didCreate in
                handler.onDone?(controller)
                onDone?(didCreate)
            }
        })
    }
}
