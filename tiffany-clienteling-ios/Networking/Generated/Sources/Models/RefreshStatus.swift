/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct RefreshStatus: Codable, Equatable {

    let refreshed: Bool

    enum CodingKeys: String, CodingKey {
        case refreshed = "refreshed"
    }

    init(refreshed: Bool) {
        self.refreshed = refreshed
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.refreshed = try container.mkDecode(Bool.self, forKey: .refreshed)
    }
}
