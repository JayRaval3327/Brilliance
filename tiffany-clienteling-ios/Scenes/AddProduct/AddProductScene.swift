// 
//  AddProductScene.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-13.
//
import MaisonKit

struct AddProductScene: Scene {
    
    private let opportunityId: String
    private let performAdd: Bool
    private let onCancel: ((UIViewController) -> Void)
    private let onDone: (_ product: ProductOpportunityDisplayable?, _ update: Bool) -> Void
    init(opportunityId: String,
         performAdd: Bool,
         onCancel: @escaping ((UIViewController) -> Void),
         onDone: @escaping (_ product: ProductOpportunityDisplayable?, _ update: Bool) -> Void) {
        self.opportunityId = opportunityId
        self.performAdd = performAdd
        self.onCancel = onCancel
        self.onDone = onDone
    }

    func createViewController() -> AddProductViewController {
        return AddProductViewController()
    }

    @MainActor
    func configure(controller: AddProductViewController,
                   using factory: SceneFactory) {
        
        let onCancelAction = { [weak controller] in
            guard let controller else { return }
            onCancel(controller)
        }
        
        let router = DefaultAddProductRouter(controller: controller, factory: factory)
        let viewModel = AddProductViewModel(opportunityId: opportunityId,
                                            performAdd: self.performAdd,
                                            router: router, onCancel: onCancelAction) { [weak controller] product, update  in
            controller?.dismiss(animated: true) {
                self.onDone(product, update)
            }
        }
        controller.viewModel = viewModel
        
        controller.searchController = factory.createSearchController(searchResultsController: nil)
    }
}
