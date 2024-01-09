/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct ManualDateInteraction: Codable, Equatable {

    let advisorName: String
    let advisorStore: Store
    let clientId: String
    let date: UTCDate
    let id: String
    let isDeletable: Bool
    let isEditable: Bool
    let metadata: ManualDateInteractionMetadata
    let notes: String?
    let reason: String?
    let subject: String?
    /// The translation key used at the creation to display the title of the interaction
    let titleTranslationKey: String
    let type: ManualDateInteractionType

    enum CodingKeys: String, CodingKey {
        case advisorName = "advisorName"
        case advisorStore = "advisorStore"
        case clientId = "clientId"
        case date = "date"
        case id = "id"
        case isDeletable = "isDeletable"
        case isEditable = "isEditable"
        case metadata = "metadata"
        case notes = "notes"
        case reason = "reason"
        case subject = "subject"
        case titleTranslationKey = "titleTranslationKey"
        case type = "type"
    }

    init(advisorName: String, advisorStore: Store, clientId: String, date: UTCDate, id: String, isDeletable: Bool, isEditable: Bool, metadata: ManualDateInteractionMetadata, notes: String? = nil, reason: String? = nil, subject: String? = nil, titleTranslationKey: String, type: ManualDateInteractionType) {
        self.advisorName = advisorName
        self.advisorStore = advisorStore
        self.clientId = clientId
        self.date = date
        self.id = id
        self.isDeletable = isDeletable
        self.isEditable = isEditable
        self.metadata = metadata
        self.notes = notes
        self.reason = reason
        self.subject = subject
        self.titleTranslationKey = titleTranslationKey
        self.type = type
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.advisorName = try container.mkDecode(String.self, forKey: .advisorName)
        self.advisorStore = try container.mkDecode(Store.self, forKey: .advisorStore)
        self.clientId = try container.mkDecode(String.self, forKey: .clientId)
        self.date = try container.mkDecode(UTCDate.self, forKey: .date)
        self.id = try container.mkDecode(String.self, forKey: .id)
        self.isDeletable = try container.mkDecode(Bool.self, forKey: .isDeletable)
        self.isEditable = try container.mkDecode(Bool.self, forKey: .isEditable)
        self.metadata = try container.mkDecode(ManualDateInteractionMetadata.self, forKey: .metadata)
        self.notes = try container.mkDecodeIfPresent(String.self, forKey: .notes)
        self.reason = try container.mkDecodeIfPresent(String.self, forKey: .reason)
        self.subject = try container.mkDecodeIfPresent(String.self, forKey: .subject)
        self.titleTranslationKey = try container.mkDecode(String.self, forKey: .titleTranslationKey)
        self.type = try container.mkDecode(ManualDateInteractionType.self, forKey: .type)
    }
}
