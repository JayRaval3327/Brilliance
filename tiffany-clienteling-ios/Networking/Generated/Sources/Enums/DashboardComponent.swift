/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

enum DashboardComponent: Codable, Equatable {
    case dashboardCircularStat(DashboardCircularStat)
    case dashboardMultiValueBar(DashboardMultiValueBar)
    case dashboardMultiValueCircularV2(DashboardMultiValueCircularV2)
    case dashboardSimpleStat(DashboardSimpleStat)
    case dashboardSingleValueBar(DashboardSingleValueBar)

    enum CodingKeys: String, CodingKey {
        case type = "type"
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let discriminator = try container.decode(String.self, forKey: .type)
        switch discriminator {
            case "circularStat":
                self = try .dashboardCircularStat(DashboardCircularStat(from: decoder))
            case "multiValueBar":
                self = try .dashboardMultiValueBar(DashboardMultiValueBar(from: decoder))
            case "multiValueCircular":
                self = try .dashboardMultiValueCircularV2(DashboardMultiValueCircularV2(from: decoder))
            case "simpleStat":
                self = try .dashboardSimpleStat(DashboardSimpleStat(from: decoder))
            case "singleValueBar":
                self = try .dashboardSingleValueBar(DashboardSingleValueBar(from: decoder))
            default:
                throw DecodingError.typeMismatch(DashboardComponent.self, 
                                                    DecodingError.Context(codingPath: [], debugDescription: "Could not find discriminator for item"))
            }
    }

    public func encode(to encoder: Encoder) throws {
        switch self {
            case .dashboardCircularStat(let wrapped):
                try wrapped.encode(to: encoder)
            case .dashboardMultiValueBar(let wrapped):
                try wrapped.encode(to: encoder)
            case .dashboardMultiValueCircularV2(let wrapped):
                try wrapped.encode(to: encoder)
            case .dashboardSimpleStat(let wrapped):
                try wrapped.encode(to: encoder)
            case .dashboardSingleValueBar(let wrapped):
                try wrapped.encode(to: encoder)
        }
    }
}
