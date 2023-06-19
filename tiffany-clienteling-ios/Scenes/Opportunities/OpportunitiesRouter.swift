// 
//  OpportunitiesRouter.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 01/06/2023.
//

import MaisonKit

protocol OpportunitiesRouter {
    func presentCreateNewOpportunityScreen(opportunityId : String)
    func presentCreateEditOpportunityScreen(opportunityId : String, selectedOpportunity: Opportunity)
}

final class DefaultOpportunitiesRouter: Router<OpportunitiesViewController>, OpportunitiesRouter {

    func presentCreateNewOpportunityScreen(opportunityId : String) {
        
        let scene = AddOpportunityScene(opportunityId: opportunityId) { controller in
            controller.dismiss(animated: true, completion: nil)
        }
        
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }
    
    func presentCreateEditOpportunityScreen(opportunityId : String, selectedOpportunity: Opportunity) {

        let scene = AddOpportunityScene(opportunityId: opportunityId, opportunity : selectedOpportunity) { controller in
            controller.dismiss(animated: true, completion: nil)
        }
        
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }
}
