/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// Disclaimer message like info or alert referring to the page content

struct FormSchemaDisclaimer: Codable, Equatable {

    /// Subtitle of the disclaimer
    let subtitleTranslationKey: String
    /// Title of the disclaimer
    let titleTranslationKey: String?

    enum CodingKeys: String, CodingKey {
        case subtitleTranslationKey = "subtitleTranslationKey"
        case titleTranslationKey = "titleTranslationKey"
    }

    init(subtitleTranslationKey: String, titleTranslationKey: String? = nil) {
        self.subtitleTranslationKey = subtitleTranslationKey
        self.titleTranslationKey = titleTranslationKey
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.subtitleTranslationKey = try container.mkDecode(String.self, forKey: .subtitleTranslationKey)
        self.titleTranslationKey = try container.mkDecodeIfPresent(String.self, forKey: .titleTranslationKey)
    }
}
