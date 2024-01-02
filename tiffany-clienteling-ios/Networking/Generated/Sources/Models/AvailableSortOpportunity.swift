/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct AvailableSortOpportunity: Codable, Equatable {

    let display: String
    let key: String
    let order: OrderTypeOpportunity

    enum CodingKeys: String, CodingKey {
        case display = "display"
        case key = "key"
        case order = "order"
    }

    init(display: String, key: String, order: OrderTypeOpportunity) {
        self.display = display
        self.key = key
        self.order = order
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.display = try container.mkDecode(String.self, forKey: .display)
        self.key = try container.mkDecode(String.self, forKey: .key)
        self.order = try container.mkDecode(OrderTypeOpportunity.self, forKey: .order)
    }
}
