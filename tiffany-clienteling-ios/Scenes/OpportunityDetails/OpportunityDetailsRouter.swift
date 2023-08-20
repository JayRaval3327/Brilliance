// 
//  OpportunityDetailsRouter.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-23.
//
import MaisonKit

protocol OpportunityDetailsRouter: GenericFormRouter {
    func presentEditOpportunityScreen(clientId: String?,
                                      opportunityId: String,
                                      data: GenericFormData<AnyFormData>?,
                                      onDone: @escaping (Bool, String) -> Void,
                                      onDelete: @escaping () -> Void)
    func presentAddProductScreen(opportunityId: String, onDone: @escaping (ProductOpportunityDisplayable?, Bool) -> Void)
    func presentOpportunityProducts(opportunityID: String, products: [ProductOpportunityDisplayable], onDone: @escaping (Bool) -> Void)
}

final class DefaultOpportunityDetailsRouter: Router<OpportunityDetailsViewController>, OpportunityDetailsRouter, DefaultGenericFormPresenterRouter {
    func presentEditOpportunityScreen(clientId: String?,
                                      opportunityId: String,
                                      data: GenericFormData<AnyFormData>?,
                                      onDone: @escaping (Bool, String) -> Void,
                                      onDelete: @escaping () -> Void) {
        let scene = OpportunityFormScene(clientId: clientId,
                                         opportunityId: opportunityId,
                                         data: data,
                                         onCancel: { controller in
            controller.dismiss(animated: true)
        },
                                         onDone: onDone,
                                         onDelete: onDelete)
        
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }
    
    func presentAddProductScreen(opportunityId: String, onDone: @escaping (ProductOpportunityDisplayable?, Bool) -> Void) {
        let scene = AddProductScene(opportunityId: opportunityId,
                                    performAdd: true,
                                    onCancel: { controller in
            controller.dismiss(animated: true)
        }, onDone: onDone)
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }
    
    func presentOpportunityProducts(opportunityID: String, products: [ProductOpportunityDisplayable], onDone: @escaping (Bool) -> Void) {
        let scene = OpportunitiyProductsScene(opportunityID: opportunityID,
                                              products: products,
                                              onDone: { controller, success in
            onDone(success)
            controller.dismiss(animated: true)
        }, onCancel: { controller in
            controller.dismiss(animated: true)
        })
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }
}
