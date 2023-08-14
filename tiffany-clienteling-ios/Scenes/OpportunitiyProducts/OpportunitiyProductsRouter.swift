// 
//  OpportunitiyProductsRouter.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-07-18.
//

import MaisonKit

protocol OpportunitiyProductsRouter {
    func presentAddProductScreen(opportunityId: String,
                                 onCancel: @escaping () -> Void,
                                 onDone: @escaping (ProductOpportunityDisplayable?, Bool) -> Void)
    func pushToProductDetails(productDisplayable: ProductOpportunityDisplayable,
                              opportunityID: String,
                              onDone: @escaping (ProductOpportunityDisplayable?, Bool) -> Void)
}

final class DefaultOpportunitiyProductsRouter: Router<OpportunitiyProductsViewController>, OpportunitiyProductsRouter {
    func presentAddProductScreen(opportunityId: String, onCancel: @escaping () -> Void, onDone: @escaping (ProductOpportunityDisplayable?, Bool) -> Void) {
        let scene = AddProductScene(opportunityId: opportunityId,
                                    performAdd: false,
                                    onCancel: { controller in
            controller.dismiss(animated: true)
            onCancel()
        }, onDone: onDone)
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }
    
    func pushToProductDetails(productDisplayable: ProductOpportunityDisplayable, opportunityID: String, onDone: @escaping (ProductOpportunityDisplayable?, Bool) -> Void) {
        
        let scene = OpportunityProductDetailsScene(product: productDisplayable,
                                                   opportunityID: opportunityID,
                                                   performAdd: false) { controller, product, update in
            onDone(product, update)
            controller.navigationController?.popViewController(animated: true)
        }
        let controller = self.factory.createViewController(scene)
        self.push(controller)
    }
}
