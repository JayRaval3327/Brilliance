/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

enum DashboardComponent: Codable, Equatable {
    case dashboardCircularStatV2(DashboardCircularStatV2)
    case dashboardMultiValueBarV2(DashboardMultiValueBarV2)
    case dashboardMultiValueCircularV2(DashboardMultiValueCircularV2)
    case dashboardSimpleStatV2(DashboardSimpleStatV2)
    case dashboardSingleValueBarV2(DashboardSingleValueBarV2)

    enum CodingKeys: String, CodingKey {
        case type = "type"
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let discriminator = try container.decode(String.self, forKey: .type)
        switch discriminator {
            case "circularStat":
                self = try .dashboardCircularStatV2(DashboardCircularStatV2(from: decoder))
            case "multiValueBar":
                self = try .dashboardMultiValueBarV2(DashboardMultiValueBarV2(from: decoder))
            case "multiValueCircular":
                self = try .dashboardMultiValueCircularV2(DashboardMultiValueCircularV2(from: decoder))
            case "simpleStat":
                self = try .dashboardSimpleStatV2(DashboardSimpleStatV2(from: decoder))
            case "singleValueBar":
                self = try .dashboardSingleValueBarV2(DashboardSingleValueBarV2(from: decoder))
            default:
                throw DecodingError.typeMismatch(DashboardComponent.self, 
                                                    DecodingError.Context(codingPath: [], debugDescription: "Could not find discriminator for item"))
            }
    }

    public func encode(to encoder: Encoder) throws {
        switch self {
            case .dashboardCircularStatV2(let wrapped):
                try wrapped.encode(to: encoder)
            case .dashboardMultiValueBarV2(let wrapped):
                try wrapped.encode(to: encoder)
            case .dashboardMultiValueCircularV2(let wrapped):
                try wrapped.encode(to: encoder)
            case .dashboardSimpleStatV2(let wrapped):
                try wrapped.encode(to: encoder)
            case .dashboardSingleValueBarV2(let wrapped):
                try wrapped.encode(to: encoder)
        }
    }
}
