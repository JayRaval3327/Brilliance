//
//  OpportunityFormScene.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-05.
//

import MaisonKit

struct OpportunityFormScene: Scene {
    
    private let opportunityId: String?
    private let clientId: String?
    private let isFromClient360: Bool
    private let onDone: (_ opportunityID: String?, UIViewController) -> Void
    private let onDelete: () -> Void
    private let data: GenericFormData<AnyFormData>?
    
    init(clientId: String?,
         opportunityId: String? = nil,
         isFromClient360: Bool = false,
         data: GenericFormData<AnyFormData>? = nil,
         onDone: @escaping (_ opportunityID: String?, UIViewController) -> Void,
         onDelete: @escaping () -> Void = {}) {
        self.opportunityId = opportunityId
        self.clientId = clientId
        self.onDone = onDone
        self.onDelete = onDelete
        self.data = data
        self.isFromClient360 = isFromClient360
    }

    func createViewController() -> OpportunityFormViewController {
        return OpportunityFormViewController()
    }
    
    func configure(controller: OpportunityFormViewController,
                   using factory: SceneFactory) {
        let router = DefaultOpportunityFormRouter(controller: controller, factory: factory)
        
        let onCancelAction = { [weak controller] in
            guard let controller else { return }
            self.onDone(nil, controller)
        }
        
        let viewModel = OpportunityFormViewModel(router: router,
                                                 clientId: self.clientId,
                                                 formData: self.data,
                                                 opportunityID: self.opportunityId, 
                                                 isFromClient360: self.isFromClient360,
                                                 onCancel: onCancelAction) { [weak controller] result in
            guard let controller else { return }
            switch result {
            case .save(let opportunityID):
                self.onDone(opportunityID, controller)
            case .delete:
                controller.dismiss(animated: true) {
                    self.onDelete()
                }
            }
            
        }
        
        controller.viewModel = viewModel
    }
}
