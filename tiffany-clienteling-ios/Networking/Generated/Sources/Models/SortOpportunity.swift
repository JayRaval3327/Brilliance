/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct SortOpportunity: Codable, Equatable {

    let availableSorts: [AvailableSortOpportunity]
    let selectedSort: SelectedSortOpportunity?

    enum CodingKeys: String, CodingKey {
        case availableSorts = "availableSorts"
        case selectedSort = "selectedSort"
    }

    init(availableSorts: [AvailableSortOpportunity], selectedSort: SelectedSortOpportunity? = nil) {
        self.availableSorts = availableSorts
        self.selectedSort = selectedSort
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.availableSorts = try container.mkDecode([AvailableSortOpportunity].self, forKey: .availableSorts)
        self.selectedSort = try container.mkDecodeIfPresent(SelectedSortOpportunity.self, forKey: .selectedSort)
    }
}
