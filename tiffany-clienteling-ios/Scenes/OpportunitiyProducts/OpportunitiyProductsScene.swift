// 
//  OpportunitiyProductsScene.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-07-18.
//

import MaisonKit

struct OpportunitiyProductsScene: Scene {
    
    private var opportunityID: String
    private let onCancel: ((UIViewController) -> Void)
    private let onDone: ((UIViewController, Bool) -> Void)
    
    init(opportunityID: String,
         onDone: @escaping ((UIViewController, Bool) -> Void) = { _ , _ in },
         onCancel: @escaping ((UIViewController) -> Void)) {
        self.opportunityID = opportunityID
        self.onDone = onDone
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
        
        let viewModel = OpportunitiyProductsViewModel(router: router, opportunityID: opportunityID, onDone: { [weak controller] update in
            guard let controller else { return }
            onDone(controller, update)
        }, onCancel: onCancelAction)
        controller.viewModel = viewModel
    }
}
