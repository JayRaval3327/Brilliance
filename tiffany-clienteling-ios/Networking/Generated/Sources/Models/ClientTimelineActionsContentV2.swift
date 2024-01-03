/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct ClientTimelineActionsContentV2: Codable, Equatable {

    enum ClientTimelineActionsContentV2Type: String, Codable, Equatable, CaseIterable {
        case postalContact = "PostalContact"
        case storeVisit = "StoreVisit"
        case visitPickUp = "VisitPickUp"
        case clientContact = "ClientContact"
    }

    let translationKey: String
    let type: ClientTimelineActionsContentV2Type

    enum CodingKeys: String, CodingKey {
        case translationKey = "translationKey"
        case type = "type"
    }

    init(translationKey: String, type: ClientTimelineActionsContentV2Type) {
        self.translationKey = translationKey
        self.type = type
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.translationKey = try container.mkDecode(String.self, forKey: .translationKey)
        self.type = try container.mkDecode(ClientTimelineActionsContentV2Type.self, forKey: .type)
    }
}
