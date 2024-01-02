/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct ClientPreferencesTab: Codable, Equatable {

    let sections: [ClientPreferencesTabSection]
    let tabDescripction: String?
    let tabName: String

    enum CodingKeys: String, CodingKey {
        case sections = "sections"
        case tabDescripction = "tabDescripction"
        case tabName = "tabName"
    }

    init(sections: [ClientPreferencesTabSection], tabDescripction: String? = nil, tabName: String) {
        self.sections = sections
        self.tabDescripction = tabDescripction
        self.tabName = tabName
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.sections = try container.mkDecode([ClientPreferencesTabSection].self, forKey: .sections)
        self.tabDescripction = try container.mkDecodeIfPresent(String.self, forKey: .tabDescripction)
        self.tabName = try container.mkDecode(String.self, forKey: .tabName)
    }
}
