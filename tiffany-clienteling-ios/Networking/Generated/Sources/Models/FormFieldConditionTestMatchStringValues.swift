/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// Tells whether or not the target value is a part of the given values (array of strings).

struct FormFieldConditionTestMatchStringValues: Codable, Equatable {

    /// The type of the condition.
    enum FormFieldConditionTestMatchStringValuesType: String, Codable, Equatable, CaseIterable {
        case matchStrings = "matchStrings"
    }

    /// The type of the condition.
    let type: FormFieldConditionTestMatchStringValuesType
    /// The values where the target value would match at least on the values (array of strings).
    let valuesToMatch: [String]

    enum CodingKeys: String, CodingKey {
        case type = "type"
        case valuesToMatch = "valuesToMatch"
    }

    init(type: FormFieldConditionTestMatchStringValuesType, valuesToMatch: [String]) {
        self.type = type
        self.valuesToMatch = valuesToMatch
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.type = try container.mkDecode(FormFieldConditionTestMatchStringValuesType.self, forKey: .type)
        self.valuesToMatch = try container.mkDecode([String].self, forKey: .valuesToMatch)
    }
}
