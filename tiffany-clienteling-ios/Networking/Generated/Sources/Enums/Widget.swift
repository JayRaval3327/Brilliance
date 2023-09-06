/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

enum Widget: Codable, Equatable {
    case appointmentsWidget(AppointmentsWidget)
    case newsWidget(NewsWidget)
    case userKpisWidget(UserKpisWidget)

    enum CodingKeys: String, CodingKey {
        case type = "type"
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let discriminator = try container.decode(String.self, forKey: .type)
        switch discriminator {
            case "appointments":
                self = try .appointmentsWidget(AppointmentsWidget(from: decoder))
            case "kpis":
                self = try .userKpisWidget(UserKpisWidget(from: decoder))
            case "news":
                self = try .newsWidget(NewsWidget(from: decoder))
            default:
                throw DecodingError.typeMismatch(Widget.self, 
                                                    DecodingError.Context(codingPath: [], debugDescription: "Could not find discriminator for item"))
            }
    }

    public func encode(to encoder: Encoder) throws {
        switch self {
            case .appointmentsWidget(let wrapped):
                try wrapped.encode(to: encoder)
            case .newsWidget(let wrapped):
                try wrapped.encode(to: encoder)
            case .userKpisWidget(let wrapped):
                try wrapped.encode(to: encoder)
        }
    }
}
