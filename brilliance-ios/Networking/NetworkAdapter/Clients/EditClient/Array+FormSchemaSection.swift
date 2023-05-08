// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import MaisonKit

extension Array where Element == GFField<AnyFormData> {
    static func create(from: FormSchemaSection) -> [GFField<AnyFormData>] {
        let fields: [GFField<AnyFormData>] = from.fields
            .compactMap { field -> GFField<AnyFormData>? in
            guard let value = field.value else { return nil }
            switch value {
            case .typedValueBoolean:
                return GFField.toggle(title: field.title,
                                      editMode: field.isEditable ? .editable : .disabled,
                                      keyPath: \AnyFormData[dynamicMember: field.fieldId])
            case .typedValueCurrency:
                return nil // Not supported
            case .typedValueDate:
                return GFField.buildDate(from: field)
            case .typedValueDatetime:
                return nil // Not supported
            case .typedValueMultiPicklist(let multipicklist):
                return GFField.buildMultiSelectionPickList(from: field, picklist: multipicklist)
            case .typedValueMultiText:
                return GFField.textArea(title: field.title,
                                        placeHolder: field.translatedPlaceholder,
                                        validator: .array(validators: field.validation ?? [], isRequired: field.isRequired ?? false),
                                        editMode: field.isEditable ? .editable : .disabled,
                                        keyPath: \AnyFormData[dynamicMember: field.fieldId])
            case .typedValueNumber:
                return GFField.text(title: field.title,
                                    placeHolder: field.translatedPlaceholder,
                                    validator: .array(validators: field.validation ?? [], isRequired: field.isRequired ?? false),
                                    editMode: field.isEditable ? .editable : .disabled,
                                    keyboardType: .numberPad,
                                    keyPath: \AnyFormData[dynamicMember: field.fieldId])
            case .typedValuePicklist(let picklist):
                return GFField.buildSingleSelectionPickList(from: field, picklist: picklist)
            case .typedValueText:
                return GFField.buildText(from: field)
            }
        }
        return fields
    }
}
