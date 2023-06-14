//
//  AddOpportunityRouter.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-05.
//

import MaisonKit

public protocol AddOpportunityRouter {
    func presentAddProductScreen()
}

final class DefaultAddOpportunitiesRouter: Router<AddOpportunityViewController>, AddOpportunityRouter {
    func presentAddProductScreen() {
        let scene = AddProductScene()
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }
}
