/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct DashboardFilters: Codable, Equatable {

    let availableFilters: [DashboardAvailableFilters]
    let selectedFilters: [DashboardSelectedFilters]

    enum CodingKeys: String, CodingKey {
        case availableFilters = "availableFilters"
        case selectedFilters = "selectedFilters"
    }

    init(availableFilters: [DashboardAvailableFilters], selectedFilters: [DashboardSelectedFilters]) {
        self.availableFilters = availableFilters
        self.selectedFilters = selectedFilters
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.availableFilters = try container.mkDecode([DashboardAvailableFilters].self, forKey: .availableFilters)
        self.selectedFilters = try container.mkDecode([DashboardSelectedFilters].self, forKey: .selectedFilters)
    }
}
