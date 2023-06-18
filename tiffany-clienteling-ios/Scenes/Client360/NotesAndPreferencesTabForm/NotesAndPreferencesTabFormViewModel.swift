// 
//  NotesAndPreferencesTabFormViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 29/05/2023.
//

import Combine
import MaisonKit
import Biodag

final class NotesAndPreferencesTabFormViewModel: GenericForm.ViewModel<AnyFormData> {
    
    @Inject private var adapter: Client360DetailsAdapter
    
    @Published private(set) var title: String?
    @Published private(set) var isSaving = false
    @Published var alertContext: AlertContext?
    
    private var deleteTask: Task<Void, Never>?
    private let recordTypeID: String
    private let preferenceID: String?
    private let clientID: String
    private let onDone: (_ didSave: Bool) -> Void
    
    private enum Labels {
        
        static let alertConfirmationDeleteButtonTitle = MKLocalizedString("client-list.form.alert.delete-confirmation.button.title",
                                                                          comment: "Title for button when deleting a client list")
        static let alertConfirmationDeleteTitle = MKLocalizedString("client-list.form.alert.delete-confirmation.title",
                                                                    comment: "Title for the alert when deleting a list")
        static let alertConfirmationDeleteMessage = MKLocalizedString("client-list.form.alert.delete-confirmation.message",
                                                                      comment: "Message for the alert when deleting a list")
        static let toastClientDeletionErrorTitleFormat = MKLocalizedString("client-list.form.toast.error.title",
                                                                           comment: "Title for the toast shown when deleting a client list fails")
    }
    
    init(router: GenericFormRouter,
         clientID: String,
         recordTypeID: String,
         preferenceID: String? = nil,
         onDone: @escaping (_ didSave: Bool) -> Void = { _ in }) {
        self.clientID = clientID
        self.preferenceID = preferenceID
        self.recordTypeID = recordTypeID
        self.onDone = onDone
        super.init(page: GenericForm.Page(id: recordTypeID, sections: []),
                   data: CurrentValueSubject(AnyFormData(data: [:])),
                   router: router)
    }
    
    @MainActor
    func fetchDynamicForm() async {
        let stream = self.adapter.fetchDynamicForm(recordTypeID: self.recordTypeID, preferenceID: self.preferenceID)
            .mapErrorToResult { .failure(ErrorDisplayable($0)) }
            .values
        self.page = .loading(nil)
        for await result in stream {
            switch result {
            case .success(let displayable):
                if let page = displayable.structure.pages.first {
                    self.page = .found(.init(id: page.id, sections: page.sections))
                    self.title = page.title
                }
                self.data.value = displayable.data
                self.rules = displayable.structure.rules
            case .failure(let error):
                self.page = .failed(error)
            }
        }
    }
    
    func didTapCancel() {
        self.onDone(false)
    }
    
    var showDelete: Bool {
        return self.preferenceID != nil
    }
    
    @MainActor
    func didTapSave() async {
        self.isSaving = true
        do {
            defer { self.isSaving = false }
            if let preferenceID {
                try await self.adapter.updatePreference(preferenceID: preferenceID,
                                                        recordTypeID: self.recordTypeID,
                                                        data: self.data.value).value
            } else {
                try await self.adapter.upsertPrefernce(clientID: self.clientID,
                                                       recordTypeID: self.recordTypeID,
                                                       data: self.data.value).value
            }
            self.onDone(true)
        } catch {
            print(error)
        }
    }
    
    func didTapDelete() {
        let secondaryButton = AlertContext.Button(
            title: Labels.alertConfirmationDeleteButtonTitle,
            style: .destructive { [weak self] in self?.deleteClientPreference() }
        )
        self.alertContext = AlertContext(
            title: Labels.alertConfirmationDeleteTitle,
            message: Labels.alertConfirmationDeleteMessage,
            secondaryButton: secondaryButton
        )
    }

    private func deleteClientPreference() {
        guard let preferenceID else { return }
        self.deleteTask = Task { @MainActor in
            do {
                try await self.adapter.deletePreference(preferenceID: preferenceID, clientID: self.clientID).value
                self.deleteTask = nil
                self.onDone(true)
            } catch {
                let title = String(format: Labels.toastClientDeletionErrorTitleFormat, error.localizedDescription)
                ToastView.show(text: title, style: .error)
            }
        }
    }
    
    deinit {
        self.deleteTask?.cancel()
    }
}
