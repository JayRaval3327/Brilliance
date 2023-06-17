// 
//  OpportunitiesRouter.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 01/06/2023.
//

import MaisonKit

protocol OpportunitiesRouter {
    func presentNewOpportunityScreen(selectedOpportunity : opportunity?)
}

final class DefaultOpportunitiesRouter: Router<OpportunitiesViewController>, OpportunitiesRouter {
    func presentNewOpportunityScreen(selectedOpportunity : opportunity?) {
        let descriptor = OpportunitiesRouterDescriptor(selectedOpportunity: selectedOpportunity, onCancel: { controller in
            controller.dismiss(animated: true, completion: nil)
        })
        let scene = self.factory.retrieveScene(with: descriptor)
        
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }
}
