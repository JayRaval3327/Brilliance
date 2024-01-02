/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct CreateStandardInteraction: Codable, Equatable {

    let channel: StandardInteractionChannel
    let clientId: String
    let datetime: ISO8601DateTime
    let metadata: InteractionV3CreationMetadata
    let reason: String?
    let type: StandardInteractionType
    let outreachLanguageCode: String?

    enum CodingKeys: String, CodingKey {
        case channel = "channel"
        case clientId = "clientId"
        case datetime = "datetime"
        case metadata = "metadata"
        case reason = "reason"
        case type = "type"
        case outreachLanguageCode = "outreachLanguageCode"
    }

    init(channel: StandardInteractionChannel, clientId: String, datetime: ISO8601DateTime, metadata: InteractionV3CreationMetadata, reason: String? = nil, type: StandardInteractionType, outreachLanguageCode: String? = nil) {
        self.channel = channel
        self.clientId = clientId
        self.datetime = datetime
        self.metadata = metadata
        self.reason = reason
        self.type = type
        self.outreachLanguageCode = outreachLanguageCode
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.channel = try container.mkDecode(StandardInteractionChannel.self, forKey: .channel)
        self.clientId = try container.mkDecode(String.self, forKey: .clientId)
        self.datetime = try container.mkDecode(ISO8601DateTime.self, forKey: .datetime)
        self.metadata = try container.mkDecode(InteractionV3CreationMetadata.self, forKey: .metadata)
        self.reason = try container.mkDecodeIfPresent(String.self, forKey: .reason)
        self.type = try container.mkDecode(StandardInteractionType.self, forKey: .type)
        self.outreachLanguageCode = try container.mkDecodeIfPresent(String.self, forKey: .outreachLanguageCode)
    }
}
