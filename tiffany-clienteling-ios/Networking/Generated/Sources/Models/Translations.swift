/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct Translations: Codable, Equatable {

    let translations: [Translation]

    enum CodingKeys: String, CodingKey {
        case translations = "translations"
    }

    init(translations: [Translation]) {
        self.translations = translations
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.translations = try container.mkDecode([Translation].self, forKey: .translations)
    }
}
