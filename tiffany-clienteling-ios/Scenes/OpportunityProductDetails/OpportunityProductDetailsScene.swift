// 
//  OpportunityProductDetailsScene.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-22.
//

import MaisonKit

struct OpportunityProductDetailsScene: Scene {
    
    private let skuProduct: Product
    
    init(skuProduct: Product) {
        self.skuProduct = skuProduct
    }

    func createViewController() -> OpportunityProductDetailsViewController {
        return OpportunityProductDetailsViewController()
    }

    func configure(controller: OpportunityProductDetailsViewController,
                   using factory: SceneFactory) {
        let router = DefaultOpportunityProductDetailsRouter(controller: controller, factory: factory)
        let viewModel = OpportunityProductDetailsViewModel(router: router, skuProduct: skuProduct, quantity: 1)
        controller.viewModel = viewModel
    }
}
