//
//  OpportunityFormViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-05.
//

import Combine
import Biodag
import MaisonKit

struct GenericFormData<Object> {
    let page: GenericForm.Page<Object>
    let data: Object
    let rules: FieldRuleDictionary<Object>
}

final class OpportunityFormViewModel: GenericForm.ViewModel<AnyFormData> {
    
    private let router: OpportunityFormRouter
    private var clientId: String?
    private var opportunityID: String?
    private let onCancel: () -> Void
    private let onDone: (EditResult) -> Void
    private let genericFormData: GenericFormData<AnyFormData>?
    private let isFromClient360: Bool

    @Published private(set) var isSaving = false
    
    @Inject private var adapter: OpportunitiesAdapter
    
    @Published var alertContext: AlertContext?
    
    private var opportunityDeleteTask: Task<Void, Never>?
    
    enum EditResult {
        case save(opportunityID: String)
        case delete
    }
    
    var isOpportunityEditable: Bool {
        return self.opportunityID != nil
    }
    
    private enum Labels {
        static let alertConfirmationDeleteButtonTitle = MKLocalizedString("opprtunity-details.alert.delete-confirmation.button.title",
                                                                          comment: "Title for button when deleting a opportunity")
        static let alertConfirmationDeleteTitle = MKLocalizedString("opprtunity-details.alert.delete-confirmation.title",
                                                                    comment: "Title for the alert when deleting an opportunity")
        static let alertConfirmationDeleteMessage = MKLocalizedString("opprtunity-details.alert.delete-confirmation.message",
                                                                      comment: "Message for the alert when deleting an opportunity")
        static let opportunityDeleteFailText = MKLocalizedString("opprtunity.delete.fail", 
                                                                 comment: "Text to show when the product deletion fails")
        static let opportunityCreateFailText = MKLocalizedString("opprtunity.create.fail", 
                                                                 comment: "Text to show when the opportunity creation fails")
    }
    
    init(router: OpportunityFormRouter,
         clientId: String?,
         formData: GenericFormData<AnyFormData>?,
         opportunityID: String? = nil,
         isFromClient360: Bool,
         onCancel: @escaping () -> Void,
         onDone: @escaping (_ result: EditResult) -> Void = { _ in }) {
        self.router = router
        self.opportunityID = opportunityID
        self.clientId = clientId
        self.onCancel = onCancel
        self.onDone = onDone
        self.isFromClient360 = isFromClient360
        self.genericFormData = formData
        super.init(page: GenericForm.Page(id: "", sections: []), data: CurrentValueSubject(AnyFormData.init(data: [:])), router: router)
    }
    
    func didTapClose() {
        self.onCancel()
    }
    
    private var isCreating: Bool { self.opportunityID == nil }
    
    private var opportunityClientID: String? {
        let client = self.data.value.clientName as MaisonKit.SelectedClient?
        return self.clientId ?? client?.id
    }
    
    @MainActor
    func didTapSave() async {
        self.isSaving = true
        self.page = .loading(self.page.value)
        guard let clientID = self.opportunityClientID else { return }
        do {
            defer {
                self.isSaving = false
                self.page = .found(self.page.value!)
            }
            let opprtunityID = try await self.adapter.upsertOpportunity(for: clientID,
                                                                        withOpportunityID: self.opportunityID,
                                                                        data: self.data.value).value
            if self.isCreating {
                self.router.presentAddProductScreen(opportunityId: opprtunityID) { [weak self] _ in
                    guard let self else { return }
                    self.save(opportunityID: opprtunityID)
                }
            } else {
                self.save(opportunityID: opprtunityID)
            }
        } catch {
            ToastView.show(text: Labels.opportunityCreateFailText, style: .error)
        }
    }
    
    func logViewAnalytics() {
        Analytics.log(OpportunitiyFormViewedEvent())
    }
    
    func save(opportunityID: String) {
        self.adapter.updateOpportunities(for: self.clientId)
        self.onDone(.save(opportunityID: opportunityID))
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
    
    @MainActor
    func fetchDynamicForm() async {
        let stream = self.adapter.getOpportunityEditForm(withOpportunityID: self.opportunityID, fromClient360: self.isFromClient360)
            .handleEvents(receiveSubscription: { [weak self] _ in
                self?.page = .loading(nil)
            })
            .mapErrorToResult { .failure(ErrorDisplayable($0)) }
            .values
//        if let genericFormData {
//            self.page = .found(genericFormData.page)
//            self.data.value = genericFormData.data
//            self.rules = genericFormData.rules
//            return
//        }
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
                try await self.adapter.deleteOpportunity(for: opportunityID, withClientID: self.opportunityClientID).value
                self.adapter.updateOpportunities(for: self.clientId)
                self.onDone(.delete)
            } catch {
                ToastView.show(text: Labels.opportunityDeleteFailText, style: .error)
            }
            self.opportunityDeleteTask = nil
        }
    }
}
