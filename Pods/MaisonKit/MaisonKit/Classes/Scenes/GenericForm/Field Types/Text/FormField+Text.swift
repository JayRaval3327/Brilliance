// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKitUI
import SwiftUI
import Combine

public extension GenericForm.Field {

    /// Creates generic form text field with an ID
    /// - Parameters:
    ///   - id: The identifier for this field. This should be a unique identifier for the field in the form and usually is the field name.
    ///     The ID is used to be able to match errors after validation.
    ///   - title: The field title
    ///   - placeHolder: The placeholder to show
    ///   - validator: An optional validation to know whether the field is valid
    ///   - keyboardType: The keyboard type of the field
    ///   - shouldEnableAutocorrect: whether or not auto-correct should be enabled. Sometimes you would want to disable auto-correction based on the type of field (e.g. email).
    ///   - textInputAutocapitalization: Defines how this field should capitalize the text. Defaults to `nil`.
    ///   Usually you will use `.never` for fields like email where you don't want the system to automatically capitalize the text.
    ///   - keyPath: The data object key path the field value should be taken from
    /// - Returns: a `GFField` configured for free-text entry
    static func text(id: FieldID,
                     title: String?,
                     placeHolder: String = "",
                     validator: Validation<String>? = nil,
                     keyboardType: UIKeyboardType = .default,
                     shouldEnableAutocorrect: Bool = true,
                     textInputAutocapitalization: TextInputAutocapitalization? = nil,
                     keyPath: WritableKeyPath<Object, String>) -> GenericForm.Field<Object> {
        let validationClosure = Self.buildValidationClosure(for: validator, keyPath: keyPath)
        return GenericForm.Field(id: id, validationClosure: validationClosure) { subject, isReadOnly, error in
            if isReadOnly {
                ReadTextFormField(fieldID: id, title: title, value: subject.value[keyPath: keyPath])
            } else {
                TextFormField(fieldID: id,
                              subject: subject,
                              title: title,
                              validator: validator,
                              placeholder: placeHolder,
                              keyboardType: keyboardType,
                              textInputAutocapitalization: textInputAutocapitalization,
                              shouldEnableAutocorrect: shouldEnableAutocorrect,
                              keyPath: keyPath,
                              isMultiline: false,
                              error: error)
            }
        }
    }

    /// Creates generic form text area with an ID
    /// - Parameters:
    ///   - id: The identifier for this field. This should be a unique identifier for the field in the form and usually is the field name.
    ///   The ID is used to be able to match errors after validation.
    ///   - title: The field title
    ///   - placeHolder: The placeholder to show
    ///   - validator: An optional validation to know whether the field is valid
    ///   - keyboardType: The keyboard type of the field
    ///   - shouldEnableAutocorrect: whether or not auto-correct should be enabled. Sometimes you would want to disable auto-correction based on the type of field (e.g. email).
    ///   - textInputAutocapitalization: Defines how this field should capitalize the text. Defaults to `nil`.
    ///   Usually you will use `.never` for fields like email where you don't want the system to automatically capitalize the text.
    ///   - keyPath: The data object key path the field value should be taken from
    /// - Returns: a `GFField` configured for free-text entry
    static func textArea(id: FieldID,
                         title: String?,
                         placeHolder: String = "",
                         validator: Validation<String>? = nil,
                         keyboardType: UIKeyboardType = .default,
                         shouldEnableAutocorrect: Bool = true,
                         textInputAutocapitalization: TextInputAutocapitalization? = nil,
                         keyPath: WritableKeyPath<Object, String>) -> GenericForm.Field<Object> {
        let validationClosure = Self.buildValidationClosure(for: validator, keyPath: keyPath)
        return GenericForm.Field(id: id, validationClosure: validationClosure) { subject, isReadOnly, error in
            if isReadOnly {
                ReadTextFormField(fieldID: id, title: title, value: subject.value[keyPath: keyPath])
                    .accessibilityIdentifier(id)
            } else {
                TextFormField(fieldID: id,
                              subject: subject,
                              title: title,
                              validator: validator,
                              placeholder: placeHolder,
                              keyboardType: keyboardType,
                              textInputAutocapitalization: textInputAutocapitalization,
                              shouldEnableAutocorrect: shouldEnableAutocorrect,
                              keyPath: keyPath,
                              isMultiline: true,
                              error: error)
                    .accessibilityIdentifier(id)
            }
        }
    }

