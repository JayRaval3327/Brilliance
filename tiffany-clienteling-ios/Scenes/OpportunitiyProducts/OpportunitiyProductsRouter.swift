// 
//  OpportunitiyProductsRouter.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-07-18.
//

import MaisonKit

public protocol OpportunitiyProductsRouter {
    func presentAddProductScreen(opportunityId: String, onDone: @escaping (Bool) -> Void)
    func pushToProductDetails(productDisplayable: OpportunityProductDisplayable, opportunityID: String, onDone: @escaping (Bool) -> Void)
}

final class DefaultOpportunitiyProductsRouter: Router<OpportunitiyProductsViewController>, OpportunitiyProductsRouter {
    func presentAddProductScreen(opportunityId: String, onDone: @escaping (Bool) -> Void) {
        let scene = AddProductScene(opportunityId: opportunityId, onCancel: { controller in
            controller.dismiss(animated: true)
        }, onDone: onDone)
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }
    
    func pushToProductDetails(productDisplayable: OpportunityProductDisplayable, opportunityID: String, onDone: @escaping (Bool) -> Void){
        let scene = OpportunityProductDetailsScene(skuProduct: Product(description: productDisplayable.opportunityProduct!.description ?? "",
                                                                       imageURL: productDisplayable.opportunityProduct!.imageURL,
                                                                       price: productDisplayable.opportunityProduct!.unitPrice,
                                                                       sku: productDisplayable.opportunityProduct!.sku),
                                                   quantity: Int(productDisplayable.opportunityProduct!.quantity),
                                                   opportunityID: opportunityID,
                                                   productID: productDisplayable.opportunityProduct!.id) { controller in
//            controller.dismiss(animated: true)
            controller.navigationController?.popViewController(animated: true)
        }
        let controller = self.factory.createViewController(scene)
        self.push(controller)
    }
}
