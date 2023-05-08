/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

enum InteractionV3: Codable, Equatable {
    case manualDateInteraction(ManualDateInteraction)
    case manualDateTimeInteraction(ManualDateTimeInteraction)
    case standardInteraction(StandardInteraction)

    enum CodingKeys: String, CodingKey {
        case type = "type"
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let discriminator = try container.decode(String.self, forKey: .type)
        switch discriminator {
            case "manualDateInteraction":
                self = try .manualDateInteraction(ManualDateInteraction(from: decoder))
            case "manualDateTimeInteraction":
                self = try .manualDateTimeInteraction(ManualDateTimeInteraction(from: decoder))
            case "standardInteraction":
                self = try .standardInteraction(StandardInteraction(from: decoder))
            default:
                throw DecodingError.typeMismatch(InteractionV3.self, 
                                                    DecodingError.Context(codingPath: [], debugDescription: "Could not find discriminator for item"))
            }
    }

    public func encode(to encoder: Encoder) throws {
        switch self {
            case .manualDateInteraction(let wrapped):
                try wrapped.encode(to: encoder)
            case .manualDateTimeInteraction(let wrapped):
                try wrapped.encode(to: encoder)
            case .standardInteraction(let wrapped):
                try wrapped.encode(to: encoder)
        }
    }
}
