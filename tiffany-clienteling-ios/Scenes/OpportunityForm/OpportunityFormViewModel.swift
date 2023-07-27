//
//  OpportunityFormViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-05.
//

import Combine
import Biodag
import MaisonKit

final class OpportunityFormViewModel: GenericForm.ViewModel<AnyFormData> {
    
    private let router: OpportunityFormRouter
    private var clientId: String
    private var opportunityID: String?
    private let onCancel: () -> Void
    private let onDone: (EditResult) -> Void
    
    @Published private(set) var isSaving = false
    
    @Inject private var adapter: OpportunitiesAdapter
    
    @Published var alertContext: AlertContext?
    
    private var opportunityDeleteTask: Task<Void, Never>?
    
    enum EditResult {
        case save(success: Bool, opportunityID: String)
        case delete
    }
    
    var isOpportunityEditable: Bool {
        return self.opportunityID != nil
    }
    
    private enum Labels {
        static let productSuccessText = MKLocalizedString("Product Added to opportunity", comment: "Text to show when the opportunity was created successfully")
        static let alertConfirmationDeleteButtonTitle = MKLocalizedString("opprtunity-details.alert.delete-confirmation.button.title",
                                                                          comment: "Title for button when deleting a preference")
        static let alertConfirmationDeleteTitle = MKLocalizedString("opprtunity-details.alert.delete-confirmation.title",
                                                                    comment: "Title for the alert when deleting a preference")
        static let alertConfirmationDeleteMessage = MKLocalizedString("opprtunity-details.alert.delete-confirmation.message",
                                                                      comment: "Message for the alert when deleting a preference")
        static let opportunityDeleteFailText = MKLocalizedString("opprtunity.delete.fail", comment: "Text to show when the product deletion fails")
        static let opportunityCreateFailText = MKLocalizedString("opprtunity.create.fail", comment: "Text to show when the opportunity creation fails")
    }
    
    init(router: OpportunityFormRouter,
         clientId: String,
         opportunityID: String? = nil,
         onCancel: @escaping () -> Void,
         onDone: @escaping (_ result: EditResult) -> Void = { _ in }) {
        self.router = router
        self.opportunityID = opportunityID
        self.clientId = clientId
        self.onCancel = onCancel
        self.onDone = onDone
        
        super.init(page: GenericForm.Page(id: "", sections: []), data: CurrentValueSubject(AnyFormData.init(data: [:])), router: router)
        
    }
    
    func didTapClose() {
        self.onCancel()
    }
    
    @MainActor
    func didTapSave() async {
        self.isSaving = true
        self.page = .loading(self.page.value)
        do {
            defer {
                self.isSaving = false
                self.page = .found(self.page.value!)
            }
            let opprtunityID = try await self.adapter.upsertOpportunity(clientID: self.clientId,
                                                     opportunityId: self.opportunityID,
                                                     data: self.data.value).value
            self.onDone(.save(success: true, opportunityID: opprtunityID))
        } catch {
            ToastView.show(text: Labels.opportunityCreateFailText, style: .error)
        }
    }
    
    func didTapDelete() {
        let secondaryButton = AlertContext.Button(
            title: Labels.alertConfirmationDeleteButtonTitle,
            style: .destructive { [weak self] in self?.deleteOpprtunity() }
        )
        self.alertContext = AlertContext(
            title: Labels.alertConfirmationDeleteTitle,
            message: Labels.alertConfirmationDeleteMessage,
            secondaryButton: secondaryButton
        )
    }
    
    func presentAddProductScreen() {
        self.router.presentAddProductScreen(opportunityID: opportunityID ?? "") { didSave in
            if didSave {
                ToastView.show(text: Labels.productSuccessText, style: .success)
            }
        }
    }
    
    @MainActor
    func fetchDynamicForm() async {
        let stream = self.adapter.getOpprtunityForm(clientId: self.clientId, opportunityId: self.opportunityID)
            .mapErrorToResult { .failure(ErrorDisplayable($0)) }
            .values
        self.page = .loading(nil)
        for await result in stream {
            switch result {
            case .success(let displayable):
                if let page = displayable.structure.pages.first {
                    self.page = .found(.init(id: page.id, sections: page.sections))
                }
                self.data.value = displayable.data
                self.rules = displayable.structure.rules
            case .failure(let error):
                self.page = .failed(error)
            }
        }
    }
    
    private func deleteOpprtunity() {
        guard let opportunityID else { return }
        self.opportunityDeleteTask = Task { @MainActor in
            do {
                try await self.adapter.deleteOpportunity(opportunityID: opportunityID, clientID: self.clientId).value
                self.onDone(.delete)
            } catch {
                ToastView.show(text: Labels.opportunityDeleteFailText, style: .error)
            }
            self.opportunityDeleteTask = nil
        }
    }
}