    /// Creates generic form text area with an ID
    /// - Parameters:
    ///   - id: The identifier for this field. This should be a unique identifier for the field in the form and usually is the field name.
    ///   The ID is used to be able to match errors after validation.
    ///   - title: The field title
    ///   - placeHolder: The placeholder to show
    ///   - required: Whether the field value could be empty or not.
    ///   - maximumCharacters: Optional. Limit the length of the text in this field by this value.
    ///   - keyboardType: The keyboard type of the field
    ///   - shouldEnableAutocorrect: whether or not auto-correct should be enabled. Sometimes you would want to disable auto-correction based on the type of field (e.g. email).
    ///   - textInputAutocapitalization: Defines how this field should capitalize the text. Defaults to `nil`.
    ///   Usually you will use `.never` for fields like email where you don't want the system to automatically capitalize the text.
    ///   - keyPath: The data object key path the field value should be taken from
    /// - Returns: a `GenericForm.Field` configured for free-text entry
    static func textArea(id: FieldID,
                         title: String?,
                         placeHolder: String = "",
                         required: Bool = false,
                         maximumCharacters: Int?,
                         keyboardType: UIKeyboardType = .default,
                         shouldEnableAutocorrect: Bool = true,
                         textInputAutocapitalization: TextInputAutocapitalization? = nil,
                         keyPath: WritableKeyPath<Object, String>) -> GenericForm.Field<Object> {
        let validator: Validation<String>? = {
            if let maximumCharacters {
                return .maximumCharacters(maximumCharacters, required: required)
            } else if required {
                return .required
            } else {
                return nil
            }
        }()
        let validationClosure = Self.buildValidationClosure(for: validator, keyPath: keyPath)
        return GenericForm.Field(id: id, validationClosure: validationClosure) { subject, isReadOnly, error in
            if isReadOnly {
                ReadTextFormField(fieldID: id, title: title, value: subject.value[keyPath: keyPath])
            } else {
                TextFormField(fieldID: id,
                              subject: subject,
                              title: title,
                              validator: validator,
                              placeholder: placeHolder,
                              keyboardType: keyboardType,
                              textInputAutocapitalization: textInputAutocapitalization,
                              shouldEnableAutocorrect: shouldEnableAutocorrect,
                              maximumCharacters: maximumCharacters,
                              keyPath: keyPath,
                              isMultiline: true,
                              error: error)
            }
        }
    }
}

extension String: EmptyStateRepresentable { }

public extension Validation where T == String {
    /// Text field required validation
    static let required = Validation(closure: { text in return !text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty },
                                     showIndicator: true)

    /// Text field minimum characters validation. Use this to create a validation rule that requires `numberOfCharacters` to consider a value valid.
    /// - Parameter numberOfCharacters: the number of characters to use as a minimum for considering a value valid.
    /// - Returns: a `Validation` object configured with the minimum number of characters validation
    static func minimumCharacters(_ numberOfCharacters: Int) -> Validation<String> {
        return Validation(closure: { string in return string.count >= numberOfCharacters },
                          showIndicator: true)
    }

    /// Text field maximum characters validation. Use this to create a validation rule that requires `numberOfCharacters` to consider a value valid.
    /// - Parameter numberOfCharacters: the number of characters to use as a maximum for considering a value valid.
    /// - Parameter required: whether the value could be empty or not.
    /// - Returns: a `Validation` object configured with the maximum number of characters validation
    static func maximumCharacters(_ numberOfCharacters: Int, required: Bool) -> Validation<String> {
        return Validation(closure: { string in return string.isEmpty ? !required : string.count <= numberOfCharacters },
                          showIndicator: required)
    }
}
