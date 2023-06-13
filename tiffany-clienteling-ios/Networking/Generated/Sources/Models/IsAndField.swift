/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct IsAndField: Codable, Equatable {

    let isAnd: Bool?
    let type: String
    let value: String?

    enum CodingKeys: String, CodingKey {
        case isAnd = "IsAnd"
        case type = "type"
        case value = "value"
    }

    init(isAnd: Bool? = nil, type: String, value: String? = nil) {
        self.isAnd = isAnd
        self.type = type
        self.value = value
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.isAnd = try container.mkDecodeIfPresent(Bool.self, forKey: .isAnd)
        self.type = try container.mkDecode(String.self, forKey: .type)
        self.value = try container.mkDecodeIfPresent(String.self, forKey: .value)
    }
}
