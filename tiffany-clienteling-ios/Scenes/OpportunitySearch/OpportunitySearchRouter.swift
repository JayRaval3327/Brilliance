// 
//  OpportunitySearchRouter.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 28/11/2023.
//

import MaisonKit

protocol OpportunitySearchRouter: ActionScenePresenterRouter {
    func presentOpportunityDetails(opportunityID: OpportunityDisplayable.ID)
}

final class DefaultOpportunitySearchRouter: Router<OpportunitySearchViewController>, OpportunitySearchRouter, DefaultActionScenePresenterRouter {
    func presentOpportunityDetails(opportunityID: OpportunityDisplayable.ID) {
        let scene = OpportunityDetailsScene(clientId: nil, opportunityId: opportunityID) { _, controller in
            controller.navigationController?.popViewController(animated: true)
        }
        let controller = self.factory.createViewController(scene)
        self.push(controller)
    }
}
