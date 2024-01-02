/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct FormFieldMultiPicklistBaseValue: Codable, Equatable {

    let value: [String]?

    enum CodingKeys: String, CodingKey {
        case value = "value"
    }

    init(value: [String]? = nil) {
        self.value = value
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.value = try container.mkDecodeIfPresent([String].self, forKey: .value)
    }
}
