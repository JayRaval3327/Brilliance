//
//  AddOpportunityRouter.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-05.
//

import MaisonKit

public protocol AddOpportunityRouter : GenericFormRouter {
    func presentAddProductScreen()
}

final class DefaultAddOpportunitiesRouter: Router<AddOpportunityViewController>, AddOpportunityRouter, DefaultGenericFormPresenterRouter {
    func presentAddProductScreen() {
        let scene = AddProductScene()
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }
}
