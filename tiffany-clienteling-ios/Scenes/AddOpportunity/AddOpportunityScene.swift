//
//  AddOpportunityScene.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-05.
//

import MaisonKit

struct AddOpportunityScene: Scene {

    private let opportunityId: String
    
    init(opportunityId: String) {
        self.opportunityId = opportunityId
    }
    
    func createViewController() -> AddOpportunityViewController {
        return AddOpportunityViewController()
    }

    func configure(controller: AddOpportunityViewController,
                   using factory: SceneFactory) {
        let router = DefaultGenericFormRouter(controller: controller, factory: factory)
        let viewModel = AddOpportunityViewModel(router: router, opportunityId: self.opportunityId)
        controller.viewModel = viewModel
    }
}
