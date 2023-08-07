// 
//  MyOpportunitiesRouter.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-08-07.
//

import MaisonKit

protocol MyOpportunitiesRouter {
    func presentCreateNewOpportunityScreen(clientId: String, onDone: @escaping (Bool, String) -> Void)
    func presentOpportunityDetailsScreen(clientId: String, opportunityId: String, onDelete: @escaping (Bool) -> Void)
    func presentOpportunityProducts(opportunityID: String, onDone: @escaping () -> Void)
}

final class DefaultMyOpportunitiesRouter: Router<MyOpportunitiesViewController>, MyOpportunitiesRouter {
    
    func presentCreateNewOpportunityScreen(clientId: String,
                                           onDone: @escaping (Bool, String) -> Void) {
        let scene = OpportunityFormScene(clientId: clientId, onCancel: { controller in
            controller.dismiss(animated: true)
        }, onDone: onDone)
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }
    
    func presentOpportunityDetailsScreen(clientId: String,
                                         opportunityId: String,
                                         onDelete: @escaping (Bool) -> Void) {
        let scene = OpportunityDetailsScene(clientId: clientId, opportunityId: opportunityId, onDelete: { success, controller in
            controller.navigationController?.popViewController(animated: true)
            onDelete(success)
        })
        let controller = self.factory.createViewController(scene)
        self.push(controller)
    }
    
    func presentOpportunityProducts(opportunityID: String, onDone: @escaping () -> Void) {
        let scene = OpportunitiyProductsScene(opportunityID: opportunityID, onCancel: { controller in
            controller.dismiss(animated: true)
            onDone()
        })
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }
}
