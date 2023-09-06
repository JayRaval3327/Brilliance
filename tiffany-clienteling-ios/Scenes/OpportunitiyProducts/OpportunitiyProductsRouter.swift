// 
//  OpportunitiyProductsRouter.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-07-18.
//

import MaisonKit

protocol OpportunitiyProductsRouter {
    func presentAddProductScreen(opportunityId: String,
                                 onDone: @escaping (ProductOpportunityDisplayable?) -> Void)
    func pushToProductDetails(productDisplayable: ProductOpportunityDisplayable,
                              opportunityID: String,
                              onDone: @escaping (ProductOpportunityDisplayable?) -> Void)
}

final class DefaultOpportunitiyProductsRouter: Router<OpportunitiyProductsViewController>, OpportunitiyProductsRouter {
    func presentAddProductScreen(opportunityId: String,
                                 onDone: @escaping (ProductOpportunityDisplayable?) -> Void) {
        let scene = AddProductScene(opportunityId: opportunityId,
                                    performAdd: false) { product, controller in
            controller.dismiss(animated: true) {
                onDone(product)
            }
        }
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }
    
    func pushToProductDetails(productDisplayable: ProductOpportunityDisplayable, opportunityID: String, onDone: @escaping (ProductOpportunityDisplayable?) -> Void) {
        let scene = OpportunityProductDetailsScene(product: productDisplayable,
                                                   opportunityID: opportunityID,
                                                   performAdd: false) { [weak self] product in
            onDone(product)
            self?.controller?.navigationController?.popViewController(animated: true)
        }
        let controller = self.factory.createViewController(scene)
        self.push(controller)
    }
}
