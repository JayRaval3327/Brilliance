// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import MaisonKitUI
import Combine

public extension GenericForm.Field {

    /// Creates a new `GenericForm.Field` for a user signature.
    /// - Parameters:
    ///   - id: The stable identifier for this field.
    ///   - validator: A validator for the signature. Use `.required` if you need this field to be required.
    ///   - keyPath: The keypath to assign the data from the signature to.
    /// - Returns: A new `GenericForm.Field` that will display a signature component.
    static func signature(id: FieldID,
                          validator: Validation<Data?>? = nil,
                          keyPath: WritableKeyPath<Object, Data?>) -> GenericForm.Field<Object> {
        let validationClosure = Self.buildValidationClosure(for: validator, keyPath: keyPath)
        return GenericForm.Field(id: id, validationClosure: validationClosure) { subject, isReadOnly, error in
            return SignatureFormField(fieldID: id,
                                      subject: subject,
                                      keyPath: keyPath,
                                      validator: validator,
                                      error: error)
            .disabled(isReadOnly)
        }
    }
}

public extension Validation where T == Data? {
    static var required = Validation(closure: { return $0 != nil }, showIndicator: true)
}
