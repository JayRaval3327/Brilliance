/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct FormSchemaField: Codable, Equatable {

    enum FormSchemaFieldValue: Codable, Equatable {
        case formFieldBirthdayDateValue(FormFieldBirthdayDateValue)
        case formFieldBooleanValue(FormFieldBooleanValue)
        case formFieldCollapsableElementValue(FormFieldCollapsableElementValue)
        case formFieldDateTimeValue(FormFieldDateTimeValue)
        case formFieldDateValue(FormFieldDateValue)
        case formFieldDependentMultiPicklistValue(FormFieldDependentMultiPicklistValue)
        case formFieldDependentSinglePicklistValue(FormFieldDependentSinglePicklistValue)
        case formFieldMultiPicklistValue(FormFieldMultiPicklistValue)
        case formFieldSignatureValue(FormFieldSignatureValue)
        case formFieldSinglePicklistValue(FormFieldSinglePicklistValue)
        case formFieldTextValue(FormFieldTextValue)

        enum CodingKeys: String, CodingKey {
            case type = "type"
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            let discriminator = try container.decode(String.self, forKey: .type)
            switch discriminator {
                case "birthdayDate":
                    self = try .formFieldBirthdayDateValue(FormFieldBirthdayDateValue(from: decoder))
                case "boolean":
                    self = try .formFieldBooleanValue(FormFieldBooleanValue(from: decoder))
                case "collapsableElement":
                    self = try .formFieldCollapsableElementValue(FormFieldCollapsableElementValue(from: decoder))
                case "date":
                    self = try .formFieldDateValue(FormFieldDateValue(from: decoder))
                case "datetime":
                    self = try .formFieldDateValue(FormFieldDateValue(from: decoder))
                case "dependentMultiPicklist":
                    self = try .formFieldDependentMultiPicklistValue(FormFieldDependentMultiPicklistValue(from: decoder))
                case "dependentSinglePicklist":
                    self = try .formFieldDependentSinglePicklistValue(FormFieldDependentSinglePicklistValue(from: decoder))
                case "multiPicklist":
                    self = try .formFieldMultiPicklistValue(FormFieldMultiPicklistValue(from: decoder))
                case "signature":
                    self = try .formFieldSignatureValue(FormFieldSignatureValue(from: decoder))
                case "singlePicklist":
                    self = try .formFieldSinglePicklistValue(FormFieldSinglePicklistValue(from: decoder))
                case "text":
                    self = try .formFieldTextValue(FormFieldTextValue(from: decoder))
                default:
                    throw DecodingError.typeMismatch(FormSchemaFieldValue.self, 
                                                        DecodingError.Context(codingPath: [], debugDescription: "Could not find discriminator for item"))
                }
        }

        public func encode(to encoder: Encoder) throws {
            switch self {
                case .formFieldBirthdayDateValue(let wrapped):
                    try wrapped.encode(to: encoder)
                case .formFieldBooleanValue(let wrapped):
                    try wrapped.encode(to: encoder)
                case .formFieldCollapsableElementValue(let wrapped):
                    try wrapped.encode(to: encoder)
                case .formFieldDateTimeValue(let wrapped):
                    try wrapped.encode(to: encoder)
                case .formFieldDateValue(let wrapped):
                    try wrapped.encode(to: encoder)
                case .formFieldDependentMultiPicklistValue(let wrapped):
                    try wrapped.encode(to: encoder)
                case .formFieldDependentSinglePicklistValue(let wrapped):
                    try wrapped.encode(to: encoder)
                case .formFieldMultiPicklistValue(let wrapped):
                    try wrapped.encode(to: encoder)
                case .formFieldSignatureValue(let wrapped):
                    try wrapped.encode(to: encoder)
                case .formFieldSinglePicklistValue(let wrapped):
                    try wrapped.encode(to: encoder)
                case .formFieldTextValue(let wrapped):
                    try wrapped.encode(to: encoder)
            }
        }
    }

    /// ID of field
    let fieldId: String
    /// True if the field can be updated
    let isEditable: Bool
    /// True if the field is required
    let isRequired: Bool
    /// Translation key for field's placeholder text
    let placeholder: String?
    let rules: [FormFieldRule]?
    let transform: FormFieldTransform?
    let translationKey: String?
    let validation: [FormSchemaFieldValidation]?
    let value: FormSchemaFieldValue

    enum CodingKeys: String, CodingKey {
        case fieldId = "fieldId"
        case isEditable = "isEditable"
        case isRequired = "isRequired"
        case placeholder = "placeholder"
        case rules = "rules"
        case transform = "transform"
        case translationKey = "translationKey"
        case validation = "validation"
        case value = "value"
    }

    init(fieldId: String, isEditable: Bool, isRequired: Bool, placeholder: String? = nil, rules: [FormFieldRule]? = nil, transform: FormFieldTransform? = nil, translationKey: String? = nil, validation: [FormSchemaFieldValidation]? = nil, value: FormSchemaFieldValue) {
        self.fieldId = fieldId
        self.isEditable = isEditable
        self.isRequired = isRequired
        self.placeholder = placeholder
        self.rules = rules
        self.transform = transform
        self.translationKey = translationKey
        self.validation = validation
        self.value = value
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.fieldId = try container.mkDecode(String.self, forKey: .fieldId)
        self.isEditable = try container.mkDecode(Bool.self, forKey: .isEditable)
        self.isRequired = try container.mkDecode(Bool.self, forKey: .isRequired)
        self.placeholder = try container.mkDecodeIfPresent(String.self, forKey: .placeholder)
        self.rules = try container.mkDecodeIfPresent([FormFieldRule].self, forKey: .rules)
        self.transform = try container.mkDecodeIfPresent(FormFieldTransform.self, forKey: .transform)
        self.translationKey = try container.mkDecodeIfPresent(String.self, forKey: .translationKey)
        self.validation = try container.mkDecodeIfPresent([FormSchemaFieldValidation].self, forKey: .validation)
        self.value = try container.mkDecode(FormSchemaFieldValue.self, forKey: .value)
    }
}
