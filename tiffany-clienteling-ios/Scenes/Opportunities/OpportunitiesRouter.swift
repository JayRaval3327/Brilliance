// 
//  OpportunitiesRouter.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 01/06/2023.
//

import MaisonKit

protocol OpportunitiesRouter {
    func presentNewOpportunityScreen(selectedOpportunity : opportunity? , onDone: @escaping (Bool) -> Void)
}

final class DefaultOpportunitiesRouter: Router<OpportunitiesViewController>, OpportunitiesRouter {
    func presentNewOpportunityScreen(selectedOpportunity : opportunity? , onDone: @escaping (Bool) -> Void) {
//        let scene = AddOpportunityScene(opportunityId: "", onDone: { _,_  in
//            onDone(true)
//        })
        
        let descriptor = OpportunitiesRouterDescriptor(selectedOpportunity: selectedOpportunity)
        let scene = self.factory.retrieveScene(with: descriptor)
        
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }
}
