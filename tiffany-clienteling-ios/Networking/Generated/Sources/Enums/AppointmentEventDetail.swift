/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

enum AppointmentEventDetail: Codable, Equatable {
    case basicAppointmentEventDetail(BasicAppointmentEventDetail)
    case legacyAppointmentEventDetail(LegacyAppointmentEventDetail)

    enum CodingKeys: String, CodingKey {
        case responseType = "responseType"
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let discriminator = try container.decode(String.self, forKey: .responseType)
        switch discriminator {
            case "basic":
                self = try .basicAppointmentEventDetail(BasicAppointmentEventDetail(from: decoder))
            case "legacy":
                self = try .legacyAppointmentEventDetail(LegacyAppointmentEventDetail(from: decoder))
            default:
                throw DecodingError.typeMismatch(AppointmentEventDetail.self, 
                                                    DecodingError.Context(codingPath: [], debugDescription: "Could not find discriminator for item"))
            }
    }

    public func encode(to encoder: Encoder) throws {
        switch self {
            case .basicAppointmentEventDetail(let wrapped):
                try wrapped.encode(to: encoder)
            case .legacyAppointmentEventDetail(let wrapped):
                try wrapped.encode(to: encoder)
        }
    }
}
