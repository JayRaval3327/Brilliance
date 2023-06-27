// 
//  OpportunityDetailsScene.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-23.
//
import MaisonKit

struct OpportunityDetailsScene: Scene {
    
    private let opportunityId: String
    private let clientId: String
    
    init(clientId : String, opportunityId: String) {
        self.opportunityId = opportunityId
        self.clientId = clientId
    }

    func createViewController() -> OpportunityDetailsViewController {
        return OpportunityDetailsViewController()
    }

    func configure(controller: OpportunityDetailsViewController,
                   using factory: SceneFactory) {
        let router = DefaultOpportunityDetailsRouter(controller: controller, factory: factory)
        let viewModel = OpportunityDetailsViewModel(clientId: clientId, opportunityId: opportunityId, router: router)
        controller.viewModel = viewModel
    }
}
