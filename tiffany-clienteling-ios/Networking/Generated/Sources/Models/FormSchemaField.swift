/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct FormSchemaField: Codable, Equatable {

    /// ID of field
    let fieldId: String
    let fieldType: FieldType?
    /// True if the field can be updated
    let isEditable: Bool
    /// True if the field is required
    let isRequired: Bool?
    /// Translation key for field's placeholder text
    let placeholder: String?
    let validation: [FormSchemaFieldValidation]?
    let value: TypedValue?

    enum CodingKeys: String, CodingKey {
        case fieldId = "fieldId"
        case fieldType = "fieldType"
        case isEditable = "isEditable"
        case isRequired = "isRequired"
        case placeholder = "placeholder"
        case validation = "validation"
        case value = "value"
    }

    init(fieldId: String, fieldType: FieldType? = nil, isEditable: Bool, isRequired: Bool? = nil, placeholder: String? = nil, validation: [FormSchemaFieldValidation]? = nil, value: TypedValue? = nil) {
        self.fieldId = fieldId
        self.fieldType = fieldType
        self.isEditable = isEditable
        self.isRequired = isRequired
        self.placeholder = placeholder
        self.validation = validation
        self.value = value
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.fieldId = try container.mkDecode(String.self, forKey: .fieldId)
        self.fieldType = try container.mkDecodeIfPresent(FieldType.self, forKey: .fieldType)
        self.isEditable = try container.mkDecode(Bool.self, forKey: .isEditable)
        self.isRequired = try container.mkDecodeIfPresent(Bool.self, forKey: .isRequired)
        self.placeholder = try container.mkDecodeIfPresent(String.self, forKey: .placeholder)
        self.validation = try container.mkDecodeIfPresent([FormSchemaFieldValidation].self, forKey: .validation)
        self.value = try container.mkDecodeIfPresent(TypedValue.self, forKey: .value)
    }
}
