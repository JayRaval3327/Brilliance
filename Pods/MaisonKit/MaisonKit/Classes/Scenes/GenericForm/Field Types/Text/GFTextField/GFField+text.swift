// Copyright © 2021 LVMH. All rights reserved.

import SwiftUI

public extension GFField {

    /// Creates generic form text field
    /// - Parameters:
    ///   - title: The field title
    ///   - placeHolder: The placeholder to show
    ///   - validator: An optional validation to know whether the field is valid
    ///   - editMode: The field edit mode
    ///   - keyboardType: The keyboard type of the field
    ///   - keyPath: The data object key path the field value should be taken from
    /// - Returns: a `GFField` configured for free-text entry
    static func text(title: String,
                     placeHolder: String = "",
                     validator: Validation<String>? = nil,
                     editMode: GFFieldEditMode = .editable,
                     keyboardType: UIKeyboardType = .default,
                     keyPath: WritableKeyPath<Object, String>) -> GFField {
        let validationClosure = Self.buildValidationClosure(for: validator, keyPath: keyPath)
        return GFField(validationClosure: validationClosure) { object, isReadOnly in
            return GFTextFieldView(value: object[dynamicMember: keyPath],
                                   config: GFFieldConfiguration(title: title,
                                                                placeholder: placeHolder,
                                                                showRequiredSymbol: validator?.showIndicator ?? false,
                                                                editMode: editMode,
                                                                isReadOnly: isReadOnly),
                                   keyboardType: keyboardType)
        }
    }
}

