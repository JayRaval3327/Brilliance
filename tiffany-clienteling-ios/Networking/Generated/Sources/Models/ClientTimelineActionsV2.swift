/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct ClientTimelineActionsV2: Codable, Equatable {

    let actions: [ClientTimelineActionsContentV2]

    enum CodingKeys: String, CodingKey {
        case actions = "actions"
    }

    init(actions: [ClientTimelineActionsContentV2]) {
        self.actions = actions
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.actions = try container.mkDecode([ClientTimelineActionsContentV2].self, forKey: .actions)
    }
}
