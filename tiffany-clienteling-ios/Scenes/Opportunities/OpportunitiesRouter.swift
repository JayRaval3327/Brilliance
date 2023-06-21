// 
//  OpportunitiesRouter.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 01/06/2023.
//

import MaisonKit

protocol OpportunitiesRouter {
    func presentCreateNewOpportunityScreen(clientId: String)
    func presentCreateEditOpportunityScreen(clientId: String, opportunityId: String)
}

final class DefaultOpportunitiesRouter: Router<OpportunitiesViewController>, OpportunitiesRouter {
    
    func presentCreateNewOpportunityScreen(clientId: String) {
        
        let scene = OpportunityFormScene(clientId: clientId) { controller in
            controller.dismiss(animated: true, completion: nil)
        }
        
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }
    
    func presentCreateEditOpportunityScreen(clientId: String, opportunityId: String) {
        let scene = OpportunityFormScene(clientId: clientId, opportunityId: opportunityId) { controller in
            controller.dismiss(animated: true, completion: nil)
        }
        
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }
}
