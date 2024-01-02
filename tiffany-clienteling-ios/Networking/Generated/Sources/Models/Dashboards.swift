/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct Dashboards: Codable, Equatable {

    enum DashboardsItems: Codable, Equatable {
        case dashboardCircularStat(DashboardCircularStat)
        case dashboardMultiValueBar(DashboardMultiValueBar)
        case dashboardMultiValueCircular(DashboardMultiValueCircular)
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
                    self = try .dashboardMultiValueCircular(DashboardMultiValueCircular(from: decoder))
                case "simpleStat":
                    self = try .dashboardSimpleStat(DashboardSimpleStat(from: decoder))
                case "singleValueBar":
                    self = try .dashboardSingleValueBar(DashboardSingleValueBar(from: decoder))
                default:
                    throw DecodingError.typeMismatch(DashboardsItems.self, 
                                                        DecodingError.Context(codingPath: [], debugDescription: "Could not find discriminator for item"))
                }
        }

        public func encode(to encoder: Encoder) throws {
            switch self {
                case .dashboardCircularStat(let wrapped):
                    try wrapped.encode(to: encoder)
                case .dashboardMultiValueBar(let wrapped):
                    try wrapped.encode(to: encoder)
                case .dashboardMultiValueCircular(let wrapped):
                    try wrapped.encode(to: encoder)
                case .dashboardSimpleStat(let wrapped):
                    try wrapped.encode(to: encoder)
                case .dashboardSingleValueBar(let wrapped):
                    try wrapped.encode(to: encoder)
            }
        }
    }

    let filters: DashboardFilters
    let items: [DashboardsItems]
    let title: String

    enum CodingKeys: String, CodingKey {
        case filters = "filters"
        case items = "items"
        case title = "title"
    }

    init(filters: DashboardFilters, items: [DashboardsItems], title: String) {
        self.filters = filters
        self.items = items
        self.title = title
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.filters = try container.mkDecode(DashboardFilters.self, forKey: .filters)
        self.items = try container.mkDecode([DashboardsItems].self, forKey: .items)
        self.title = try container.mkDecode(String.self, forKey: .title)
    }
}
