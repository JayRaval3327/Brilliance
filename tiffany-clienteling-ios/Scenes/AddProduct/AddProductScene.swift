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
    private let onDone: (_ didSave: Bool) -> Void
    init(opportunityId: String,
         onCancel: @escaping ((UIViewController) -> Void),
         onDone: @escaping (Bool) -> Void) {
        self.opportunityId = opportunityId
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
        let viewModel = AddProductViewModel(opportunityId: opportunityId, router: router, onCancel: onCancelAction) { [weak controller] result in
            controller?.dismiss(animated: true) {
                switch result {
                case .save(success: let success):
                    self.onDone(success)
                }
            }
        }
        controller.viewModel = viewModel
        
        controller.searchController = factory.createSearchController(searchResultsController: nil)
    }
}
