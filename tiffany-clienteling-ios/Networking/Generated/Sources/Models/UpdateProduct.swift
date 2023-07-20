/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct UpdateProduct: Codable, Equatable {

    let id: String?
    let quantity: Double
    let sku: String

    enum CodingKeys: String, CodingKey {
        case id = "id"
        case quantity = "quantity"
        case sku = "sku"
    }

    init(id: String? = nil, quantity: Double, sku: String) {
        self.id = id
        self.quantity = quantity
        self.sku = sku
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.mkDecodeIfPresent(String.self, forKey: .id)
        self.quantity = try container.mkDecode(Double.self, forKey: .quantity)
        self.sku = try container.mkDecode(String.self, forKey: .sku)
    }
}
