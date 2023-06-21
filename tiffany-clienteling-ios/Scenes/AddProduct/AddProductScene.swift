// 
//  AddProductScene.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-13.
//
import MaisonKit

struct AddProductScene: Scene {
    
    private let opportunityId: String
    private let onCancel: ((UIViewController) -> Void)
    
    init(opportunityId: String,
         onCancel: @escaping ((UIViewController) -> Void)) {
        self.opportunityId = opportunityId
        self.onCancel = onCancel
    }

    func createViewController() -> AddProductViewController {
        return AddProductViewController()
    }

    func configure(controller: AddProductViewController,
                   using factory: SceneFactory) {
        
        let onCancelAction = { [weak controller] in
            guard let controller else { return }
            onCancel(controller)
        }
        
        let router = DefaultAddProductRouter(controller: controller, factory: factory)
        let viewModel = AddProductViewModel(opportunityId: opportunityId, router: router, onCancel: onCancelAction)
        controller.viewModel = viewModel
        
        controller.searchController = factory.createSearchController(searchResultsController: nil)
    }
}
