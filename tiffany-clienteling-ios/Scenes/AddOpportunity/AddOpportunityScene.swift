//
//  AddOpportunityScene.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-05.
//

import MaisonKit

struct AddOpportunityScene: Scene {
    
    private let opportunityId: String
    let onDone: (_ didSave: Bool, UIViewController) -> Void
    
    init(opportunityId: String,
         onDone: @escaping (_ didSave: Bool, UIViewController) -> Void) {
        self.opportunityId = opportunityId
        self.onDone = onDone
    }
    
    func createViewController() -> AddOpportunityViewController {
        return AddOpportunityViewController()
    }
    
    func configure(controller: AddOpportunityViewController,
                   using factory: SceneFactory) {
        let router = DefaultAddOpportunitiesRouter(controller: controller, factory: factory)
        let viewModel = AddOpportunityViewModel(router: router,
                                                onDone: { [weak controller] didSave in
            guard let controller = controller else { return }
            self.onDone(didSave, controller)
        },
                                                opportunityId: self.opportunityId)
        controller.viewModel = viewModel
    }
}
