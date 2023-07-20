// 
//  OpportunitiyProductsRouter.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-07-18.
//

import MaisonKit

public protocol OpportunitiyProductsRouter {
    func presentAddProductScreen(opportunityId: String, onDone: @escaping (Bool) -> Void)
    func pushToProductDetails(productDisplayable: ProductOpportunityDisplayable, opportunityID: String)
}

final class DefaultOpportunitiyProductsRouter: Router<OpportunitiyProductsViewController>, OpportunitiyProductsRouter {
    func presentAddProductScreen(opportunityId: String, onDone: @escaping (Bool) -> Void) {
        let scene = AddProductScene(opportunityId: opportunityId, onCancel: { controller in
            controller.dismiss(animated: true)
        }, onDone: onDone)
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }
    
    func pushToProductDetails(productDisplayable: ProductOpportunityDisplayable, opportunityID: String){
        
        let scene = OpportunityProductDetailsScene(product: productDisplayable,
                                                   quantity: productDisplayable.quantity ?? 1,
                                                   opportunityID: opportunityID,
                                                   productID: productDisplayable.id) { controller in
            controller.navigationController?.popViewController(animated: true)
        }
        let controller = self.factory.createViewController(scene)
        self.push(controller)
    }
}
