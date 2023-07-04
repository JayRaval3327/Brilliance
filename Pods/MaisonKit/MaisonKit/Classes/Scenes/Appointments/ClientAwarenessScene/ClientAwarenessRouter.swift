// Copyright © 2023 LVMH. All rights reserved.

import Foundation

final class ClientAwarenessRouter: Router<ClientAwarenessViewController>, TemplateSelectionPresentingRouter, DefaultGenericFormPresenterRouter {

    func presentOutreachScene(getOutreachActions: @escaping GetOutreachActionsMethod,
                              onItemSelected: @escaping (OutreachType, String?) -> Void) {
        let scene = self.factory.retrieveScene(with: OutreachSelectionRouteDescriptor(getOutreachActions: getOutreachActions,
                                                                                      onCancel: { controller in
            controller.dismiss(animated: true)
        },
                                                                                      onItemSelected: { type, recipient, controller in
            controller.dismiss(animated: true) {
                onItemSelected(type, recipient)
            }
        }))
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }
}
