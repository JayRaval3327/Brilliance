/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct FormSchemaPage: Codable, Equatable {

    /// Disclaimer message like info or alert referring to the page content
    let pageDisclaimer: FormSchemaDisclaimer?
    /// Integer representing the page ID, can be useful for navigation
    let pageId: Int
    /// Translation key representing the form page subtitle
    let pageSubtitle: String?
    /// Translation key representing the form page title
    let pageTitle: String?
    let sections: [FormSchemaSection]
    /// Inform if a page is skippable, meaning that all the fields on this page are optional or already pre-populated.
    let skippable: Bool?

    enum CodingKeys: String, CodingKey {
        case pageDisclaimer = "pageDisclaimer"
        case pageId = "pageId"
        case pageSubtitle = "pageSubtitle"
        case pageTitle = "pageTitle"
        case sections = "sections"
        case skippable = "skippable"
    }

    init(pageDisclaimer: FormSchemaDisclaimer? = nil, pageId: Int, pageSubtitle: String? = nil, pageTitle: String? = nil, sections: [FormSchemaSection], skippable: Bool? = nil) {
        self.pageDisclaimer = pageDisclaimer
        self.pageId = pageId
        self.pageSubtitle = pageSubtitle
        self.pageTitle = pageTitle
        self.sections = sections
        self.skippable = skippable
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.pageDisclaimer = try container.mkDecodeIfPresent(FormSchemaDisclaimer.self, forKey: .pageDisclaimer)
        self.pageId = try container.mkDecode(Int.self, forKey: .pageId)
        self.pageSubtitle = try container.mkDecodeIfPresent(String.self, forKey: .pageSubtitle)
        self.pageTitle = try container.mkDecodeIfPresent(String.self, forKey: .pageTitle)
        self.sections = try container.mkDecode([FormSchemaSection].self, forKey: .sections)
        self.skippable = try container.mkDecodeIfPresent(Bool.self, forKey: .skippable)
    }
}
