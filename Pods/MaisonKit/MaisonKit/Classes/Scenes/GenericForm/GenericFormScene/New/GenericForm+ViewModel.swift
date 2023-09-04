// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import Combine
import SwiftUI

extension GenericForm {

    open class ViewModel<Object>: ObservableObject {

        // swiftlint:disable:next nesting
        private enum Labels {
            static var errorLoadingText: String {
                MKLocalizedString("generic-form.field.error.loading.title",
                                  comment: "A default error title to show when loading failed for a field in a form")
            }
        }

        /// Holds the page to be displayed on this step
        @Published public var page: ResultState<GenericForm.Page<Object>, ErrorDisplayable> = .waiting
        /// The set of rules that should apply to the fields in the form
        @Published public var rules: FieldRuleDictionary<Object> = [:]
        /// The data object that is to be applied to the fields in the page.
        public let data: CurrentValueSubject<Object, Never>
        /// The previous data value that has been received.
        /// This is stored here so we can evaluate the rules
        private(set) var previousData: Object?
        /// Whether the form should be only for read or if it's editable
        @Published public var isReadOnly: Bool

        private let router: GenericFormRouter
        private var cancellables = Set<AnyCancellable>()

        var hasValidated = false
        /// Whether the form data is valid or not. The save button should be disabled in case the form data is invalid.
        @Published public var isValidForm = false
        /// An array of errors that should be shown in the view
        @Published public var errors: [GenericForm.FieldError] = []
        /// A set of fields that are currently loading (or have been requested to be loaded)
        @Published public var loadingFields: Set<FieldID> = []
        /// Defines whether this form is loading or not. The loading state controls whether the form is editable or not.
        @Published public var isLoading: Bool = false

        /// Create a new `GenericFormViewModel` with the given sections.
        /// - Parameters:
        ///   - page: the page to display on this step
        ///   - data: The data object that is to be applied to the fields in the page
        ///   - rules: The set of rules that should apply to the fields in the form
        ///   - isReadOnly: Whether the form should be only for read or if it's editable
        ///   - router: The generic form router to present details of a specific form field
        public init(page: GenericForm.Page<Object>? = nil,
                    data: CurrentValueSubject<Object, Never>,
                    rules: FieldRuleDictionary<Object> = [:],
                    isReadOnly: Bool = false,
                    router: GenericFormRouter) {
            self.data = data
            self.router = router
            self.rules = rules
            self.page = page.map { .found($0) } ?? .waiting
            self.isReadOnly = isReadOnly

            self.setupValidationSubscription()

            self.data.receive(on: DispatchQueue.main).weakAssign(to: \.previousData, on: self).store(in: &self.cancellables)
        }

        private func setupValidationSubscription() {
            self.data.combineLatest(self.$page).map { [weak self] data, page in
                self?.hasValidated = false
                guard page.isSuccess else { return false }
                guard let page = page.value else { return false }
                let isValid = page.sections.flatMap { $0.fields }
                    .filter {
                        guard let rules = self?.rules[$0.id] else { return true }
                        let activeRule = rules.first { rule in
                            return rule.bypassesValidation && rule.condition(data, self?.previousData)
                        }
                        return activeRule == nil
                    }
                    .map { $0.validationClosure?(data) }
                    .filter { $0 == false }.isEmpty
                return isValid
            }
            .assign(to: &self.$isValidForm)
        }

        func isFieldEnabled(_ field: GenericForm.Field<Object>) -> Bool {
            // If there are no fields loading, the field should be enabled
            if self.loadingFields.isEmpty { return true }
            // If there are fields loading, only enable the loading fields
            return self.loadingFields.contains(field.id)
        }

        func isFieldLoading(_ field: GenericForm.Field<Object>) -> Bool {
            return self.loadingFields.contains(field.id)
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

        public func setLoadingError(for fieldID: FieldID) {
            let error = GenericForm.FieldError(fieldID: fieldID,
                                               variant: .error,
                                               icon: .styledImage(identifier: "icon-retry"),
                                               titleOverride: Labels.errorLoadingText,
                                               action: { self.loadingFields.insert(fieldID) })
            self.errors.append(error)
        }
    }
}

extension GenericForm.ViewModel: ActionHandlerViewModel {
    var actionHandlingRouter: ActionScenePresenterRouter { return self.router }
}
