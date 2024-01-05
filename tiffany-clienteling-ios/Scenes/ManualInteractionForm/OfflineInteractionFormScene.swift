// 
//  OfflineInteractionFormScene.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 02/01/2024.
//
import MaisonKit

struct OfflineInteractionFormScene: Scene {
    let clientID: String
    let onDone: (UIViewController, _ didCreate: Bool) -> Void
    
    func createViewController() -> OfflineInteractionViewController {
        return OfflineInteractionViewController()
    }

    func configure(controller: OfflineInteractionViewController,
                   using factory: SceneFactory) {
        let router = DefaultGenericFormRouter(controller: controller, factory: factory)
        let viewModel = OfflineInteractionFormViewModel(clientID: self.clientID, router: router) { [weak controller] didCreate in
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
            return OfflineInteractionFormScene(clientID: clientID) { controller, didCreate in
                handler.onDone?(controller)
                onDone?(didCreate)
            }
        })
    }
}
