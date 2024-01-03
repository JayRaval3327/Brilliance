/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct FormFieldBooleanValue: Codable, Equatable {

    enum FormFieldBooleanValueType: String, Codable, Equatable, CaseIterable {
        case boolean = "boolean"
    }

    enum FormFieldBooleanValueUiVariation: String, Codable, Equatable, CaseIterable {
        case toggle = "toggle"
        case checkbox = "checkbox"
    }

    let type: FormFieldBooleanValueType
    let uiVariation: FormFieldBooleanValueUiVariation
    let value: Bool?

    enum CodingKeys: String, CodingKey {
        case type = "type"
        case uiVariation = "uiVariation"
        case value = "value"
    }

    init(type: FormFieldBooleanValueType, uiVariation: FormFieldBooleanValueUiVariation, value: Bool? = nil) {
        self.type = type
        self.uiVariation = uiVariation
        self.value = value
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.type = try container.mkDecode(FormFieldBooleanValueType.self, forKey: .type)
        self.uiVariation = try container.mkDecode(FormFieldBooleanValueUiVariation.self, forKey: .uiVariation)
        self.value = try container.mkDecodeIfPresent(Bool.self, forKey: .value)
    }
}
