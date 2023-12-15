// 
//  OpportunitySearchRouter.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 28/11/2023.
//

import MaisonKit

protocol OpportunitySearchRouter: ActionScenePresenterRouter {
    func presentOpportunityDetails(opportunityID: OpportunityDisplayable.ID, didDeleteOpportunity: @escaping () -> Void)
}

final class DefaultOpportunitySearchRouter: Router<OpportunitySearchViewController>, OpportunitySearchRouter, DefaultActionScenePresenterRouter {
    func presentOpportunityDetails(opportunityID: OpportunityDisplayable.ID, didDeleteOpportunity: @escaping () -> Void) {
        let scene = OpportunityDetailsScene(clientId: nil, opportunityId: opportunityID) { didDelete, controller in
            controller.navigationController?.popViewController(animated: true)
            if didDelete {
                didDeleteOpportunity()
            }
        }
        let controller = self.factory.createViewController(scene)
        self.push(controller)
    }
}
