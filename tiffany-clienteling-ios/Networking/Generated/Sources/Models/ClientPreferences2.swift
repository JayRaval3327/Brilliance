/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct ClientPreferences2: Codable, Equatable {

    let tabs: [ClientPreferencesTab]

    enum CodingKeys: String, CodingKey {
        case tabs = "tabs"
    }

    init(tabs: [ClientPreferencesTab]) {
        self.tabs = tabs
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.tabs = try container.mkDecode([ClientPreferencesTab].self, forKey: .tabs)
    }
}
