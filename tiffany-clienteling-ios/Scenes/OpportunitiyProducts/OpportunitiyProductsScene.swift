// 
//  OpportunitiyProductsScene.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-07-18.
//

import MaisonKit

struct OpportunitiyProductsScene: Scene {
    
    private var opportunityID: String
    private let products: [ProductOpportunityDisplayable]
    private let onCancel: ((UIViewController) -> Void)
    private let onDone: ((UIViewController, Bool) -> Void)
    
    init(opportunityID: String,
         products: [ProductOpportunityDisplayable],
         onDone: @escaping (UIViewController, Bool) -> Void,
         onCancel: @escaping (UIViewController) -> Void) {
        self.opportunityID = opportunityID
        self.products = products
        self.onCancel = onCancel
        self.onDone = onDone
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
        
        let viewModel = OpportunitiyProductsViewModel(router: router,
                                                      opportunityID: opportunityID,
                                                      products: self.products,
                                                      onDone: { [weak controller] update in
            guard let controller else { return }
            onDone(controller, update)
        }, onCancel: onCancelAction)
        controller.viewModel = viewModel
    }
}
