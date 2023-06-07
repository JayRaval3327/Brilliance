/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct FormFieldDateTimeValue: Codable, Equatable {

    enum FormFieldDateTimeValueType: String, Codable, Equatable, CaseIterable {
        case datetime = "datetime"
    }

    let type: FormFieldDateTimeValueType
    let value: ISO8601DateTime?

    enum CodingKeys: String, CodingKey {
        case type = "type"
        case value = "value"
    }

    init(type: FormFieldDateTimeValueType, value: ISO8601DateTime? = nil) {
        self.type = type
        self.value = value
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.type = try container.mkDecode(FormFieldDateTimeValueType.self, forKey: .type)
        self.value = try container.mkDecodeIfPresent(ISO8601DateTime.self, forKey: .value)
    }
}
