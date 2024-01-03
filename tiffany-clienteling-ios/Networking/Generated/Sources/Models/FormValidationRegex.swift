/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct FormValidationRegex: Codable, Equatable {

    enum FormValidationRegexType: String, Codable, Equatable, CaseIterable {
        case regex = "regex"
    }

    let type: FormValidationRegexType
    let value: String

    enum CodingKeys: String, CodingKey {
        case type = "type"
        case value = "value"
    }

    init(type: FormValidationRegexType, value: String) {
        self.type = type
        self.value = value
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.type = try container.mkDecode(FormValidationRegexType.self, forKey: .type)
        self.value = try container.mkDecode(String.self, forKey: .value)
    }
}
