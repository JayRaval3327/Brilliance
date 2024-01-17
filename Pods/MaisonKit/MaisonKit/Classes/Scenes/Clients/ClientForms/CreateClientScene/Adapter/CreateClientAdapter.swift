// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import Combine

/// An adapter that handles retrieving the fields for a form that creates clients
public protocol CreateClientAdapter {

    /// Requests the data to be shown in the form to create a new client
    /// This form will be presented to the user in a wizard-like style by default.
    /// - Parameter formParameters: the data that was input as part of a DCM pre-fill-in-step. This data will exist if you have:
    ///     1. Implemented a `DCMOptionsAdapter`
    ///     2. Have enabled the `.dcmOptions` feature flag.
    ///     Otherwise it will be `nil`.
    /// - Returns: A publisher, which should ideally only create one value, holding the result of retrieving the form details.
    func getCreateClientFormWizard(formParameters: AnyFormData?) -> AnyPublisher<Result<AnyFormWizardDisplayable, ErrorDisplayable>, Error>

    /// Requests the data to be shown in the form to create a new client
    /// This form will be presented to the user in a wizard-like style by default.
    /// - Returns: A publisher, which should ideally only create one value, holding the result of retrieving the form details.
    @available(*,
               deprecated,
               renamed: "getCreateClientOptionsFormWizard(formParameters:)",
               message: "Deprecated in version 0.32.0. Use getCreateClientOptionsFormWizard(formParameters:) instead.")
    func getCreateClientFormWizard() -> AnyPublisher<Result<AnyFormWizardDisplayable, ErrorDisplayable>, Error>

    /// Requests the adapter validates the given form page with the given data.
    /// - Parameters:
    ///   - page: the page that should be validated
    ///   - data: the data in the form
    /// - Returns: A `Future` that will return the whether the validation was successful or not
    func validateCreateClientPage(page: GenericForm.Page<AnyFormData>, data: AnyFormData) -> Future<Void, GenericForm.ValidationError>

    /// Requests the adapter to create a new client by the given form data.
    /// - Parameters:
    ///   - data: the data in the form
    /// - Returns: A `Future` that will return the whether creating the new client was successful or not. successful result will return the `CreateClientResult`
    func createNewClient(data: AnyFormData) -> Future<CreateClientResult, ErrorDisplayable>

    /// Requests a set of pages that are required to be filled in before the DCM form can be requested.
    /// The data that is input into this form will then be passed back when the DCM form is requested.
    /// - Returns: A publisher that, on success, will return a set of pages in a wizard to be filled inbefore DCM.
    func getCreateClientOptionsFormWizard() -> AnyPublisher<Result<AnyFormWizardDisplayable, ErrorDisplayable>, Error>
}

public extension CreateClientAdapter {
    func getCreateClientFormWizard(formParameters: AnyFormData?) -> AnyPublisher<Result<AnyFormWizardDisplayable, ErrorDisplayable>, Error> {
        return Fail(error: NotImplementedError()).eraseToAnyPublisher()
    }

    func getCreateClientFormWizard() -> AnyPublisher<Result<AnyFormWizardDisplayable, ErrorDisplayable>, Error> {
        return Fail(error: NotImplementedError()).eraseToAnyPublisher()
    }
}
