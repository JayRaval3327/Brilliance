//
//  OpportunityFormScene.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-05.
//

import MaisonKit

struct OpportunityFormScene: Scene {
    
    private let opportunityId: String?
    private let clientId: String
    private let onCancel: ((UIViewController) -> Void)
    private let onDone: (_ didSave: Bool, _ opportunityID: String) -> Void
    
    init(clientId: String,
         opportunityId: String? = nil,
         onCancel: @escaping ((UIViewController) -> Void),
         onDone: @escaping (_ didSave: Bool, _ opportunityID: String) -> Void) {
        self.opportunityId = opportunityId
        self.clientId = clientId
        self.onCancel = onCancel
        self.onDone = onDone
    }
    
    func createViewController() -> OpportunityFormViewController {
        return OpportunityFormViewController()
    }
    
    func configure(controller: OpportunityFormViewController,
                   using factory: SceneFactory) {
        let router = DefaultOpportunityFormRouter(controller: controller, factory: factory)
        
        let onCancelAction = { [weak controller] in
            guard let controller else { return }
            onCancel(controller)
        }
        
        
        let viewModel = OpportunityFormViewModel(router: router,
                                                 clientId: self.clientId,
                                                 opportunityID: self.opportunityId,
                                                 onCancel: onCancelAction){ [weak controller] result in
            controller?.dismiss(animated: true) {
                switch result {
                case .save(success: let success, opportunityID: let opportunityID):
                    self.onDone(success, opportunityID)
                case .delete:
                    break
                }
            }
        }
        
        controller.viewModel = viewModel
    }
}
