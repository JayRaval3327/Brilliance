// 
//  OpportunityProductDetailsScene.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-22.
//

import MaisonKit

struct OpportunityProductDetailsScene: Scene {
    
    private let opportunityID: String
    private let performAdd: Bool
    private let product: ProductOpportunityDisplayable
    private let productID: String?
    private let onDone: ((UIViewController, ProductOpportunityDisplayable?, Bool) -> Void)
    
    init(product: ProductOpportunityDisplayable,
         opportunityID: String,
         performAdd: Bool,
         productID: String?,
         onDone: @escaping ((UIViewController, ProductOpportunityDisplayable?, Bool) -> Void)) {
        self.product = product
        self.opportunityID = opportunityID
        self.performAdd = performAdd
        self.productID = productID
        self.onDone = onDone
    }

    func createViewController() -> OpportunityProductDetailsViewController {
        return OpportunityProductDetailsViewController()
    }

    func configure(controller: OpportunityProductDetailsViewController,
                   using factory: SceneFactory) {
        let router = DefaultOpportunityProductDetailsRouter(controller: controller, factory: factory)
        
        let viewModel = OpportunityProductDetailsViewModel(router: router,
                                                           opportunityID: opportunityID,
                                                           performAdd: performAdd,
                                                           product: product) { [weak controller] product, update in
            guard let controller else { return }
            onDone(controller, product, update)
        }
        
        controller.viewModel = viewModel
    }
}
