/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct CreateStandardInteraction: Codable, Equatable {

    let advisorId: String?
    let channel: StandardInteractionChannel
    let clientId: String
    let datetime: ISO8601DateTime
    let metadata: InteractionV3CreationMetadata
    let notes: String?
    let outreachLanguageCode: String?
    let reason: String?
    let subject: String?
    let type: StandardInteractionType

    enum CodingKeys: String, CodingKey {
        case advisorId = "advisorId"
        case channel = "channel"
        case clientId = "clientId"
        case datetime = "datetime"
        case metadata = "metadata"
        case notes = "notes"
        case outreachLanguageCode = "outreachLanguageCode"
        case reason = "reason"
        case subject = "subject"
        case type = "type"
    }

    init(advisorId: String? = nil, channel: StandardInteractionChannel, clientId: String, datetime: ISO8601DateTime, metadata: InteractionV3CreationMetadata, notes: String? = nil, outreachLanguageCode: String? = nil, reason: String? = nil, subject: String? = nil, type: StandardInteractionType) {
        self.advisorId = advisorId
        self.channel = channel
        self.clientId = clientId
        self.datetime = datetime
        self.metadata = metadata
        self.notes = notes
        self.outreachLanguageCode = outreachLanguageCode
        self.reason = reason
        self.subject = subject
        self.type = type
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.advisorId = try container.mkDecodeIfPresent(String.self, forKey: .advisorId)
        self.channel = try container.mkDecode(StandardInteractionChannel.self, forKey: .channel)
        self.clientId = try container.mkDecode(String.self, forKey: .clientId)
        self.datetime = try container.mkDecode(ISO8601DateTime.self, forKey: .datetime)
        self.metadata = try container.mkDecode(InteractionV3CreationMetadata.self, forKey: .metadata)
        self.notes = try container.mkDecodeIfPresent(String.self, forKey: .notes)
        self.outreachLanguageCode = try container.mkDecodeIfPresent(String.self, forKey: .outreachLanguageCode)
        self.reason = try container.mkDecodeIfPresent(String.self, forKey: .reason)
        self.subject = try container.mkDecodeIfPresent(String.self, forKey: .subject)
        self.type = try container.mkDecode(StandardInteractionType.self, forKey: .type)
    }
}
