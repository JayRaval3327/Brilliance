//
//  OpportunityFormRouter.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-05.
//

import MaisonKit

public protocol OpportunityFormRouter: GenericFormRouter {
    func presentAddProductScreen(opportunityId: String)
}

final class DefaultOpportunityFormRouter: Router<OpportunityFormViewController>, OpportunityFormRouter, DefaultGenericFormPresenterRouter {
    func presentAddProductScreen(opportunityId: String) {
        let scene = AddProductScene(opportunityId: opportunityId, onCancel: { controller in
            controller.dismiss(animated: true)
        })
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }
}
