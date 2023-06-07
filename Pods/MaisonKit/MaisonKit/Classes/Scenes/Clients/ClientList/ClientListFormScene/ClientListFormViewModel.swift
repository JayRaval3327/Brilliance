// Copyright © 2020 LVMH. All rights reserved.

import Foundation
import Combine
import SwiftUI
import Biodag

/// A context for the type of the client list. Client lists are one of these types.
/// This type is then used when we want to edit or create a client list and we need to decide how to
/// fetch the information for the form that creates the client list.
public enum ClientListFormContext {
    /// This is a client list that is created with a list of clients
    /// When a client list is static, the only available fields are the list of clients and the list name,
    case `static`
    /// This is a client list that is created with a set of criteria.
    /// When a cleint list is dynamic, the fields are requested from an adapter and displayed as a form.
    case dynamic
}

/// ClientListFormViewModel holds and manages the information needed to create a client list
final class ClientListFormViewModel: GenericForm.ViewModel<AnyFormData> {

    private enum Constants {
        static let listNameKey = "listName"
        static let clientsKey = "clients"
    }

    private enum Labels {
        static let createListTitle = MKLocalizedString("client-list.form.create-list.title",
                                                       comment: "Title for the form when we are creating a list")
        static let editListTitle = MKLocalizedString("client-list.form.edit-list.title",
                                                     comment: "Title for the form when we are editing a list")

        static let saveErrorAlertTitle = MKLocalizedString("client-list.form.save-list.error.title",
                                                           comment: "Title for alert shown when saving a list fails")
        static let saveErrorAlertMessageFormat = MKLocalizedString("client-list.form.save-list.error.message",
                                                                   comment: "Message for alert shown when saving a list fails")

        static let alertConfirmationDeleteButtonTitle = MKLocalizedString("client-list.form.alert.delete-confirmation.button.title",
                                                                          comment: "Title for button when deleting a client list")
        static let alertConfirmationDeleteTitle = MKLocalizedString("client-list.form.alert.delete-confirmation.title",
                                                                    comment: "Title for the alert when deleting a list")
        static let alertConfirmationDeleteMessage = MKLocalizedString("client-list.form.alert.delete-confirmation.message",
                                                                      comment: "Message for the alert when deleting a list")
        static let toastClientDeletionErrorTitleFormat = MKLocalizedString("client-list.form.toast.error.title",
                                                                           comment: "Title for the toast shown when deleting a client list fails")

        // form
        static let listNameFieldTitle = MKLocalizedString("list.form-field.list-name.title", comment: "Title for the name field in the form")
        static let listNamePlaceholder = MKLocalizedString("list.form-field.list-name.placeholder", comment: "Placeholder for title for creating a new list")
        static let selectedClientsFieldTitle = MKLocalizedString("list.form-field.selected-clients.title", comment: "Title for the selected clients field in the form")
    }

    @Inject private var store: LoadableClientListStoring
    private var cancellables = Set<AnyCancellable>()

    /// Holds the previously selected clients in case of client selection cancelation
    @Published private(set) var originalClients = Set<String>()
    /// If we must show an error alert, set the value of this
    @Published private(set) var isSavingList = false
    @Published private(set) var isValidClientListForm = false

    @Published var alertContext: AlertContext?
    /// What to do when we're done creating or editing a list (either saving or cancelling)
    /// The boolean indicates whether or not the editing is finished because this list is being deleted
    private let onDone: ((Bool) -> Void)?
    private let originalListName: String
    private let context: ClientListFormContext

    let listId: String?

    var title: String {
        self.listId == nil ? Labels.createListTitle : Labels.editListTitle
    }

    // This initializer is used when we are creating a new list, so there is no boolean needed to decide if this
    // list is being deleted or not.
    /// Creates a new `ClientListFormViewModel`
    /// - Parameter router: the router for this viewmodel. Will be used to present client search.
    /// - Parameter context: The context of the form to create
    /// - Parameter onDone: a callback for when a user is done editing or creating a list (whether that be by cancelling or saving the list)
    init(router: (any GenericFormRouter),
         context: ClientListFormContext,
         onDone: (() -> Void)? = nil) {
        // This initializer is used when we are creating a new list, so there is no boolean needed to decide if this
        // list is being deleted or not.

        self.onDone = onDone.map { closure in
            return { _ in closure() }
        }
        self.listId = nil
        self.originalListName = ""
        self.context = context
        super.init(page: GenericForm.Page(id: UUID().uuidString,
                                          sections: []),
                   data: CurrentValueSubject(AnyFormData(data: [:])),
                   rules: [:],
                   router: router)

        self.setupValidationSubscription()
    }

    /// Creates a new `ClientListFormViewModel`
    /// - Parameters:
    ///   - clientListId: the ID of the client list we're editing
    ///   - listName: the name of the list we're editing
    ///   - context: The context of the form to create
    ///   - router: the router for this viewmodel. Will be used to present client search.
    ///   - onDone: a closure for when a user is done editing or creating a list (whether that be by cancelling, saving the list, or deleting it)
    init(clientListId: String,
         listName: String,
         context: ClientListFormContext,
         router: (any GenericFormRouter),
         onDone: ((Bool) -> Void)? = nil) {
        self.listId = clientListId
        self.onDone = onDone
        self.originalListName = listName
        self.context = context
        super.init(page: GenericForm.Page(id: UUID().uuidString, sections: []),
                   data: CurrentValueSubject(AnyFormData(data: [Constants.listNameKey: listName])),
                   rules: [:],
                   router: router)
        self.setupValidationSubscription()
    }

