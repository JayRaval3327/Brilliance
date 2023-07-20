/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct FormFieldBirthdayDateValue: Codable, Equatable {

    enum FormFieldBirthdayDateValueType: String, Codable, Equatable, CaseIterable {
        case birthdayDate = "birthdayDate"
    }

    let type: FormFieldBirthdayDateValueType
    /// Birthday date that matches the ISO date standard but the year is optional ("yyyy-MM-dd" or "MM-dd")
    let value: String?

    enum CodingKeys: String, CodingKey {
        case type = "type"
        case value = "value"
    }

    init(type: FormFieldBirthdayDateValueType, value: String? = nil) {
        self.type = type
        self.value = value
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.type = try container.mkDecode(FormFieldBirthdayDateValueType.self, forKey: .type)
        self.value = try container.mkDecodeIfPresent(String.self, forKey: .value)
    }
}
