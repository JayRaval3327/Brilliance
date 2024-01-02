/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct OutreachTemplates: Codable, Equatable {

    let languages: [TemplateLanguages]
    let outreachLanguageCode: String
    let reasons: [OutreachReasons]
    let templates: [OutreachTemplatesContent]

    enum CodingKeys: String, CodingKey {
        case languages = "languages"
        case outreachLanguageCode = "outreachLanguageCode"
        case reasons = "reasons"
        case templates = "templates"
    }

    init(languages: [TemplateLanguages], outreachLanguageCode: String, reasons: [OutreachReasons], templates: [OutreachTemplatesContent]) {
        self.languages = languages
        self.outreachLanguageCode = outreachLanguageCode
        self.reasons = reasons
        self.templates = templates
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.languages = try container.mkDecode([TemplateLanguages].self, forKey: .languages)
        self.outreachLanguageCode = try container.mkDecode(String.self, forKey: .outreachLanguageCode)
        self.reasons = try container.mkDecode([OutreachReasons].self, forKey: .reasons)
        self.templates = try container.mkDecode([OutreachTemplatesContent].self, forKey: .templates)
    }
}
