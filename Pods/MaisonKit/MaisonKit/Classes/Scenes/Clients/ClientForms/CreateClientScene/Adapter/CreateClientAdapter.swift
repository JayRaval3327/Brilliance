// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import Combine

/// An adapter that handles retrieving the fields for a form that creates clients
public protocol CreateClientAdapter {

    /// Requests the data to be shown in the form to create a new client
    /// This form will be presented to the user in a wizard-like style by default.
    /// - Returns: A publisher, which should ideally only create one value, holding the result of retrieving the form details.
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
}
