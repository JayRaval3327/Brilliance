// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKitUI
import SwiftUI
import Combine

public extension GenericForm.Field {

    private enum Labels {
        static var trueValue: String { MKLocalizedString("generic-form.readonly.bool.value.true.title",
                                                         comment: "The title for true value in a boolean generic form field") }
        static var falseValue: String { MKLocalizedString("generic-form.readonly.bool.value.false.title",
                                                         comment: "The title for false value in a boolean generic form field") }
    }

    /// Creates a generic form toggle with an interface of the default iOS toggle
    /// - Parameters:
    ///   - id: the stable identifier for the field. This is used to compare it with errors retrived when validating and showing the correct state.
    ///   - title: The field title; displayed next to the toggle
    ///   - validator: An optional validation to know whether the field is valid
    ///   - keyPath: The data object key path the field value should be taken from
    /// - Returns: a `GenericForm.Field` configured for a toggle
    static func toggle(id: FieldID,
                       title: String,
                       validator: Validation<Bool>? = nil,
                       keyPath: WritableKeyPath<Object, Bool>) -> GenericForm.Field<Object> {
        let validationClosure = Self.buildValidationClosure(for: validator, keyPath: keyPath)
        return GenericForm.Field(id: id, validationClosure: validationClosure) { subject, isReadOnly, error in
            if isReadOnly {
                ReadTextFormField(title: title, value: subject.value[keyPath: keyPath] == true ? Labels.trueValue : Labels.falseValue)
            } else {
                ToggleFormField(fieldID: id,
                                subject: subject,
                                title: title,
                                validator: validator,
                                error: error,
                                keyPath: keyPath)
            }
        }
    }

    /// Creates a generic form toggle with an interface that looks like a checkbox
    /// - Parameters:
    ///   - id: the stable identifier for the field. This is used to compare it with errors retrived when validating and showing the correct state.
    ///   - title: The field title; displayed next to the checkbox
    ///   - validator: An optional validation to know whether the field is valid
    ///   - keyPath: The data object key path the field value should be taken from
    /// - Returns: a `GenericForm.Field` configured for a checkbox
    static func checkbox(id: FieldID,
                         title: String,
                         validator: Validation<Bool>? = nil,
                         keyPath: WritableKeyPath<Object, Bool>) -> GenericForm.Field<Object> {
        let validationClosure = Self.buildValidationClosure(for: validator, keyPath: keyPath)
        return GenericForm.Field(id: id, validationClosure: validationClosure) { subject, isReadOnly, error in
            if isReadOnly {
                ReadTextFormField(title: title, value: subject.value[keyPath: keyPath] == true ? Labels.trueValue : Labels.falseValue)
            } else {
                ToggleFormField(fieldID: id,
                                subject: subject,
                                title: title,
                                validator: validator,
                                error: error,
                                keyPath: keyPath)
                .formTypeToggleStyle(.checkbox)
            }
        }
    }
}

public extension Validation where T == Bool {
    static var required = Validation(closure: { return $0 }, showIndicator: true)
}

private struct ToggleFormField<Object>: View {

    private enum Labels {
        static var validationErrorMessage: String { MKLocalizedString("generic-form.toggle.validation.error.message",
                                                                      comment: "The default error message to show on a toggle form field when validation fails") }
    }

    private let fieldID: FieldID
    private let subject: CurrentValueSubject<Object, Never>
    private let title: String
    private let validator: Validation<Bool>?
    private let keyPath: WritableKeyPath<Object, Bool>

    @Binding private var error: GenericForm.FieldError?
    @State private var value: Bool = false
    @Environment(\.isEnabled) private var isEnabled

    init(fieldID: FieldID,
         subject: CurrentValueSubject<Object, Never>,
         title: String,
         validator: Validation<Bool>?,
         error: Binding<GenericForm.FieldError?>,
         keyPath: WritableKeyPath<Object, Bool>) {
        self.fieldID = fieldID
        self.subject = subject
        self.title = title
        self.validator = validator
        self._error = error
        self.keyPath = keyPath
    }

    var body: some View {
        FormField(title: nil,
                  showRequiredIndicator: self.validator?.showIndicator ?? false,
                  state: FormFieldState(error: self.error, value: self.value, isEnabled: self.isEnabled),
                  message: self.error?.message,
                  content: {
            FormTypeToggle(value: self.$value,
                           icon: nil,
                           title: self.title,
                           badge: nil,
                           subtitle: nil,
                           trailingIcon: nil)
            .padding(.horizontal, 10)
        }).onReceive(self.subject) { object in
            self.value = object[keyPath: self.keyPath]
            self.error = nil
        }.onChange(of: self.value, perform: { newValue in
            if let validator {
                let isValid = validator.closure(newValue)
                if isValid {
                    self.subject.value[keyPath: self.keyPath] = newValue
                } else {
                    self.value = newValue
                    self.error = GenericForm.FieldError(fieldID: self.fieldID,
                                                        variant: .error,
                                                        message: Labels.validationErrorMessage,
                                                        blocksNextPage: true)
                }
            } else {
                self.subject.value[keyPath: self.keyPath] = newValue
            }
        })
    }
}
