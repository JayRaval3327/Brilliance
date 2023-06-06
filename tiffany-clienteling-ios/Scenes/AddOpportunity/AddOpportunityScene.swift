//
//  AddOpportunityScene.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-05.
//

import MaisonKit

struct AddOpportunityScene: Scene {

    private let clientId: String
    
    init(clientId: String) {
        self.clientId = clientId
    }
    
    func createViewController() -> AddOpportunityViewController {
        return AddOpportunityViewController()
    }

    func configure(controller: AddOpportunityViewController,
                   using factory: SceneFactory) {
        let router = DefaultAddOpportunityRouter(controller: controller, factory: factory)
        let viewModel = AddOpportunityViewModel(router: router, clientId: self.clientId)
        controller.viewModel = viewModel
    }
}
