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
    private let onCancel: ((UIViewController) -> Void)
    private let onDone: (_ didSave: Bool, _ opportunityID: String) -> Void
    private let onDelete: () -> Void
    private let data: GenericFormData<AnyFormData>?
    private let isAddingFromTimeline: Bool
    
    init(clientId: String?,
         opportunityId: String? = nil,
         data: GenericFormData<AnyFormData>? = nil,
         isAddingFromTimeline: Bool = false,
         onCancel: @escaping ((UIViewController) -> Void) = { _ in },
         onDone: @escaping (_ didSave: Bool, _ opportunityID: String) -> Void = { _, _ in },
         onDelete: @escaping () -> Void = {}) {
        self.opportunityId = opportunityId
        self.clientId = clientId
        self.onCancel = onCancel
        self.onDone = onDone
        self.onDelete = onDelete
        self.data = data
        self.isAddingFromTimeline = isAddingFromTimeline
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
                                                 isAddingFromTimeline: self.isAddingFromTimeline,
                                                 formData: self.data,
                                                 opportunityID: self.opportunityId,
                                                 onCancel: onCancelAction) { [weak controller] result in
            controller?.dismiss(animated: true) {
                switch result {
                case .save(success: let success, opportunityID: let opportunityID):
                    self.onDone(success, opportunityID)
                    if self.isAddingFromTimeline { onCancelAction() }
                case .delete:
                    self.onDelete()
                }
            }
        }
        
        controller.viewModel = viewModel
    }
}