    private func setupValidationSubscription() {
        self.data
            .removeDuplicates {
                guard self.context == .static else { return false }
                let newClientIds = Set($0.clients as [String])
                let currentClientIds = Set($1.clients as [String])
                return ($0.listName as String) == $1.listName && newClientIds == currentClientIds
            }
            .combineLatest(self.$originalClients.removeDuplicates())
            .map { [unowned self] data, originalClients in
                guard self.context == .static else {
                    return self.isValidForm
                }
                return self.validate(listName: data.listName,
                                     selectedClients: Set(data.clients),
                                     originalClients: originalClients)
            }.assign(to: &self.$isValidClientListForm)
    }

    private func fetchDynamicForm() {
        self.store.getDynamicClientListFormFields(listId: self.listId)
            .mapResultState { [weak self] form in
                self?.data.value = form.data
                self?.rules = form.rules
                return form.page
            }
            .assign(to: &self.$page)
    }

    private var staticClientListFormPage: GenericForm.Page<AnyFormData> {
        let fields: [GenericForm.Field] = [
            .text(id: Constants.listNameKey, title: Labels.listNameFieldTitle,
                  placeHolder: Labels.listNamePlaceholder,
                  validator: .required,
                  keyPath: \AnyFormData.listName),
            .selectClients(id: Constants.clientsKey,
                           title: Labels.selectedClientsFieldTitle,
                           keyPath: \AnyFormData.clients)
        ]
        return GenericForm.Page(id: "static", sections: [GenericForm.Section(fields: fields)])
    }

    // A list is not valid if:
    // - It doesn't have a name OR
    // - We are not in "creation mode" and the list of clients is different than the original list
    private func validate(listName: String, selectedClients: Set<String>, originalClients: Set<String>) -> Bool {
        if listName.trimmingCharacters(in: .whitespaces).isEmpty {
            return false
        }

        if self.listId != nil
            && selectedClients == originalClients
            && listName == self.originalListName {
            return false
        }

        return true
    }

    private func setLoadingState() {
        self.page = .loading({
            switch context {
            case .static:
                return self.staticClientListFormPage
            case .dynamic:
                return nil
            }
        }())
    }

    private func fetchStaticListContentIfNecessary() {
        guard let listId else {
            self.page = .found(self.staticClientListFormPage)
            return
        }
        self.store.fetchAllClientListMembers(clientListId: listId)
            .compactMap { $0.value }
            .sink { [weak self] allMembers in
                let clientIDs = Set(allMembers.map(\.cellProvider.clientID))
                guard let self else { return }
                self.originalClients = clientIDs
                self.data.value.clients = Array(clientIDs)
                self.page = .found(self.staticClientListFormPage)
            }.store(in: &self.cancellables)
    }

    func fetchListContentIfNecessary() {
        self.setLoadingState()
        switch context {
        case .static:
            self.fetchStaticListContentIfNecessary()
        case .dynamic:
            self.fetchDynamicForm()
        }
    }

    func saveList() {
        // TODO: Should we have two different data sources for the selected clients?
        // Because we're setting the clients in a list in a particular order, but using
        // a Set... that doesn't seem to make sense.
        let data = self.data.value

        let context: ClientListCreationContext = {
            switch self.context {
            case .static:
                return .static(listName: data.listName, listMembersIds: data.clients)
            case .dynamic:
                return .dynamic(data: data)
            }
        }()

        self.store.upsertClientList(listId: self.listId,
                                    context: context)
            .handleEvents(receiveSubscription: { [weak self] _ in
                self?.isSavingList = true
            })
            .sink(receiveCompletion: { [weak self] completion in
                self?.isSavingList = false
                switch completion {
                case .failure(let error):
                    self?.showSavingError(error)
                case .finished:
                    self?.onDone?(false)
                    let event: EventType = self?.listId == nil ? CreatedClientListEvent() : EditedClientListEvent()
                    Analytics.log(event)
                }
            }, receiveValue: { _ in }).store(in: &self.cancellables)
    }

    private func showSavingError(_ error: Error) {
        let format = Labels.saveErrorAlertMessageFormat
        self.alertContext = AlertContext(
            title: Labels.saveErrorAlertTitle,
            message: String(format: format, error.localizedDescription)
        )
    }

    func deleteClientListConfirmPopup() {
        let secondaryButton = AlertContext.Button(
            title: Labels.alertConfirmationDeleteButtonTitle,
            style: .destructive(action: { [weak self] in
                self?.deleteClientList()
            })
        )
        self.alertContext = AlertContext(
            title: Labels.alertConfirmationDeleteTitle,
            message: Labels.alertConfirmationDeleteMessage,
            secondaryButton: secondaryButton
        )
    }

    private func deleteClientList() {
        guard let listId = self.listId else { return }

        self.store.deleteClientList(listId: listId)
            .sink(receiveValue: { result in
                switch result {
                case .failure(let error):
                    // Regular alert can't work with optimistic update
                    let title = String(format: Labels.toastClientDeletionErrorTitleFormat, error.localizedDescription)
                    ToastView.show(text: title, style: .error)
                case .success:
                    Analytics.log(DeletedClientListEvent(source: .membersList))
                }
            })
            .store(in: &self.cancellables)
        self.onDone?(true)
    }

    func didTapClose() {
        self.onDone?(false)
    }
}
