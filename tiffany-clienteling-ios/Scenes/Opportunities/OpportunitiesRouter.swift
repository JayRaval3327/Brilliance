// 
//  OpportunitiesRouter.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 01/06/2023.
//

import MaisonKit

public protocol OpportunitiesRouter {
    func presentNewOpportunityScreen(onDone: @escaping (Bool) -> Void)
}

final class DefaultOpportunitiesRouter: Router<OpportunitiesViewController>, OpportunitiesRouter {
    func presentNewOpportunityScreen(onDone: @escaping (Bool) -> Void) {
        let scene = AddOpportunityScene(opportunityId: "", onDone: { _,_  in
            onDone(true)
        })
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }
}
