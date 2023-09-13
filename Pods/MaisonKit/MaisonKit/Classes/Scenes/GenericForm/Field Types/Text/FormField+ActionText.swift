// Copyright © 2023 LVMH. All rights reserved.

import Foundation

public extension GenericForm.Field {

    /// Creates generic form action field for displaying a text with an action  on tap
    /// - Parameters:
    ///   - id: The identifier for this field. This should be a unique identifier for the field in the form and usually is the field name.
    ///   - title: The field title
    ///   - actionType: The action type
    ///   - keyPath: The data object key path the field value should be taken from
    /// - Returns: a `GFField` configured for action text field
    static func actionText(id: FieldID,
                           title: String?,
                           actionType: ActionType,
                           keyPath: WritableKeyPath<Object, String>) -> GenericForm.Field<Object> {
        return GenericForm.Field(id: id, validationClosure: nil) { subject, _, _, onTap in
            ReadTextFormField(fieldID: id,
                              title: title,
                              value: subject.value[keyPath: keyPath],
                              icon: .styledImage(identifier: "icon-right")) {
                onTap(actionType)
            }
        }
    }
}
