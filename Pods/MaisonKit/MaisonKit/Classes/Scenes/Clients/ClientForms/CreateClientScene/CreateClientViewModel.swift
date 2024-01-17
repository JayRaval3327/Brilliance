// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import Biodag
import Combine
import LocalAuthentication

final class CreateClientViewModel: SecureFormViewModel<AnyFormData> {

    private enum Labels {
        static let doneButtonTitle = MKLocalizedString("clients.create-client.navigation-bar.trailing.title",
                                                       comment: "The title for the 'I agree' button in create client")
        static let saveErrorAlertTitle = MKLocalizedString("clients.create-client.save.error.title",
                                                           comment: "Title for alert shown when creating a new client")
        // swiftlint:disable line_length
        static let saveErrorAlertMessageFormat = MKLocalizedString("clients.create-client.save.error.message",
                                                                   comment: "Message for alert shown when creating a new client. An optional placeholder has defined for taking the message from the error localized description.")
        static let validationErrorAlertMessageFormat = MKLocalizedString("clients.create-client.validation.error.message",
                                                                         comment: "Message for alert shown when validation has failed in client creation process. An optional placeholder has defined for taking the message from the error localized description.")
        static let deviceAuthReasonOnOpen = MKLocalizedString("clients.create-client.device-authentication.reason.open-create-client",
                                                              comment: "The reason to show on the passcode authentication before creating a client")
        static let deviceAuthReasonOnClose = MKLocalizedString("clients.create-client.device-authentication.reason.close-create-client",
                                                               comment: "The reason to show on the passcode authentication when closing client creation scene")
        // swiftlint:enable line_length
    }

    @Inject private var adapter: CreateClientAdapter

    private let router: CreateClientRouter
    private let onDismiss: (CreateClientResult?) -> Void
    private let formParameters: AnyFormData?

    init(router: CreateClientRouter, onDismiss: @escaping (CreateClientResult?) -> Void, formParameters: AnyFormData? = nil) {
        self.router = router
        self.onDismiss = onDismiss
        self.formParameters = formParameters
        super.init(data: AnyFormData(data: [:]),
                   doneButtonTitle: Labels.doneButtonTitle)
        self.onSubmit = self.saveClient
        self.onCloseTap = self.secureCancel
        self.onPageValidation = self.validateClient
    }

    func fetchPages() {
        self.structure = .loading(nil)
        Task {
            do {
                let publisher = self.adapter.getCreateClientFormWizard(formParameters: self.formParameters)
                    .patchUnimplemented(to: self.adapter.getCreateClientFormWizard())
                for try await result in publisher.values {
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

    private func secureCancel() {
        self.secureCancel(authenticateReason: Labels.deviceAuthReasonOnClose,
                          onSuccess: { [weak self] in
            self?.onDismiss(nil)
        })
    }

    func secureSceneOnOpen(onSuccess: @escaping () -> Void) {
        self.secureSceneOnOpen(reason: Labels.deviceAuthReasonOnOpen, onSuccess: onSuccess, onFail: { [weak self] in
            self?.onDismiss(nil)
        })
    }

    private func validateClient(_ page: GenericForm.Page<AnyFormData>, data: AnyFormData, onValidated: @MainActor @escaping (Result<Void, GenericForm.ValidationError>) -> Void) {
        Task {
            do {
                try await self.adapter.validateCreateClientPage(page: page, data: data).value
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
                guard let error else { return }
                await onValidated(.failure(error))
            }
        }
    }

    private func saveClient(client: AnyFormData) {
        self.isPageLoading = true
        Task {
            do {
                let result = try await self.adapter.createNewClient(data: client).value
                await MainActor.run {
                    self.isPageLoading = false
                    self.presentThankYouClient(result)
                }
            } catch {
                await MainActor.run {
                    self.isPageLoading = false
                    let error = ErrorDisplayable(error)
                    self.showError(title: error.localizedTitle ?? Labels.saveErrorAlertTitle,
                                   description: String(format: Labels.saveErrorAlertMessageFormat,
                                                       error.localizedDescription))
                }
            }
        }
    }

    private func presentThankYouClient(_ clientResult: CreateClientResult) {
        self.router.presentThankYouClient(clientID: clientResult.clientID) { [weak self] in
            self?.secureClose(reason: Labels.deviceAuthReasonOnClose, onSuccess: {
                self?.onDismiss(clientResult)
            })
        }
    }
}
