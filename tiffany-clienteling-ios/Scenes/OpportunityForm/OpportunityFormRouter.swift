//
//  OpportunityFormRouter.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-05.
//

import MaisonKit

public protocol OpportunityFormRouter: GenericFormRouter {
    func presentAddProductScreen(opportunityID: String, onDone: @escaping (Bool) -> Void)
}

final class DefaultOpportunityFormRouter: Router<OpportunityFormViewController>, OpportunityFormRouter, DefaultGenericFormPresenterRouter {
    func presentAddProductScreen(opportunityID: String, onDone: @escaping (Bool) -> Void) {
        let scene = AddProductScene(opportunityId: opportunityID, onCancel: { controller in
            controller.dismiss(animated: true)
        }, onDone: onDone)
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }
}
