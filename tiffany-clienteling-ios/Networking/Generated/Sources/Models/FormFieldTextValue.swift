/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct FormFieldTextValue: Codable, Equatable {

    enum FormFieldTextValueType: String, Codable, Equatable, CaseIterable {
        case text = "text"
    }

    enum FormFieldTextValueUiVariation: String, Codable, Equatable, CaseIterable {
        case _default = "default"
        case email = "email"
        case phone = "phone"
        case url = "url"
        case textarea = "textarea"
    }

    let type: FormFieldTextValueType
    let uiVariation: FormFieldTextValueUiVariation
    let value: String?

    enum CodingKeys: String, CodingKey {
        case type = "type"
        case uiVariation = "uiVariation"
        case value = "value"
    }

    init(type: FormFieldTextValueType, uiVariation: FormFieldTextValueUiVariation, value: String? = nil) {
        self.type = type
        self.uiVariation = uiVariation
        self.value = value
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.type = try container.mkDecode(FormFieldTextValueType.self, forKey: .type)
        self.uiVariation = try container.mkDecode(FormFieldTextValueUiVariation.self, forKey: .uiVariation)
        self.value = try container.mkDecodeIfPresent(String.self, forKey: .value)
    }
}
