/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct CreateManualDateInteraction: Codable, Equatable {

    let clientId: String
    let date: UTCDate
    let metadata: ManualDateInteractionMetadata
    let reason: String?
    let type: ManualDateInteractionType

    enum CodingKeys: String, CodingKey {
        case clientId = "clientId"
        case date = "date"
        case metadata = "metadata"
        case reason = "reason"
        case type = "type"
    }

    init(clientId: String, date: UTCDate, metadata: ManualDateInteractionMetadata, reason: String? = nil, type: ManualDateInteractionType) {
        self.clientId = clientId
        self.date = date
        self.metadata = metadata
        self.reason = reason
        self.type = type
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.clientId = try container.mkDecode(String.self, forKey: .clientId)
        self.date = try container.mkDecode(UTCDate.self, forKey: .date)
        self.metadata = try container.mkDecode(ManualDateInteractionMetadata.self, forKey: .metadata)
        self.reason = try container.mkDecodeIfPresent(String.self, forKey: .reason)
        self.type = try container.mkDecode(ManualDateInteractionType.self, forKey: .type)
    }
}
