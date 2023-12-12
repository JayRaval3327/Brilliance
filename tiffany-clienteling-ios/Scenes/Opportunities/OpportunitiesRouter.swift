// 
//  OpportunitiesRouter.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 01/06/2023.
//

import MaisonKit

protocol OpportunitiesRouter {
    func presentCreateNewOpportunityScreen(clientId: String?, onDone: @escaping (String?) -> Void)
    func presentOpportunityDetailsScreen(clientId: String?, opportunityId: String, onDelete: @escaping (Bool) -> Void)
    func presentOpportunityProducts(opportunityID: String, products: [ProductOpportunityDisplayable], onDone: @escaping () -> Void)
//    func presentOpportunitiesFilterScreen(filterData: OpportunitiesFilterData?, onDone: @escaping (OpportunitiesFilterData?) -> Void)
    func presentFiltersForm(form: DynamicFormDisplayable, resultCount: Int?, onDone: @escaping (AnyFormData?) -> Void)
}

final class DefaultOpportunitiesRouter: Router<OpportunitiesViewController>, OpportunitiesRouter {

    func presentCreateNewOpportunityScreen(clientId: String?,
                                           onDone: @escaping (String?) -> Void) {
        let scene = OpportunityFormScene(clientId: clientId) { opportunityID, controller in
            controller.dismiss(animated: true) {
                onDone(opportunityID)
            }
        }
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }
    
    func presentOpportunityDetailsScreen(clientId: String?,
                                         opportunityId: String,
                                         onDelete: @escaping (Bool) -> Void) {
        let scene = OpportunityDetailsScene(clientId: clientId, opportunityId: opportunityId, onDelete: { success, controller in
            controller.navigationController?.popViewController(animated: true)
            onDelete(success)
        })
        let controller = self.factory.createViewController(scene)
        self.push(controller)
    }
    
    func presentOpportunityProducts(opportunityID: String, products: [ProductOpportunityDisplayable], onDone: @escaping () -> Void) {
        let scene = OpportunitiyProductsScene(opportunityID: opportunityID,
                                              products: products,
                                              onDone: { controller, _ in
            onDone()
            controller.dismiss(animated: true)
        }, onCancel: { controller in
            controller.dismiss(animated: true)
            onDone()
        })
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }
    
    func presentFiltersForm(form: DynamicFormDisplayable, resultCount: Int?, onDone: @escaping (AnyFormData?) -> Void) {
        let scene = OpportunitiesFilterScene(filterData: form, resultCount: resultCount) { filterData, controller in
            onDone(filterData)
            controller.dismiss(animated: true)
        } onCancel: { controller in
            controller.dismiss(animated: true)
        }
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }
}
