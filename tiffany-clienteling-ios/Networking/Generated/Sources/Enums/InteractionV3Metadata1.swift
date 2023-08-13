/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

enum InteractionV3Metadata1: Codable, Equatable {
    case interactionConsultationMetadata(InteractionConsultationMetadata)
    case interactionOutreachMetadata(InteractionOutreachMetadata)
    case interactionPayByLinkMetadata(InteractionPayByLinkMetadata)
    case interactionProductCuratorMetadata(InteractionProductCuratorMetadata)
    case interactionProductShareMetadata(InteractionProductShareMetadata)

    enum CodingKeys: String, CodingKey {
        case context = "context"
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let discriminator = try container.decode(String.self, forKey: .context)
        switch discriminator {
            case "consultation":
                self = try .interactionConsultationMetadata(InteractionConsultationMetadata(from: decoder))
            case "outreachTemplate":
                self = try .interactionOutreachMetadata(InteractionOutreachMetadata(from: decoder))
            case "paymentLink":
                self = try .interactionPayByLinkMetadata(InteractionPayByLinkMetadata(from: decoder))
            case "productCurator":
                self = try .interactionProductCuratorMetadata(InteractionProductCuratorMetadata(from: decoder))
            case "productShare":
                self = try .interactionProductShareMetadata(InteractionProductShareMetadata(from: decoder))
            default:
                throw DecodingError.typeMismatch(InteractionV3Metadata1.self, 
                                                    DecodingError.Context(codingPath: [], debugDescription: "Could not find discriminator for item"))
            }
    }

    public func encode(to encoder: Encoder) throws {
        switch self {
            case .interactionConsultationMetadata(let wrapped):
                try wrapped.encode(to: encoder)
            case .interactionOutreachMetadata(let wrapped):
                try wrapped.encode(to: encoder)
            case .interactionPayByLinkMetadata(let wrapped):
                try wrapped.encode(to: encoder)
            case .interactionProductCuratorMetadata(let wrapped):
                try wrapped.encode(to: encoder)
            case .interactionProductShareMetadata(let wrapped):
                try wrapped.encode(to: encoder)
        }
    }
}
