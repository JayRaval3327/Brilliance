/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct FiltersClientList: Codable, Equatable {

    let availableClientlistFilters: [AvailableClientlistFilter]
    let selectedClientlistFilters: [String]?

    enum CodingKeys: String, CodingKey {
        case availableClientlistFilters = "availableClientlistFilters"
        case selectedClientlistFilters = "selectedClientlistFilters"
    }

    init(availableClientlistFilters: [AvailableClientlistFilter], selectedClientlistFilters: [String]? = nil) {
        self.availableClientlistFilters = availableClientlistFilters
        self.selectedClientlistFilters = selectedClientlistFilters
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.availableClientlistFilters = try container.mkDecode([AvailableClientlistFilter].self, forKey: .availableClientlistFilters)
        self.selectedClientlistFilters = try container.mkDecodeIfPresent([String].self, forKey: .selectedClientlistFilters)
    }
}
