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
    private let onDone: (_ product: ProductOpportunityDisplayable?, UIViewController) -> Void
    init(opportunityId: String,
         performAdd: Bool,
         onDone: @escaping (_ product: ProductOpportunityDisplayable?, UIViewController) -> Void) {
        self.opportunityId = opportunityId
        self.performAdd = performAdd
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
            self.onDone(nil, controller)
        }
        
        let router = DefaultAddProductRouter(controller: controller, factory: factory)
        let viewModel = AddProductViewModel(opportunityId: opportunityId,
                                            performAdd: self.performAdd,
                                            router: router,
                                            onCancel: onCancelAction) { [weak controller] product  in
            if let controller {
                self.onDone(product, controller)
            }
        }
        controller.viewModel = viewModel
        
        controller.searchController = factory.createSearchController(searchResultsController: nil)
    }
}
