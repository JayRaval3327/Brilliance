// 
//  OpportunitiesRouter.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 01/06/2023.
//

import MaisonKit

public protocol OpportunitiesRouter {
    func presentNewOpportunityScreen()
}

final class DefaultOpportunitiesRouter: Router<OpportunitiesViewController>, OpportunitiesRouter {
    func presentNewOpportunityScreen() {
        let scene = AddOpportunityScene(opportunityId: "")
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }
}
