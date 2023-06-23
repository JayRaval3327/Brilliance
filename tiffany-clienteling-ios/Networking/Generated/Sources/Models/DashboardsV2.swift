/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct DashboardsV2: Codable, Equatable {

    let dashboards: [Dashboard]
    let filters: DashboardFilters?

    enum CodingKeys: String, CodingKey {
        case dashboards = "dashboards"
        case filters = "filters"
    }

    init(dashboards: [Dashboard], filters: DashboardFilters? = nil) {
        self.dashboards = dashboards
        self.filters = filters
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.dashboards = try container.mkDecode([Dashboard].self, forKey: .dashboards)
        self.filters = try container.mkDecodeIfPresent(DashboardFilters.self, forKey: .filters)
    }
}
