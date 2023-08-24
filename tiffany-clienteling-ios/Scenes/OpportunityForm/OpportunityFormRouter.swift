//
//  OpportunityFormRouter.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-05.
//

import MaisonKit

protocol OpportunityFormRouter: GenericFormRouter {
    func presentAddProductScreen(opportunityId: String, onDone: @escaping (ProductOpportunityDisplayable?, Bool) -> Void)
}

final class DefaultOpportunityFormRouter: Router<OpportunityFormViewController>, OpportunityFormRouter, DefaultGenericFormPresenterRouter {
    func presentAddProductScreen(opportunityId: String, onDone: @escaping (ProductOpportunityDisplayable?, Bool) -> Void) {
        let scene = AddProductScene(opportunityId: opportunityId,
                                    performAdd: true,
                                    onCancel: { controller in
            controller.dismiss(animated: true)
        }, onDone: onDone)
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }
}
