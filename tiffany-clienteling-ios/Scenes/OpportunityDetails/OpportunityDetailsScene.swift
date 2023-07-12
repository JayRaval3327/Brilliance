// 
//  OpportunityDetailsScene.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-23.
//
import MaisonKit

struct OpportunityDetailsScene: Scene {
    
    private let opportunityId: String
    private let clientId: String
    private let onDelete: (_ didDelete: Bool, _ controller: UIViewController) -> Void
    
    init(clientId : String,
         opportunityId: String,
         onDelete: @escaping (Bool, UIViewController) -> Void
    ) {
        self.opportunityId = opportunityId
        self.clientId = clientId
        self.onDelete = onDelete
    }
    
    func createViewController() -> OpportunityDetailsViewController {
        return OpportunityDetailsViewController()
    }
    
    func configure(controller: OpportunityDetailsViewController,
                   using factory: SceneFactory) {
        let router = DefaultOpportunityDetailsRouter(controller: controller, factory: factory)
        
        let viewModel = OpportunityDetailsViewModel(clientId: clientId, opportunityId: opportunityId, router: router)
        { [weak controller] result in
            guard let controller else { return }
            switch result {
            case .delete(let success):
                self.onDelete(success, controller)
            }
        }
        controller.viewModel = viewModel
    }
}
