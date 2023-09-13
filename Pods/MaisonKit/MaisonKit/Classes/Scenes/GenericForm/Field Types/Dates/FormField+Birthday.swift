// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import MaisonKitUI

public extension GenericForm.Field {

    /// Creates generic form birthday field. The birthday picker support only the Gregorian calendar.
    /// - Parameters:
    ///   - id:
    ///   - title: The field title
    ///   - placeholder: The placeholder to show
    ///   - validator: An optional validation to know whether the filed is valid
    ///   - keyPath: The data object key path the field value should be taken from
    /// - Returns: a `GFField` configured for display and editing of a birthday field.
    static func birthday(id: FieldID,
                         title: String?,
                         placeholder: String? = nil,
                         validator: Validation<Birthday?>? = nil,
                         keyPath: WritableKeyPath<Object, Birthday?>) -> GenericForm.Field<Object> {
        let validationClosure = Self.buildValidationClosure(for: validator, keyPath: keyPath)
        return GenericForm.Field(id: id, validationClosure: validationClosure) { subject, isReadOnly, error in
            if isReadOnly {
                ReadTextFormField(fieldID: id, title: title, value: subject.value[keyPath: keyPath]?.toString())
            } else {
                BirthdayFormField(fieldID: id,
                                  subject: subject,
                                  title: title,
                                  placeholder: placeholder,
                                  validator: validator,
                                  keyPath: keyPath,
                                  error: error)
            }
        }
    }
}
