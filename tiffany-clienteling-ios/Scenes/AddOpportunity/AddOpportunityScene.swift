//
//  AddOpportunityScene.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-05.
//

import MaisonKit

struct AddOpportunityScene: Scene {
    
    private let opportunityId: String
    private let opportunity: Opportunity?
    private let onCancel: ((UIViewController) -> Void)
    
    init(opportunityId: String,
         opportunity: Opportunity? = nil,
         onCancel: @escaping ((UIViewController) -> Void)) {
        self.opportunityId = opportunityId
        self.opportunity = opportunity
        self.onCancel = onCancel
    }
    
    func createViewController() -> AddOpportunityViewController {
        return AddOpportunityViewController()
    }
    
    func configure(controller: AddOpportunityViewController,
                   using factory: SceneFactory) {
        let router = DefaultAddOpportunitiesRouter(controller: controller, factory: factory)
        
        let onCancelAction = { [weak controller] in
            guard let controller else { return }
            onCancel(controller)
        }
        
        
        let viewModel = AddOpportunityViewModel(router: router,
                                                onCancel: onCancelAction,
                                                opportunityId: self.opportunityId,
                                                opportunity: opportunity)
        // If we have an onCancel closure, call it.
        
        controller.viewModel = viewModel
    }
}
