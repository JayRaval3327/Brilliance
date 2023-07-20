// 
//  OpportunitiyProductsScene.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-07-18.
//

import MaisonKit

struct OpportunitiyProductsScene: Scene {
    
    private var opportunityID : String
    private let onCancel: ((UIViewController) -> Void)
    
    init(opportunityID : String,
         onCancel: @escaping ((UIViewController) -> Void)) {
        self.opportunityID = opportunityID
        self.onCancel = onCancel
    }

    func createViewController() -> OpportunitiyProductsViewController {
        return OpportunitiyProductsViewController()
    }

    func configure(controller: OpportunitiyProductsViewController,
                   using factory: SceneFactory) {
        let router = DefaultOpportunitiyProductsRouter(controller: controller, factory: factory)
        
        let onCancelAction = { [weak controller] in
            guard let controller else { return }
            onCancel(controller)
        }
        
        let viewModel = OpportunitiyProductsViewModel(router: router, opportunityID: opportunityID, onCancel: onCancelAction)
        controller.viewModel = viewModel
    }
}
