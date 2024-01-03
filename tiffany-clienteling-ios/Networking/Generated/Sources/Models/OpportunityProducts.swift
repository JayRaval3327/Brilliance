/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct OpportunityProducts: Codable, Equatable {

    let products: [OpportunityProduct]?

    enum CodingKeys: String, CodingKey {
        case products = "products"
    }

    init(products: [OpportunityProduct]? = nil) {
        self.products = products
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.products = try container.mkDecodeIfPresent([OpportunityProduct].self, forKey: .products)
    }
}
