/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct ClientOpportunities: Codable, Equatable {

    let filters: [FormSchemaSection]?
    let opportunities: [ClientOpportunity]
    let sort: SortOpportunity?

    enum CodingKeys: String, CodingKey {
        case filters = "filters"
        case opportunities = "opportunities"
        case sort = "sort"
    }

    init(filters: [FormSchemaSection]? = nil, opportunities: [ClientOpportunity], sort: SortOpportunity? = nil) {
        self.filters = filters
        self.opportunities = opportunities
        self.sort = sort
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.filters = try container.mkDecodeIfPresent([FormSchemaSection].self, forKey: .filters)
        self.opportunities = try container.mkDecode([ClientOpportunity].self, forKey: .opportunities)
        self.sort = try container.mkDecodeIfPresent(SortOpportunity.self, forKey: .sort)
    }
}
