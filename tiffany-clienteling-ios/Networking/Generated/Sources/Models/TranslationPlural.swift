/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct TranslationPlural: Codable, Equatable {

    let key: String
    let values: TranslationPluralValueItem

    enum CodingKeys: String, CodingKey {
        case key = "key"
        case values = "values"
    }

    init(key: String, values: TranslationPluralValueItem) {
        self.key = key
        self.values = values
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.key = try container.mkDecode(String.self, forKey: .key)
        self.values = try container.mkDecode(TranslationPluralValueItem.self, forKey: .values)
    }
}
