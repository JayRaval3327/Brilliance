// 
//  OpportunitiesRouter.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 01/06/2023.
//

import MaisonKit

protocol OpportunitiesRouter: ActionScenePresenterRouter {
    func presentCreateNewOpportunityScreen(clientId: String?, onDone: @escaping (String?) -> Void)
    func presentOpportunityDetailsScreen(clientId: String?, opportunityId: String, onDelete: @escaping (Bool) -> Void)
    func presentOpportunityProducts(opportunityID: String, products: [ProductOpportunityDisplayable], onDone: @escaping () -> Void)
    func presentFiltersForm(form: DynamicFormDisplayable, resultCount: Int?, onDone: @escaping (AnyFormData?) -> Void)
    /// Presents the opportunities list sort scene.
    /// - Parameters:
    ///   - sortItems: the set of sort items that should be displayed
    ///   - initialSortValue: an initial sort value that should be selected by default
    ///   - onDone: a closure to invoke when the selection has been completed.
    func presentOpportunitiesSort(sortItems: [SortItem],
                                  initialSortValue: String?,
                                  onDone: @escaping (String?) -> Void)
}

final class DefaultOpportunitiesRouter: Router<OpportunitiesViewController>, OpportunitiesRouter, DefaultActionScenePresenterRouter {
    private enum Labels {
        static let sortTitle = LocalizedString("opportunities.toolbar.sort.title",
                                                 comment: "The text to show for the sort button in client lists")
        static let sortDoneTitle = LocalizedString("opportunities.sort.done.title",
                                                     comment: "The text to show for the sort done button in client lists")
    }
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
    
    func presentOpportunitiesSort(sortItems: [SortItem], initialSortValue: String?, onDone: @escaping (String?) -> Void) {
        let scene = SelectionListScene.singleSelectionListScene(items: sortItems.map { .init(id: $0.id, title: $0.title) },
                                                                selection: initialSortValue,
                                                                title: Labels.sortTitle,
                                                                onDismiss: {  $0.dismiss(animated: true) },
                                                                doneButtonTitle: Labels.sortDoneTitle,
                                                                onDone: { controllerToDismiss, criteria in
            onDone(criteria)
            controllerToDismiss.dismiss(animated: true)
        })
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller)
    }
}
