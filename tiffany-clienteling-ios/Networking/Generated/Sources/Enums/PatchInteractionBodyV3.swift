/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

enum PatchInteractionBodyV3: Codable, Equatable {
    case updateInteractionStatus(UpdateInteractionStatus)
    case updateManualDateInteraction(UpdateManualDateInteraction)
    case updateManualDateTimeInteraction(UpdateManualDateTimeInteraction)

    enum CodingKeys: String, CodingKey {
        case action = "action"
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let discriminator = try container.decode(String.self, forKey: .action)
        switch discriminator {
            case "updateInteractionStatus":
                self = try .updateInteractionStatus(UpdateInteractionStatus(from: decoder))
            case "updateManualDateInteraction":
                self = try .updateManualDateInteraction(UpdateManualDateInteraction(from: decoder))
            case "updateManualDateTimeInteraction":
                self = try .updateManualDateTimeInteraction(UpdateManualDateTimeInteraction(from: decoder))
            default:
                throw DecodingError.typeMismatch(PatchInteractionBodyV3.self, 
                                                    DecodingError.Context(codingPath: [], debugDescription: "Could not find discriminator for item"))
            }
    }

    public func encode(to encoder: Encoder) throws {
        switch self {
            case .updateInteractionStatus(let wrapped):
                try wrapped.encode(to: encoder)
            case .updateManualDateInteraction(let wrapped):
                try wrapped.encode(to: encoder)
            case .updateManualDateTimeInteraction(let wrapped):
                try wrapped.encode(to: encoder)
        }
    }
}
