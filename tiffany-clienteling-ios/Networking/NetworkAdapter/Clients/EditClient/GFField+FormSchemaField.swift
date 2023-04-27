// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import MaisonKit

extension GFField where Object == AnyFormData {
    static func buildSingleSelectionPickList(from field: FormSchemaField, picklist: TypedValuePicklist) -> GFField? {
        let options = picklist.picklistOptions?.map { item in
            return SelectionListItem(id: item.value, title: item.label)
        }
        guard let options, !options.isEmpty else { return nil }
        return GFField.bestFitSingleSelection(maxNumberOfItems: 4,
                                              title: field.title,
                                              placeHolder: field.translatedPlaceholder,
                                              items: options,
                                              validator: nil,
                                              editMode: field.isEditable ? .editable : .disabled,
                                              keyPath: \AnyFormData[dynamicMember: field.fieldId])
    }
}

extension GFField where Object == AnyFormData {
    static func buildMultiSelectionPickList(from field: FormSchemaField, picklist: TypedValueMultiPicklist) -> GFField? {
        let options = picklist.picklistOptions?.map { item in
            return SelectionListItem(id: item.value, title: item.label)
        }
        guard let options, !options.isEmpty else { return nil }
        return GFField.bestFitMultipleSelection(maxNumberOfItems: 4,
                                                title: field.title,
                                                placeHolder: field.translatedPlaceholder,
                                                items: options,
                                                validator: nil,
                                                editMode: field.isEditable ? .editable : .disabled,
                                                keyPath: \AnyFormData[dynamicMember: field.fieldId])
    }
}

extension GFField where Object == AnyFormData {
    static func buildText(from field: FormSchemaField) -> GFField {
        let keyboard: UIKeyboardType = {
            guard let type = field.fieldType else { return UIKeyboardType.default }
            switch type {
            case .email:
                return UIKeyboardType.emailAddress
            case .phone:
                return UIKeyboardType.namePhonePad
            case .url:
                return UIKeyboardType.URL
            default:
                return UIKeyboardType.default
            }
        }()
        return .text(title: field.title,
                     placeHolder: field.translatedPlaceholder,
                     validator: .array(validators: field.validation ?? [], isRequired: field.isRequired ?? false),
                     editMode: field.isEditable ? .editable : .disabled,
                     keyboardType: keyboard,
                     keyPath: \AnyFormData[dynamicMember: field.fieldId])
    }

    static func buildDate(from field: FormSchemaField) -> GFField {
        switch field.fieldType {
        case .birthdayDate:
            return .birthday(title: field.title,
                             placeHolder: field.translatedPlaceholder,
                             validator: (field.isRequired ?? false) ? .required : nil,
                             editMode: field.isEditable ? .editable : .disabled,
                             keyPath: \AnyFormData[dynamicMember: field.fieldId])
        default:
            return .date(title: field.title,
                         validator: (field.isRequired ?? false) ? .required : nil,
                         editMode: field.isEditable ? .editable : .disabled,
                         keyPath: \AnyFormData[dynamicMember: field.fieldId])
        }
    }
}
