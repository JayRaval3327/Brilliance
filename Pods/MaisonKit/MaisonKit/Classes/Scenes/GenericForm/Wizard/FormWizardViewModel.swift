// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import Combine

/// The parent view model for the whole wizard.
open class FormWizardViewModel<Object>: ObservableObject {

    private enum Labels {
        static var doneButtonTitle: String {
            MKLocalizedString("generic-form.wizard.navigation-bar.done",
                              comment: "The done button for the navigation bar in a form wizard")
        }

        static var validationErrorAlertTitle: String {
            MKLocalizedString("generic-form.validation.error.title",
                              comment: "Title for alert shown when a general form validation error has happened")
        }
    }

    /// The structure of the form with the pages and rules to be displayed in the wizard
    @Published public var structure: ResultState<GenericForm.Structure<Object>, ErrorDisplayable> = .waiting
    /// A published loading state in case of saving or validating the page
    @Published public var isPageLoading: Bool = false
    /// The alert context of the generic form, to present alert popups.
    @Published public var alertContext: AlertContext?
    /// The data object that would be applied into the fields
    public var data: CurrentValueSubject<Object, Never>
    /// A closure to invoke when a page needs to be validated
    /// The first parameter passed into the closure is the page that needs to be validated.
    /// The second parameter is the object that we are validating with all the data inside
    /// The third parameter is a closure to be invoked when the page has been validated with the result of the validation.
    /// The result of the validation is an array of errors, it will be empty if the form is valid.
    public var onPageValidation: ((_ page: GenericForm.Page<Object>,
                                   _ data: Object,
                                   _ onValidated: @escaping (Result<Void, GenericForm.ValidationError>) -> Void) -> Void)?

    /// A closure to invoke when the form has finished recording all user data and has been submitted.
    public var onSubmit: ((Object) -> Void)?
    /// A closure to perform for closing the modal
    public var onCloseTap: (() -> Void)?

    let doneButtonTitle: String

    /// Creates a new `FormWizardViewModel`
    /// - Parameters:
    ///   - data: The data object that would be applied into the fields
    ///   - doneButtonTitle: The title for the done button. Defaults to the translation of `generic-form.wizard.navigation-bar.done`.
    public init(data: Object,
                doneButtonTitle: String? = nil) {
        self.data = CurrentValueSubject(data)
        self.doneButtonTitle = doneButtonTitle ?? Labels.doneButtonTitle
    }

    func saveForm() {
        self.onSubmit?(self.data.value)
    }

    func validatePage(page: GenericForm.Page<Object>,
                      data: Object,
                      onValidated: @escaping (Result<Void, GenericForm.ValidationError>) -> Void) {
        if let onPageValidation {
            self.isPageLoading = true
            onPageValidation(page, data) { validationResult in
                self.isPageLoading = false
                onValidated(validationResult)
            }
        } else {
            onValidated(.success(()))
        }
    }

    /// Shows the given error in a system alert.
    /// - Parameter title: The error title
    /// - Parameter description: The error description
    open func showError(title: String, description: String) {
        self.alertContext = AlertContext(
            title: title,
            message: description,
            primaryButton: .ok()
        )
    }

    func showGeneralValidationError(error: ErrorDisplayable) {
        self.showError(title: error.localizedTitle ?? Labels.validationErrorAlertTitle,
                       description: error.localizedDescription)
    }
}
