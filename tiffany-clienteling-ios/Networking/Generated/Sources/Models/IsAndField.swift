/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct IsAndField: Codable, Equatable {

    let isAnd: Bool?
    let options: Options
    let type: String

    enum CodingKeys: String, CodingKey {
        case isAnd = "IsAnd"
        case options = "options"
        case type = "type"
    }

    init(isAnd: Bool? = nil, options: Options, type: String) {
        self.isAnd = isAnd
        self.options = options
        self.type = type
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.isAnd = try container.mkDecodeIfPresent(Bool.self, forKey: .isAnd)
        self.options = try container.mkDecode(Options.self, forKey: .options)
        self.type = try container.mkDecode(String.self, forKey: .type)
    }
}
