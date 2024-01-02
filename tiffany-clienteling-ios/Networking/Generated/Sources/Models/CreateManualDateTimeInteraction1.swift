/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct CreateManualDateTimeInteraction1: Codable, Equatable {

    let advisorId: String?
    let clientId: String
    let datetime: ISO8601DateTime
    let metadata: ManualDateTimeInteractionMetadata
    let outreachLanguageCode: String?
    let reason: String
    let type: ManualDateTimeInteractionType

    enum CodingKeys: String, CodingKey {
        case advisorId = "advisorId"
        case clientId = "clientId"
        case datetime = "datetime"
        case metadata = "metadata"
        case outreachLanguageCode = "outreachLanguageCode"
        case reason = "reason"
        case type = "type"
    }

    init(advisorId: String? = nil, clientId: String, datetime: ISO8601DateTime, metadata: ManualDateTimeInteractionMetadata, outreachLanguageCode: String? = nil, reason: String, type: ManualDateTimeInteractionType) {
        self.advisorId = advisorId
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
        self.clientId = try container.mkDecode(String.self, forKey: .clientId)
        self.datetime = try container.mkDecode(ISO8601DateTime.self, forKey: .datetime)
        self.metadata = try container.mkDecode(ManualDateTimeInteractionMetadata.self, forKey: .metadata)
        self.outreachLanguageCode = try container.mkDecodeIfPresent(String.self, forKey: .outreachLanguageCode)
        self.reason = try container.mkDecode(String.self, forKey: .reason)
        self.type = try container.mkDecode(ManualDateTimeInteractionType.self, forKey: .type)
    }
}
