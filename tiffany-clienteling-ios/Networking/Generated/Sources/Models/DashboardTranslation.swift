/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// Represents a translation, which is a key and eventually data attached in case the key represents a template ("Of ${counts} Clients").

struct DashboardTranslation: Codable, Equatable {

    let data: [TypedValue]?
    /// The translation key.
    let key: String

    enum CodingKeys: String, CodingKey {
        case data = "data"
        case key = "key"
    }

    init(data: [TypedValue]? = nil, key: String) {
        self.data = data
        self.key = key
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.data = try container.mkDecodeIfPresent([TypedValue].self, forKey: .data)
        self.key = try container.mkDecode(String.self, forKey: .key)
    }
}
