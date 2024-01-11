/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct BaseInteraction: Codable, Equatable {

    let advisorName: String
    let advisorStore: Store
    let clientId: String
    let id: String
    let notes: String?
    let reason: String?
    let subject: String?

    enum CodingKeys: String, CodingKey {
        case advisorName = "advisorName"
        case advisorStore = "advisorStore"
        case clientId = "clientId"
        case id = "id"
        case notes = "notes"
        case reason = "reason"
        case subject = "subject"
    }

    init(advisorName: String, advisorStore: Store, clientId: String, id: String, notes: String? = nil, reason: String? = nil, subject: String? = nil) {
        self.advisorName = advisorName
        self.advisorStore = advisorStore
        self.clientId = clientId
        self.id = id
        self.notes = notes
        self.reason = reason
        self.subject = subject
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.advisorName = try container.mkDecode(String.self, forKey: .advisorName)
        self.advisorStore = try container.mkDecode(Store.self, forKey: .advisorStore)
        self.clientId = try container.mkDecode(String.self, forKey: .clientId)
        self.id = try container.mkDecode(String.self, forKey: .id)
        self.notes = try container.mkDecodeIfPresent(String.self, forKey: .notes)
        self.reason = try container.mkDecodeIfPresent(String.self, forKey: .reason)
        self.subject = try container.mkDecodeIfPresent(String.self, forKey: .subject)
    }
}
