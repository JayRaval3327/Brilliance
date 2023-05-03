// Copyright © 2021 LVMH. All rights reserved.

import Combine
import SwiftUI

/// View model used to manage the logic and the interactions for each step in the wizard
open class FormWizardStepViewModel<Object>: ObservableObject {
    /// Holds the page to be displayed on this step
    @Published public var page: ResultState<GenericForm.Page<Object>, ErrorDisplayable> = .waiting
    /// The set of rules that should apply to the fields in the form
    @Published public var rules: FieldRuleDictionary<Object> = [:]
    /// The data object that is to be applied to the fields in the page.
    public var data: CurrentValueSubject<Object, Never>

    private let router: GenericFormRouter

    var hasValidated = false
    /// Whether the form data is valid or not. The save button should be disabled in case the form data is invalid.
    @Published public var isValidForm = false
    /// An array of errors that should be shown in the view
    @Published public var errors: [GenericForm.FieldError] = []

    @Published var isLoading: Bool = false

    let stylistPath: String

    /// Create a new `GenericFormViewModel` with the given sections.
    /// - Parameters:
    ///   - page: the page to display on this step
    ///   - data: The data object that is to be applied to the fields in the page
    ///   - rules: The set of rules that should apply to the fields in the form
    ///   - router: The generic form router to present details of a specific form field
    ///   - stylistPath: A stylist path to apply to the contents of the view this view model represents.
    public init(page: GenericForm.Page<Object>,
                data: CurrentValueSubject<Object, Never>,
                rules: FieldRuleDictionary<Object>,
                router: GenericFormRouter,
                stylistPath: String) {
        self.data = data
        self.router = router
        self.rules = rules
        self.page = .found(page)
        self.stylistPath = stylistPath

        self.setupValidationSubscription()
    }

    private func setupValidationSubscription() {
        self.data.map { [weak self] data in
            self?.hasValidated = false
            guard let page = self?.page.value else { return false }
            return page.sections.flatMap { $0.fields }
                .map { $0.validationClosure?(data) }
                .filter { $0 == false }.isEmpty
        }.assign(to: &self.$isValidForm)
    }

    func bindingForErrorField(fieldID: FieldID) -> Binding<GenericForm.FieldError?> {
        return Binding<GenericForm.FieldError?> {
            self.errors.first(where: { fieldID == $0.fieldID })
        } set: { newValue in
            // If we have an error in the array that is this field
            if let index = self.errors.firstIndex(where: { fieldID == $0.fieldID }) {
                if let newValue {
                    self.errors[index] = newValue
                } else {
                    self.errors.remove(at: index)
                }
            } else {
                if let newValue {
                    self.errors.append(newValue)
                }
            }
        }

    }
}

extension FormWizardStepViewModel: ActionHandlerViewModel {
    var actionHandlingRouter: ActionScenePresenterRouter { return self.router }
}
