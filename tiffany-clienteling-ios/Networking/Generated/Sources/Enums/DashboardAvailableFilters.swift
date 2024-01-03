/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

enum DashboardAvailableFilters: Codable, Equatable {
    case dashboardFilterImage(DashboardFilterImage)
    case dashboardFilterText(DashboardFilterText)

    enum CodingKeys: String, CodingKey {
        case type = "type"
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let discriminator = try container.decode(String.self, forKey: .type)
        switch discriminator {
            case "images":
                self = try .dashboardFilterImage(DashboardFilterImage(from: decoder))
            case "text":
                self = try .dashboardFilterText(DashboardFilterText(from: decoder))
            default:
                throw DecodingError.typeMismatch(DashboardAvailableFilters.self, 
                                                    DecodingError.Context(codingPath: [], debugDescription: "Could not find discriminator for item"))
            }
    }

    public func encode(to encoder: Encoder) throws {
        switch self {
            case .dashboardFilterImage(let wrapped):
                try wrapped.encode(to: encoder)
            case .dashboardFilterText(let wrapped):
                try wrapped.encode(to: encoder)
        }
    }
}
