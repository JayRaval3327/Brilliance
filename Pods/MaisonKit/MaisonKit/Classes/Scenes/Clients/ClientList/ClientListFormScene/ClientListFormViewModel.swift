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
    @Published private(set) var canSaveForm = false

    @Published var alertContext: AlertContext?
    /// What to do when we're done creating or editing a list (either saving or cancelling)
    /// The boolean indicates whether or not the editing is finished because this list is being deleted
    private let onDone: ((Bool) -> Void)?
    private let originalListName: String
    private let sectionID: String?
    private let context: ClientListFormContext
    private let listId: String?

    var title: String {
        self.listId == nil ? Labels.createListTitle : Labels.editListTitle
    }

    var canDeleteClientList: Bool {
        return self.listId != nil
    }

    // This initializer is used when we are creating a new list, so there is no boolean needed to decide if this
    // list is being deleted or not.
    /// Creates a new `ClientListFormViewModel`
    /// - Parameter router: the router for this viewmodel. Will be used to present client search.
    /// - Parameter sectionID: the section identifier of the client list form
    /// - Parameter context: The context of the form to create
    /// - Parameter onDone: a callback for when a user is done editing or creating a list (whether that be by cancelling or saving the list)
    init(router: (any GenericFormRouter),
         sectionID: String?,
         context: ClientListFormContext,
         onDone: (() -> Void)? = nil) {
        // This initializer is used when we are creating a new list, so there is no boolean needed to decide if this
        // list is being deleted or not.
        self.onDone = onDone.map { closure in
            return { _ in closure() }
        }
        self.listId = nil
        self.originalListName = ""
        self.sectionID = sectionID
        self.context = context
        super.init(page: Self.initialPage(forContext: context),
                   data: CurrentValueSubject(AnyFormData(data: [:])),
                   rules: [:],
                   router: router)

        self.setupCustomValidationSubscriptionIfNecessary()
    }

    /// Creates a new `ClientListFormViewModel`
    /// - Parameters:
    ///   - clientListId: the ID of the client list we're editing
    ///   - listName: the name of the list we're editing
    ///   - sectionID: The section identifier of the client list form
    ///   - context: The context of the form to create
    ///   - router: the router for this viewmodel. Will be used to present client search.
    ///   - onDone: a closure for when a user is done editing or creating a list (whether that be by cancelling, saving the list, or deleting it)
    init(clientListId: String,
         listName: String,
         sectionID: String?,
         context: ClientListFormContext,
         router: (any GenericFormRouter),
         onDone: ((Bool) -> Void)? = nil) {
        self.listId = clientListId
        self.onDone = onDone
        self.originalListName = listName
        self.sectionID = sectionID
        self.context = context
        super.init(page: Self.initialPage(forContext: context),
                   data: CurrentValueSubject(AnyFormData(data: [Constants.listNameKey: listName])),
                   rules: [:],
                   router: router)

        self.setupCustomValidationSubscriptionIfNecessary()
    }

    private func setupCustomValidationSubscriptionIfNecessary() {
        switch self.context {
        case .dynamic:
            self.$isValidForm.assign(to: &self.$canSaveForm)
        case .static:
            self.setupStaticValidationSubscriptionIfNecessary()
        }
    }

    private static func initialPage(forContext context: ClientListFormContext) -> GenericForm.Page<AnyFormData> {
        switch context {
        case .static:
            return Self.staticClientListFormPage
        case .dynamic:
            return GenericForm.Page(id: UUID().uuidString, sections: [])
        }
    }

    func fetchListContentIfNecessary() {
        switch self.context {
        case .static:
            // We don't need to add any loading status for `.dynamic` because
            // the generic form already shows a default loading state
            // For `.static` we know what the structure will be of the form, so we
            // create a custom loading state that mimics the one that will show the form.
            self.page = .loading(Self.staticClientListFormPage)
            self.fetchStaticListContentIfNecessary()
        case .dynamic:
            self.page = .loading(nil)
            self.fetchDynamicForm()
        }
    }

    func didTapClose() {
        self.onDone?(false)
    }
}

// MARK: - Saving client lists
extension ClientListFormViewModel {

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
                                    sectionID: self.sectionID,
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
}

// MARK: - Deleting client lists
extension ClientListFormViewModel {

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
}

// MARK: - Static list; hardcoded fields
private extension ClientListFormViewModel {

    static var staticClientListFormPage: GenericForm.Page<AnyFormData> {
        // A list is not valid if:
        // - It doesn't have a name OR
        // - We are not in "creation mode" and the list of clients is different than the original list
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

    func setupStaticValidationSubscriptionIfNecessary() {
        // Only applies to edit mode in a static list
        if self.listId == nil {
            self.$isValidForm.assign(to: &self.$canSaveForm)
        } else {
            // Check to make sure that the list name or list of clients has changed
            // We don't put this in the validation o the field because it would cause the field
            // to show in error state if the list name hasn't changed, and that's not the behavious we want
            self.data.map { value in
                let listName: String = value[dynamicMember: Constants.listNameKey]
                let clients = Set<String>(value[dynamicMember: Constants.clientsKey])
                let isValid = !(listName == self.originalListName && clients == self.originalClients)
                return isValid
            }
            .assign(to: &self.$canSaveForm)
        }
    }

    func fetchStaticListContentIfNecessary() {
        // If we have a list ID we fetch the data for it, otherwise we're showing an empty list
        guard let listId else {
            self.page = .found(Self.staticClientListFormPage)
            return
        }

        self.store.fetchAllClientListMembers(clientListId: listId)
            .compactMap { $0.value }
            .sink { [weak self] allMembers in
                guard let self else { return }
                let clientIDs = Set(allMembers.map(\.cellProvider.clientID))
                self.originalClients = clientIDs
                self.data.value.clients = Array(clientIDs)
                self.page = .found(Self.staticClientListFormPage)
            }.store(in: &self.cancellables)
    }
}

// MARK: - Dynamic lists, loaded for a generic form
private extension ClientListFormViewModel {

    func fetchDynamicForm() {
        self.store.getDynamicClientListFormFields(listId: self.listId)
            .mapResultState { [weak self] form in
                self?.data.value = form.data
                self?.rules = form.rules
                return form.page
            }
            .assign(to: &self.$page)
    }
}
