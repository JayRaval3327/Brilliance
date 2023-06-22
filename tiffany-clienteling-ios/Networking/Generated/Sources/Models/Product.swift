/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct Product: Codable, Equatable {

    let description: String
    let price: Double
    let sku: String

    enum CodingKeys: String, CodingKey {
        case description = "description"
        case price = "price"
        case sku = "sku"
    }

    init(description: String, price: Double, sku: String) {
        self.description = description
        self.price = price
        self.sku = sku
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.description = try container.mkDecode(String.self, forKey: .description)
        self.price = try container.mkDecode(Double.self, forKey: .price)
        self.sku = try container.mkDecode(String.self, forKey: .sku)
    }
}
