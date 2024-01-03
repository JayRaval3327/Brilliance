/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

enum CreateInteractionV3: Codable, Equatable {
    case createManualDateInteraction(CreateManualDateInteraction)
    case createManualDateTimeInteraction(CreateManualDateTimeInteraction)
    case createStandardInteraction(CreateStandardInteraction)

    enum CodingKeys: String, CodingKey {
        case type = "type"
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let discriminator = try container.decode(String.self, forKey: .type)
        switch discriminator {
            case "manualDateInteraction":
                self = try .createManualDateInteraction(CreateManualDateInteraction(from: decoder))
            case "manualDateTimeInteraction":
                self = try .createManualDateTimeInteraction(CreateManualDateTimeInteraction(from: decoder))
            case "standardInteraction":
                self = try .createStandardInteraction(CreateStandardInteraction(from: decoder))
            default:
                throw DecodingError.typeMismatch(CreateInteractionV3.self, 
                                                    DecodingError.Context(codingPath: [], debugDescription: "Could not find discriminator for item"))
            }
    }

    public func encode(to encoder: Encoder) throws {
        switch self {
            case .createManualDateInteraction(let wrapped):
                try wrapped.encode(to: encoder)
            case .createManualDateTimeInteraction(let wrapped):
                try wrapped.encode(to: encoder)
            case .createStandardInteraction(let wrapped):
                try wrapped.encode(to: encoder)
        }
    }
}
