// 
//  OpportunitiesRouter.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 01/06/2023.
//

import MaisonKit

protocol OpportunitiesRouter: ActionScenePresenterRouter {
    func presentCreateNewOpportunityScreen(clientId: String?, onDone: @escaping (String?) -> Void)
    func presentOpportunityDetailsScreen(clientId: String?, opportunityId: String, onDelete: @escaping (Bool) -> Void)
    func presentOpportunityProducts(opportunityID: String, products: [ProductOpportunityDisplayable], onDone: @escaping () -> Void)
    func pushToClient360(clientID: String)
}

final class DefaultOpportunitiesRouter: Router<OpportunitiesViewController>, OpportunitiesRouter, DefaultActionScenePresenterRouter {
    
    func presentCreateNewOpportunityScreen(clientId: String?,
                                           onDone: @escaping (String?) -> Void) {
        let scene = OpportunityFormScene(clientId: clientId) { opportunityID, controller in
            controller.dismiss(animated: true) {
                onDone(opportunityID)
            }
        }
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }
    
    func presentOpportunityDetailsScreen(clientId: String?,
                                         opportunityId: String,
                                         onDelete: @escaping (Bool) -> Void) {
        let scene = OpportunityDetailsScene(clientId: clientId, opportunityId: opportunityId, onDelete: { success, controller in
            controller.navigationController?.popViewController(animated: true)
            onDelete(success)
        })
        let controller = self.factory.createViewController(scene)
        self.push(controller)
    }
    
    func presentOpportunityProducts(opportunityID: String, products: [ProductOpportunityDisplayable], onDone: @escaping () -> Void) {
        let scene = OpportunitiyProductsScene(opportunityID: opportunityID,
                                              products: products,
                                              onDone: { controller, _ in
            onDone()
            controller.dismiss(animated: true)
        }, onCancel: { controller in
            controller.dismiss(animated: true)
            onDone()
        })
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }
    
    func pushToClient360(clientID: String) {
        let client360Scene = self.factory.retrieveScene(with: Client360RouteDescriptor(clientID: clientID))
        let client360Controller = self.factory.createViewController(client360Scene)
        self.push(client360Controller)
    }
}
