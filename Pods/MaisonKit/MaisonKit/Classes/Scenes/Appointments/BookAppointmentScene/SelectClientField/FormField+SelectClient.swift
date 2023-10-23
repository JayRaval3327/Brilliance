// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKitUI
import SwiftUI
import Combine
import StylableSwiftUI

public extension GenericForm.Field {

    /// Creates a generic form field that opens a client search controller and is being used to select a client that retrieves `SelectedClient` object.
    /// - Parameters:
    ///   - id: the stable identifier for the field. This is used to compare it with errors retrived when validating and showing the correct state.
    ///   - title: The field title
    ///   - placeholder: The placeholder to show
    ///   - validator: An optional validation to know whether the field is valid
    ///   - keyPath: The data object key path the field value should be taken from
    /// - Returns: a `GenericForm.Field` configured for a client selection field
    static func selectClient(id: FieldID,
                             title: String,
                             placeholder: String? = nil,
                             validator: Validation<SelectedClient?>? = nil,
                             keyPath: WritableKeyPath<Object, SelectedClient?>) -> GenericForm.Field<Object> {
        let validationClosure = Self.buildValidationClosure(for: validator, keyPath: keyPath)
        return GenericForm.Field(id: id, validationClosure: validationClosure) { subject, isReadOnly, error, onTap in
            if isReadOnly {
                ReadTextFormField(fieldID: id, title: title, value: subject.value[keyPath: keyPath]?.name ?? "")
            } else {
                SelectClientFormField(fieldID: id,
                                      subject: subject,
                                      title: title,
                                      placeholder: placeholder,
                                      validator: validator,
                                      error: error,
                                      onTap: onTap,
                                      keyPath: keyPath)
            }
        }
    }
}

public extension Validation where T == SelectedClient? {
    /// SelectedClient field required validation
    static let required = Validation(closure: { $0 != nil }, showIndicator: true)
}

public extension AnyFormData {
    subscript(dynamicMember member: String) -> SelectedClient? {
        get { self.data[member] as? SelectedClient }
        set { self.updateValue(newValue, forKey: member) }
    }
}
