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
    ///   - textInputAutocapitalization: Defines how this field should capitalize the text. Defaults to `nil`.
    ///   Usually you will use `.never` for fields like email where you don't want the system to automatically capitalize the text.
    ///   - keyPath: The data object key path the field value should be taken from
    /// - Returns: a `GFField` configured for free-text entry
    static func text(id: FieldID,
                     title: String?,
                     placeHolder: String = "",
                     validator: Validation<String>? = nil,
                     keyboardType: UIKeyboardType = .default,
                     textInputAutocapitalization: TextInputAutocapitalization? = nil,
                     keyPath: WritableKeyPath<Object, String>) -> GenericForm.Field<Object> {
        let validationClosure = Self.buildValidationClosure(for: validator, keyPath: keyPath)
        return GenericForm.Field(id: id, validationClosure: validationClosure) { subject, isReadOnly, error in
            if isReadOnly {
                ReadTextFormField(title: title, value: subject.value[keyPath: keyPath])
            } else {
                TextFormField(fieldID: id,
                              subject: subject,
                              title: title,
                              validator: validator,
                              placeholder: placeHolder,
                              keyboardType: keyboardType,
                              textInputAutocapitalization: textInputAutocapitalization,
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
    ///   - textInputAutocapitalization: Defines how this field should capitalize the text. Defaults to `nil`.
    ///   Usually you will use `.never` for fields like email where you don't want the system to automatically capitalize the text.
    ///   - keyPath: The data object key path the field value should be taken from
    /// - Returns: a `GFField` configured for free-text entry
    static func textArea(id: FieldID,
                         title: String?,
                         placeHolder: String = "",
                         validator: Validation<String>? = nil,
                         keyboardType: UIKeyboardType = .default,
                         textInputAutocapitalization: TextInputAutocapitalization? = nil,
                         keyPath: WritableKeyPath<Object, String>) -> GenericForm.Field<Object> {
        let validationClosure = Self.buildValidationClosure(for: validator, keyPath: keyPath)
        return GenericForm.Field(id: id, validationClosure: validationClosure) { subject, isReadOnly, error in
            if isReadOnly {
                ReadTextFormField(title: title, value: subject.value[keyPath: keyPath])
            } else {
                TextFormField(fieldID: id,
                              subject: subject,
                              title: title,
                              validator: validator,
                              placeholder: placeHolder,
                              keyboardType: keyboardType,
                              textInputAutocapitalization: textInputAutocapitalization,
                              keyPath: keyPath,
                              isMultiline: true,
                              error: error)
            }
        }
    }
}

extension String: EmptyStateRepresentable { }
