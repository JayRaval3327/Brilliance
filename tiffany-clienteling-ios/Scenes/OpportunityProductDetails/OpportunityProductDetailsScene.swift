// 
//  OpportunityProductDetailsScene.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-22.
//

import MaisonKit

struct OpportunityProductDetailsScene: Scene {
    
    private let product: ProductOpportunityDisplayable
    private let opportunityID: String
    private let performAdd: Bool
    private let onDone: ((ProductOpportunityDisplayable?) -> Void)
    
    init(product: ProductOpportunityDisplayable,
         opportunityID: String,
         performAdd: Bool,
         onDone: @escaping (ProductOpportunityDisplayable?) -> Void) {
        self.product = product
        self.opportunityID = opportunityID
        self.performAdd = performAdd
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
                                                           product: product,
                                                           onDone: self.onDone)
        controller.viewModel = viewModel
    }
}
