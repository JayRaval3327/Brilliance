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
    private var savingTask: Task<Void, Never>?
    private var fetchTask: Task<Void, Never>?
    private let recordTypeID: String
    private let preferenceID: String?
    private let clientID: String
    private let onDone: (EditResult) -> Void
    
    enum EditResult {
        case save(success: Bool)
        case delete
    }
    
    private enum Labels {
        static let alertConfirmationDeleteButtonTitle = MKLocalizedString("client360.notes-and-preferences.form.alert.delete-confirmation.button.title",
                                                                          comment: "Title for button when deleting a preference")
        static let alertConfirmationDeleteTitle = MKLocalizedString("client360.notes-and-preferences.form.alert.delete-confirmation.title",
                                                                    comment: "Title for the alert when deleting a preference")
        static let alertConfirmationDeleteMessage = MKLocalizedString("client360.notes-and-preferences.form.alert.delete-confirmation.message",
                                                                      comment: "Message for the alert when deleting a preference")
        static let toastPreferenceDeletionErrorTitleFormat = MKLocalizedString("client360.notes-and-preferences.form.delete.toast.error.title",
                                                                               comment: "Title for the toast shown when deleting a preference fails")
        static let toastPreferenceSavingErrorTitle = MKLocalizedString("client360.notes-and-preferences.form.save.toast.error.title",
                                                                       comment: "Title for the toast shown when saving a preference fails")
    }
    
    init(router: GenericFormRouter,
         clientID: String,
         recordTypeID: String,
         preferenceID: String? = nil,
         onDone: @escaping (_ result: EditResult) -> Void = { _ in }) {
        self.clientID = clientID
        self.preferenceID = preferenceID
        self.recordTypeID = recordTypeID
        self.onDone = onDone
        super.init(page: GenericForm.Page(id: recordTypeID, sections: []),
                   data: CurrentValueSubject(AnyFormData(data: [:])),
                   router: router)
    }
    
    func fetchItems() {
        self.fetchTask = Task {
            await self.fetchDynamicForm()
        }
    }
    
    @MainActor
    private func fetchDynamicForm() async {
        self.page = .loading(nil)
        let publisher = self.adapter.fetchDynamicForm(recordTypeID: self.recordTypeID, preferenceID: self.preferenceID)
            .mapErrorToResult { .failure(ErrorDisplayable($0)) }
        guard let result = try? await publisher.getAsync() else { return }
        switch result {
        case .success(let displayable):
            if let page = displayable.structure.pages.first {
                self.page = .found(GenericForm.Page(id: page.id, sections: page.sections))
                self.title = page.title
            }
            self.data.value = displayable.data
            self.rules = displayable.structure.rules
        case .failure(let error):
            self.page = .failed(error)
        }
    }
    
    func logViewAnalytics() {
        Analytics.log(NotesAndPreferencesTabViewedEvent())
    }
    
    func didTapCancel() {
        self.onDone(.save(success: false))
    }
    
    var showDelete: Bool {
        return self.preferenceID != nil
    }
    
    func didTapSave() {
        self.savingTask = Task { @MainActor in
            self.isSaving = true
            self.page = .loading(self.page.value)
            do {
                defer {
                    self.isSaving = false
                    if let value = self.page.value {
                        self.page = .found(value)
                    }
                }
                try await self.adapter.upsertPrefernce(preferenceID: self.preferenceID,
                                                       recordTypeID: self.recordTypeID,
                                                       clientID: self.clientID,
                                                       data: self.stripDataFromHiddenFields()).value
                self.onDone(.save(success: true))
            } catch let error as ErrorDisplayable {
                ToastView.show(text: error.localizedTitle ?? Labels.toastPreferenceSavingErrorTitle, style: .error)
            } catch {
                ToastView.show(text: Labels.toastPreferenceSavingErrorTitle, style: .error)
            }
        }
    }
    
    private func stripDataFromHiddenFields() -> AnyFormData {
        var modified = self.data.value
        guard let fields = self.page.value?.sections.first?.fields else { return modified }
        for field in fields {
            if let item = modified[dynamicMember: field.id] as SelectionListItem?, item.id.isEmpty {
                modified.updateValue(String?.none, forKey: field.id)
                continue
            }
            guard let rules = self.rules[field.id] else { continue }
            for rule in rules {
                if rule.condition(self.data.value, nil), rule.bypassesValidation {
                    modified.updateValue(String?.none, forKey: field.id)
                }
            }
        }
        return modified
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
                self.onDone(.delete)
            } catch {
                let title = String(format: Labels.toastPreferenceDeletionErrorTitleFormat, error.localizedDescription)
                ToastView.show(text: title, style: .error)
            }
        }
    }
    
    func viewWillDisappear() {
        self.deleteTask?.cancel()
        self.savingTask?.cancel()
        self.fetchTask?.cancel()
    }
}
