/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct CreateManualDateInteraction: Codable, Equatable {

    let advisorId: String?
    let clientId: String
    let date: UTCDate
    let metadata: ManualDateInteractionMetadata
    let notes: String?
    let outreachLanguageCode: String?
    let reason: String
    let subject: String?
    let type: ManualDateInteractionType

    enum CodingKeys: String, CodingKey {
        case advisorId = "advisorId"
        case clientId = "clientId"
        case date = "date"
        case metadata = "metadata"
        case notes = "notes"
        case outreachLanguageCode = "outreachLanguageCode"
        case reason = "reason"
        case subject = "subject"
        case type = "type"
    }

    init(advisorId: String? = nil, clientId: String, date: UTCDate, metadata: ManualDateInteractionMetadata, notes: String? = nil, outreachLanguageCode: String? = nil, reason: String, subject: String? = nil, type: ManualDateInteractionType) {
        self.advisorId = advisorId
        self.clientId = clientId
        self.date = date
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
        self.clientId = try container.mkDecode(String.self, forKey: .clientId)
        self.date = try container.mkDecode(UTCDate.self, forKey: .date)
        self.metadata = try container.mkDecode(ManualDateInteractionMetadata.self, forKey: .metadata)
        self.notes = try container.mkDecodeIfPresent(String.self, forKey: .notes)
        self.outreachLanguageCode = try container.mkDecodeIfPresent(String.self, forKey: .outreachLanguageCode)
        self.reason = try container.mkDecode(String.self, forKey: .reason)
        self.subject = try container.mkDecodeIfPresent(String.self, forKey: .subject)
        self.type = try container.mkDecode(ManualDateInteractionType.self, forKey: .type)
    }
}
