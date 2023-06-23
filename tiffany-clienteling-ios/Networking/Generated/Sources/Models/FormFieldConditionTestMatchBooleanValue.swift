/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// Tells whether or not the target value match the given value (single boolean value).

struct FormFieldConditionTestMatchBooleanValue: Codable, Equatable {

    /// The type of the condition.
    enum FormFieldConditionTestMatchBooleanValueType: String, Codable, Equatable, CaseIterable {
        case matchBoolean = "matchBoolean"
    }

    /// The type of the condition.
    let type: FormFieldConditionTestMatchBooleanValueType
    /// The value to match
    let valueToMatch: Bool

    enum CodingKeys: String, CodingKey {
        case type = "type"
        case valueToMatch = "valueToMatch"
    }

    init(type: FormFieldConditionTestMatchBooleanValueType, valueToMatch: Bool) {
        self.type = type
        self.valueToMatch = valueToMatch
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.type = try container.mkDecode(FormFieldConditionTestMatchBooleanValueType.self, forKey: .type)
        self.valueToMatch = try container.mkDecode(Bool.self, forKey: .valueToMatch)
    }
}
