/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

enum ManualDateTimeInteractionMetadata: Codable, Equatable {
    case interactionClientContactMetadata(InteractionClientContactMetadata)
    case interactionStoreVisitMetadata(InteractionStoreVisitMetadata)
    case interactionVisitPickUpMetadata(InteractionVisitPickUpMetadata)

    enum CodingKeys: String, CodingKey {
        case context = "context"
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let discriminator = try container.decode(String.self, forKey: .context)
        switch discriminator {
            case "clientContact":
                self = try .interactionClientContactMetadata(InteractionClientContactMetadata(from: decoder))
            case "storeVisit":
                self = try .interactionStoreVisitMetadata(InteractionStoreVisitMetadata(from: decoder))
            case "visitPickUp":
                self = try .interactionVisitPickUpMetadata(InteractionVisitPickUpMetadata(from: decoder))
            default:
                throw DecodingError.typeMismatch(ManualDateTimeInteractionMetadata.self, 
                                                    DecodingError.Context(codingPath: [], debugDescription: "Could not find discriminator for item"))
            }
    }

    public func encode(to encoder: Encoder) throws {
        switch self {
            case .interactionClientContactMetadata(let wrapped):
                try wrapped.encode(to: encoder)
            case .interactionStoreVisitMetadata(let wrapped):
                try wrapped.encode(to: encoder)
            case .interactionVisitPickUpMetadata(let wrapped):
                try wrapped.encode(to: encoder)
        }
    }
}
