// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKitUI
import SwiftUI
import Combine
import StylableSwiftUI

extension GenericForm.Field {
    /// Creates a generic form toggle with an interface of the default iOS toggle
    /// - Parameters:
    ///   - id: the stable identifier for the field. This is used to compare it with errors retrived when validating and showing the correct state.
    ///   - title: The field title; displayed next to the toggle
    ///   - validator: An optional validation to know whether the field is valid
    ///   - keyPath: The data object key path the field value should be taken from
    /// - Returns: a `GenericForm.Field` configured for a toggle
    static func selectClients(id: FieldID,
                              title: String,
                              validator: Validation<[String]>? = nil,
                              keyPath: WritableKeyPath<Object, [String]>) -> GenericForm.Field<Object> {
        let validationClosure = Self.buildValidationClosure(for: validator, keyPath: keyPath)
        return GenericForm.Field(id: id, validationClosure: validationClosure) { subject, _, error, onTap in
            ClientSelectionFormField(fieldID: id,
                                     subject: subject,
                                     title: title,
                                     validator: validator,
                                     error: error,
                                     onTap: onTap,
                                     keyPath: keyPath)
        }
    }
}
