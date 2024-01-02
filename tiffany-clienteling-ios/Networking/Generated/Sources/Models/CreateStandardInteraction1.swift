/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct CreateStandardInteraction1: Codable, Equatable {

    let advisorId: String?
    let channel: StandardInteractionChannel
    let clientId: String
    let datetime: ISO8601DateTime
    let metadata: InteractionV3CreationMetadata
    let outreachLanguageCode: String?
    let reason: String?
    let type: StandardInteractionType

    enum CodingKeys: String, CodingKey {
        case advisorId = "advisorId"
        case channel = "channel"
        case clientId = "clientId"
        case datetime = "datetime"
        case metadata = "metadata"
        case outreachLanguageCode = "outreachLanguageCode"
        case reason = "reason"
        case type = "type"
    }

    init(advisorId: String? = nil, channel: StandardInteractionChannel, clientId: String, datetime: ISO8601DateTime, metadata: InteractionV3CreationMetadata, outreachLanguageCode: String? = nil, reason: String? = nil, type: StandardInteractionType) {
        self.advisorId = advisorId
        self.channel = channel
        self.clientId = clientId
        self.datetime = datetime
        self.metadata = metadata
        self.outreachLanguageCode = outreachLanguageCode
        self.reason = reason
        self.type = type
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.advisorId = try container.mkDecodeIfPresent(String.self, forKey: .advisorId)
        self.channel = try container.mkDecode(StandardInteractionChannel.self, forKey: .channel)
        self.clientId = try container.mkDecode(String.self, forKey: .clientId)
        self.datetime = try container.mkDecode(ISO8601DateTime.self, forKey: .datetime)
        self.metadata = try container.mkDecode(InteractionV3CreationMetadata.self, forKey: .metadata)
        self.outreachLanguageCode = try container.mkDecodeIfPresent(String.self, forKey: .outreachLanguageCode)
        self.reason = try container.mkDecodeIfPresent(String.self, forKey: .reason)
        self.type = try container.mkDecode(StandardInteractionType.self, forKey: .type)
    }
}
