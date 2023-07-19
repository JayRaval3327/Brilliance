// 
//  OpportunityProductDetailsScene.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-22.
//

import MaisonKit

struct OpportunityProductDetailsScene: Scene {
    
    private let opportunityID: String
    private let skuProduct: Product
    private let quantity: Int
    private let productID: String?
    private let onDone: ((UIViewController) -> Void)
    
    init(skuProduct: Product,
         quantity: Int = 1,
         opportunityID: String,
         productID: String?,
         onDone: @escaping ((UIViewController) -> Void)) {
        self.skuProduct = skuProduct
        self.opportunityID = opportunityID
        self.quantity = quantity
        self.productID = productID
        self.onDone = onDone
    }

    func createViewController() -> OpportunityProductDetailsViewController {
        return OpportunityProductDetailsViewController()
    }

    func configure(controller: OpportunityProductDetailsViewController,
                   using factory: SceneFactory) {
        let router = DefaultOpportunityProductDetailsRouter(controller: controller, factory: factory)
        
        let onDoneAction = { [weak controller] in
            guard let controller else { return }
            onDone(controller)
        }
        
        let viewModel = OpportunityProductDetailsViewModel(router: router, opportunityID: opportunityID, skuProduct: skuProduct, quantity: quantity, productID: productID,onDone: onDoneAction)
        controller.viewModel = viewModel
    }
}
