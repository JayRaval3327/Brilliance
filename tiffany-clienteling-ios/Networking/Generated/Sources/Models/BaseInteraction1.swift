/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct BaseInteraction1: Codable, Equatable {

    let advisorName: String
    let advisorStore: Store
    let clientId: String
    let id: String
    let reason: String?

    enum CodingKeys: String, CodingKey {
        case advisorName = "advisorName"
        case advisorStore = "advisorStore"
        case clientId = "clientId"
        case id = "id"
        case reason = "reason"
    }

    init(advisorName: String, advisorStore: Store, clientId: String, id: String, reason: String? = nil) {
        self.advisorName = advisorName
        self.advisorStore = advisorStore
        self.clientId = clientId
        self.id = id
        self.reason = reason
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.advisorName = try container.mkDecode(String.self, forKey: .advisorName)
        self.advisorStore = try container.mkDecode(Store.self, forKey: .advisorStore)
        self.clientId = try container.mkDecode(String.self, forKey: .clientId)
        self.id = try container.mkDecode(String.self, forKey: .id)
        self.reason = try container.mkDecodeIfPresent(String.self, forKey: .reason)
    }
}
