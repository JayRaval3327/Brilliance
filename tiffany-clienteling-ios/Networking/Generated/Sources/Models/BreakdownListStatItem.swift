/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct BreakdownListStatItem: Codable, Equatable {

    let icon: String
    let title: String

    enum CodingKeys: String, CodingKey {
        case icon = "icon"
        case title = "title"
    }

    init(icon: String, title: String) {
        self.icon = icon
        self.title = title
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.icon = try container.mkDecode(String.self, forKey: .icon)
        self.title = try container.mkDecode(String.self, forKey: .title)
    }
}
