/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct FormSchema: Codable, Equatable {

    let pages: [FormSchemaPage]

    enum CodingKeys: String, CodingKey {
        case pages = "pages"
    }

    init(pages: [FormSchemaPage]) {
        self.pages = pages
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.pages = try container.mkDecode([FormSchemaPage].self, forKey: .pages)
    }
}
