// Copyright © 2023 LVMH. All rights reserved.

import Foundation

public extension GenericForm.Field {

    /// Creates generic form action field for displaying a text value that will be shown in the field alongside a copy icon.
    /// When this field is tapped, the value is added to the pasteboard
    /// - Parameters:
    ///   - id: The identifier for this field. This should be a unique identifier for the field in the form and usually is the field name.
    ///   - title: The field title
    ///   - keyPath: The data object key path the field value should be taken from
    /// - Returns: a `GFField` configured for action text field
    static func copyValue(id: FieldID,
                          title: String?,
                          keyPath: WritableKeyPath<Object, String>) -> GenericForm.Field<Object> {
        return GenericForm.Field(id: id, validationClosure: nil) { subject, _, _, _ in
            ReadTextFormField(fieldID: id,
                              title: title,
                              value: subject.value[keyPath: keyPath],
                              icon: .styledImage(identifier: "icon-copy")) {
                UIPasteboard.general.copyToPasteboard(subject.value[keyPath: keyPath], toastMessage: UIPasteboard.Labels.valueCopiedGenericString)
            }
        }
    }
}
