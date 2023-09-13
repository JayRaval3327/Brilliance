// Copyright © 2023 LVMH. All rights reserved.

import SwiftUI
import MaisonKitUI

public extension GenericForm.Field {
    /// Creates a generic form inline cloud multi selection field with the given items.
    /// - Parameters:
    ///   - id: the stable identifier for the field. This is used to compare it with errors retrived when validating and showing the correct state.
    ///   - title: The field title; displayed above the content.
    ///   - items: The picklist options to show when tapping on the field
    ///   - validator: An optional validation to know whether the field is valid
    ///   - keyPath: The data object key path the field value should be taken from
    /// - Returns: a `GenericForm.Field` configured for an inline cloud multi selection.
    static func multiSelectionCloudFormField(id: FieldID,
                                             title: String?,
                                             items: [SelectionListItem],
                                             validator: Validation<[SelectionListItem]>? = nil,
                                             keyPath: WritableKeyPath<Object, [SelectionListItem]>) -> GenericForm.Field<Object> {
        let validationClosure = Self.buildValidationClosure(for: validator, keyPath: keyPath)
        return GenericForm.Field(id: id, validationClosure: validationClosure) { subject, isReadOnly, error in
            if isReadOnly {
                ReadTextFormField(fieldID: id,
                                  title: title,
                                  value: subject.value[keyPath: keyPath].map { $0.title }.joined(separator: ", "))
            } else {
                MultiSelectCloudFormField(fieldID: id,
                                          title: title,
                                          subject: subject,
                                          items: items,
                                          validator: validator,
                                          keyPath: keyPath,
                                          error: error)
            }
        }
    }
}
