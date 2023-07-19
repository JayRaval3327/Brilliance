// 
//  OpportunitiyProductsScene.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-07-18.
//

import MaisonKit

struct OpportunitiyProductsScene: Scene {
    
    private var opportunityID : String
    
    init(opportunityID : String) {
        self.opportunityID = opportunityID
    }

    func createViewController() -> OpportunitiyProductsViewController {
        return OpportunitiyProductsViewController()
    }

    func configure(controller: OpportunitiyProductsViewController,
                   using factory: SceneFactory) {
        let router = DefaultOpportunitiyProductsRouter(controller: controller, factory: factory)
        let viewModel = OpportunitiyProductsViewModel(router: router, opportunityID: opportunityID)
        controller.viewModel = viewModel
    }
}
