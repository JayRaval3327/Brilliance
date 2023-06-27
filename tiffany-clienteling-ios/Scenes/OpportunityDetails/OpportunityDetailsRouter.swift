// 
//  OpportunityDetailsRouter.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-23.
//
import MaisonKit

public protocol OpportunityDetailsRouter: GenericFormRouter {
    func presentEditOpportunityScreen(clientId: String, opportunityId: String)
}

final class DefaultOpportunityDetailsRouter: Router<OpportunityDetailsViewController>, OpportunityDetailsRouter, DefaultGenericFormPresenterRouter {
    func presentEditOpportunityScreen(clientId: String, opportunityId: String) {
        let scene = OpportunityFormScene(clientId: clientId, opportunityId: opportunityId) { controller in
            controller.dismiss(animated: true, completion: nil)
        }
        
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }
}
