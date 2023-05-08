/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct CreateManualDateTimeInteraction: Codable, Equatable {

    let clientId: String
    let datetime: ISO8601DateTime
    let metadata: ManualDateTimeInteractionMetadata
    let type: ManualDateTimeInteractionType

    enum CodingKeys: String, CodingKey {
        case clientId = "clientId"
        case datetime = "datetime"
        case metadata = "metadata"
        case type = "type"
    }

    init(clientId: String, datetime: ISO8601DateTime, metadata: ManualDateTimeInteractionMetadata, type: ManualDateTimeInteractionType) {
        self.clientId = clientId
        self.datetime = datetime
        self.metadata = metadata
        self.type = type
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.clientId = try container.mkDecode(String.self, forKey: .clientId)
        self.datetime = try container.mkDecode(ISO8601DateTime.self, forKey: .datetime)
        self.metadata = try container.mkDecode(ManualDateTimeInteractionMetadata.self, forKey: .metadata)
        self.type = try container.mkDecode(ManualDateTimeInteractionType.self, forKey: .type)
    }
}
