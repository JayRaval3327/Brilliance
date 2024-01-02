/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct FormFieldDateValue: Codable, Equatable {

    enum FormFieldDateValueType: String, Codable, Equatable, CaseIterable {
        case date = "date"
    }

    let type: FormFieldDateValueType
    let value: UTCDate?

    enum CodingKeys: String, CodingKey {
        case type = "type"
        case value = "value"
    }

    init(type: FormFieldDateValueType, value: UTCDate? = nil) {
        self.type = type
        self.value = value
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.type = try container.mkDecode(FormFieldDateValueType.self, forKey: .type)
        self.value = try container.mkDecodeIfPresent(UTCDate.self, forKey: .value)
    }
}
