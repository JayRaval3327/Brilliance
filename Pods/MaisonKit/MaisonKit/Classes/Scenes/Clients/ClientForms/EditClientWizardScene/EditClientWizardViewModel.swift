//  Copyright © 2022 LVMH. All rights reserved.

import Combine
import Biodag
import LocalAuthentication

final class EditClientWizardViewModel: SecureFormViewModel<AnyFormData> {

    private enum Labels {
        static let nextButtonTitle = MKLocalizedString("clients.edit-client.navigation-bar.trailing.next",
                                                       comment: "The title of the save button when editing a client's profile")
        static let saveErrorAlertTitle = MKLocalizedString("clients.edit-client.save.error.title",
                                                           comment: "Title for alert shown when editing a client")
        // swiftlint:disable line_length
        static let saveErrorAlertMessageFormat = MKLocalizedString("clients.edit-client.save.error.message",
                                                                   comment: "Message for alert shown when editing a client. An optional placeholder has defined for taking the message from the error localized description.")
        static let validationErrorAlertMessageFormat = MKLocalizedString("clients.edit-client.validation.error.message",
                                                                         comment: "Message for alert shown when validation has failed in edit client process. An optional placeholder has defined for taking the message from the error localized description.")
        // swiftlint:enable line_length
        static let deviceAuthReasonOnOpen = MKLocalizedString("clients.edit-client.device-authentication.reason.open-edit-client",
                                                              comment: "The reason to show on the passcode authentication before editing a client")
        static let deviceAuthReasonOnClose = MKLocalizedString("clients.edit-client.device-authentication.reason.close-edit-client",
                                                               comment: "The reason to show on the passcode authentication when closing edit client scene")
    }

    @Inject private var adapter: EditClientAdapter

    private let router: DefaultEditClientWizardRouter
    private let clientID: String
    // Called when the user taps the cancel button
    private let onCancel: () -> Void
    // Called after the user successfully updates the client
    private let onSuccess: () -> Void
    private var authenticationContext = LAContext()

    init(clientID: String,
         router: DefaultEditClientWizardRouter,
         onCancel: @escaping () -> Void,
         onSuccess: @escaping () -> Void) {
        self.router = router
        self.clientID = clientID
        self.onCancel = onCancel
        self.onSuccess = onSuccess
        super.init(data: AnyFormData(data: [:]), doneButtonTitle: Labels.nextButtonTitle)

        self.onSubmit = self.didTapNext
        self.onCloseTap = self.secureCancel
        self.onPageValidation = self.validateClient
    }

    func didTapCancel() {
        self.onCancel()
    }

    private func secureCancel() {
        self.secureCancel(authenticateReason: Labels.deviceAuthReasonOnClose,
                          onSuccess: { [weak self] in
            self?.onCancel()
        })
    }

    func secureSceneOnOpen(onSuccess: @escaping () -> Void) {
        self.secureSceneOnOpen(reason: Labels.deviceAuthReasonOnOpen, onSuccess: onSuccess, onFail: { [weak self] in
            self?.onCancel()
        })
    }

    func fetchPages() {
        self.structure = .loading(nil)
        Task {
            do {
                for try await result in self.adapter.getEditClientFormWizard(clientID: self.clientID).values {
                    await MainActor.run {
                        switch result {
                        case .failure(let error):
                            self.structure = .failed(ErrorDisplayable(error))
                        case .success(let clientForm):
                            self.structure = .found(clientForm.structure)
                            self.data = CurrentValueSubject(clientForm.data)
                        }
                    }
                }
            } catch {
                await MainActor.run {
                    self.structure = .failed(ErrorDisplayable(error))
                }
            }
        }
    }

    func didTapNext(data: AnyFormData) {
        self.router.presentConfirmation(clientID: self.clientID, data: data, onSuccess: { [weak self] in
            self?.secureClose(reason: Labels.deviceAuthReasonOnClose, onSuccess: {
                self?.onSuccess()
            })
        })
    }

    private func validateClient(_ page: GenericForm.Page<AnyFormData>, data: AnyFormData, onValidated: @MainActor @escaping (Result<Void, GenericForm.ValidationError>) -> Void) {
        Task {
            do {
                try await self.adapter.validateEditClientPage(clientID: self.clientID, page: page, data: data).value
                await onValidated(.success(()))
            } catch {
                let error: GenericForm.ValidationError? = {
                    switch error as? GenericForm.ValidationError {
                    case .fields(let error):
                        return .fields(error)
                    case .general(let error):
                        let errorDisplayable = ErrorDisplayable(localizedDescription: String(format: Labels.validationErrorAlertMessageFormat,
                                                                                             error.localizedDescription),
                                                                localizedTitle: error.localizedTitle)
                        return .general(errorDisplayable)
                    case .none:
                        return nil
                    }
                }()
                guard let error = error else { return }
                await onValidated(.failure(error))
            }
        }
    }
}
