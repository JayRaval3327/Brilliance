/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

enum InteractionV3CreationMetadata: Codable, Equatable {
    case interactionConsultationCreationV3Metadata(InteractionConsultationCreationV3Metadata)
    case interactionOutreachCreationMetadata(InteractionOutreachCreationMetadata)
    case interactionPayByLinkCreationMetadata(InteractionPayByLinkCreationMetadata)
    case interactionProductCuratorCreationMetadata(InteractionProductCuratorCreationMetadata)
    case interactionProductShareCreationMetadata(InteractionProductShareCreationMetadata)

    enum CodingKeys: String, CodingKey {
        case context = "context"
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let discriminator = try container.decode(String.self, forKey: .context)
        switch discriminator {
            case "consultation":
                self = try .interactionConsultationCreationV3Metadata(InteractionConsultationCreationV3Metadata(from: decoder))
            case "outreachTemplate":
                self = try .interactionOutreachCreationMetadata(InteractionOutreachCreationMetadata(from: decoder))
            case "paymentLink":
                self = try .interactionPayByLinkCreationMetadata(InteractionPayByLinkCreationMetadata(from: decoder))
            case "productCurator":
                self = try .interactionProductCuratorCreationMetadata(InteractionProductCuratorCreationMetadata(from: decoder))
            case "productShare":
                self = try .interactionProductShareCreationMetadata(InteractionProductShareCreationMetadata(from: decoder))
            default:
                throw DecodingError.typeMismatch(InteractionV3CreationMetadata.self, 
                                                    DecodingError.Context(codingPath: [], debugDescription: "Could not find discriminator for item"))
            }
    }

    public func encode(to encoder: Encoder) throws {
        switch self {
            case .interactionConsultationCreationV3Metadata(let wrapped):
                try wrapped.encode(to: encoder)
            case .interactionOutreachCreationMetadata(let wrapped):
                try wrapped.encode(to: encoder)
            case .interactionPayByLinkCreationMetadata(let wrapped):
                try wrapped.encode(to: encoder)
            case .interactionProductCuratorCreationMetadata(let wrapped):
                try wrapped.encode(to: encoder)
            case .interactionProductShareCreationMetadata(let wrapped):
                try wrapped.encode(to: encoder)
        }
    }
}
