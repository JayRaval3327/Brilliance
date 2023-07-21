/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct ScanProductResponse: Codable, Equatable {

    let product: Product
    let quantity: Int

    enum CodingKeys: String, CodingKey {
        case product = "product"
        case quantity = "quantity"
    }

    init(product: Product, quantity: Int) {
        self.product = product
        self.quantity = quantity
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.product = try container.mkDecode(Product.self, forKey: .product)
        self.quantity = try container.mkDecode(Int.self, forKey: .quantity)
    }
}
