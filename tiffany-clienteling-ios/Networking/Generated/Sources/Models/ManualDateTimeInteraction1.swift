/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct ManualDateTimeInteraction1: Codable, Equatable {

    let advisorName: String
    let advisorStore: Store
    let clientId: String
    let datetime: ISO8601DateTime
    let id: String
    let isDeletable: Bool
    let isEditable: Bool
    let metadata: ManualDateTimeInteractionMetadata
    let reason: String?
    /// The translation key used at the creation to display the title of the interaction
    let titleTranslationKey: String
    let type: ManualDateTimeInteractionType

    enum CodingKeys: String, CodingKey {
        case advisorName = "advisorName"
        case advisorStore = "advisorStore"
        case clientId = "clientId"
        case datetime = "datetime"
        case id = "id"
        case isDeletable = "isDeletable"
        case isEditable = "isEditable"
        case metadata = "metadata"
        case reason = "reason"
        case titleTranslationKey = "titleTranslationKey"
        case type = "type"
    }

    init(advisorName: String, advisorStore: Store, clientId: String, datetime: ISO8601DateTime, id: String, isDeletable: Bool, isEditable: Bool, metadata: ManualDateTimeInteractionMetadata, reason: String? = nil, titleTranslationKey: String, type: ManualDateTimeInteractionType) {
        self.advisorName = advisorName
        self.advisorStore = advisorStore
        self.clientId = clientId
        self.datetime = datetime
        self.id = id
        self.isDeletable = isDeletable
        self.isEditable = isEditable
        self.metadata = metadata
        self.reason = reason
        self.titleTranslationKey = titleTranslationKey
        self.type = type
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.advisorName = try container.mkDecode(String.self, forKey: .advisorName)
        self.advisorStore = try container.mkDecode(Store.self, forKey: .advisorStore)
        self.clientId = try container.mkDecode(String.self, forKey: .clientId)
        self.datetime = try container.mkDecode(ISO8601DateTime.self, forKey: .datetime)
        self.id = try container.mkDecode(String.self, forKey: .id)
        self.isDeletable = try container.mkDecode(Bool.self, forKey: .isDeletable)
        self.isEditable = try container.mkDecode(Bool.self, forKey: .isEditable)
        self.metadata = try container.mkDecode(ManualDateTimeInteractionMetadata.self, forKey: .metadata)
        self.reason = try container.mkDecodeIfPresent(String.self, forKey: .reason)
        self.titleTranslationKey = try container.mkDecode(String.self, forKey: .titleTranslationKey)
        self.type = try container.mkDecode(ManualDateTimeInteractionType.self, forKey: .type)
    }
}
