/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct Translation: Codable, Equatable {

    /// The lang of the current translation
    let lang: String
    let plurals: [TranslationPlural]
    let translations: [TranslationItem]

    enum CodingKeys: String, CodingKey {
        case lang = "lang"
        case plurals = "plurals"
        case translations = "translations"
    }

    init(lang: String, plurals: [TranslationPlural], translations: [TranslationItem]) {
        self.lang = lang
        self.plurals = plurals
        self.translations = translations
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.lang = try container.mkDecode(String.self, forKey: .lang)
        self.plurals = try container.mkDecode([TranslationPlural].self, forKey: .plurals)
        self.translations = try container.mkDecode([TranslationItem].self, forKey: .translations)
    }
}
