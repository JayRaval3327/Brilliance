/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct TranslationItem: Codable, Equatable {

    /// Key used to retrieve the appropriate translation
    let key: String
    /// The translation related to a specific key
    let value: String

    enum CodingKeys: String, CodingKey {
        case key = "key"
        case value = "value"
    }

    init(key: String, value: String) {
        self.key = key
        self.value = value
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.key = try container.mkDecode(String.self, forKey: .key)
        self.value = try container.mkDecode(String.self, forKey: .value)
    }
}
