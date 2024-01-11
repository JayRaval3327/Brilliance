/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct StandardInteraction: Codable, Equatable {

    let advisorName: String
    let advisorStore: Store
    let channel: StandardInteractionChannel
    let clientId: String
    let datetime: ISO8601DateTime
    let id: String
    let metadata: InteractionV3Metadata
    let notes: String?
    let reason: String?
    let shouldValidate: Bool
    let subject: String?
    let type: StandardInteractionType

    enum CodingKeys: String, CodingKey {
        case advisorName = "advisorName"
        case advisorStore = "advisorStore"
        case channel = "channel"
        case clientId = "clientId"
        case datetime = "datetime"
        case id = "id"
        case metadata = "metadata"
        case notes = "notes"
        case reason = "reason"
        case shouldValidate = "shouldValidate"
        case subject = "subject"
        case type = "type"
    }

    init(advisorName: String, advisorStore: Store, channel: StandardInteractionChannel, clientId: String, datetime: ISO8601DateTime, id: String, metadata: InteractionV3Metadata, notes: String? = nil, reason: String? = nil, shouldValidate: Bool, subject: String? = nil, type: StandardInteractionType) {
        self.advisorName = advisorName
        self.advisorStore = advisorStore
        self.channel = channel
        self.clientId = clientId
        self.datetime = datetime
        self.id = id
        self.metadata = metadata
        self.notes = notes
        self.reason = reason
        self.shouldValidate = shouldValidate
        self.subject = subject
        self.type = type
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.advisorName = try container.mkDecode(String.self, forKey: .advisorName)
        self.advisorStore = try container.mkDecode(Store.self, forKey: .advisorStore)
        self.channel = try container.mkDecode(StandardInteractionChannel.self, forKey: .channel)
        self.clientId = try container.mkDecode(String.self, forKey: .clientId)
        self.datetime = try container.mkDecode(ISO8601DateTime.self, forKey: .datetime)
        self.id = try container.mkDecode(String.self, forKey: .id)
        self.metadata = try container.mkDecode(InteractionV3Metadata.self, forKey: .metadata)
        self.notes = try container.mkDecodeIfPresent(String.self, forKey: .notes)
        self.reason = try container.mkDecodeIfPresent(String.self, forKey: .reason)
        self.shouldValidate = try container.mkDecode(Bool.self, forKey: .shouldValidate)
        self.subject = try container.mkDecodeIfPresent(String.self, forKey: .subject)
        self.type = try container.mkDecode(StandardInteractionType.self, forKey: .type)
    }
}
