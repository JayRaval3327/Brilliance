/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct Product: Codable, Equatable {

    let category: String?
    let department: Double?
    let description: String
    let imageURL: String?
    let price: Price
    let quantity: Int?
    let sku: String

    enum CodingKeys: String, CodingKey {
        case category = "category"
        case department = "department"
        case description = "description"
        case imageURL = "imageURL"
        case price = "price"
        case quantity = "quantity"
        case sku = "sku"
    }

    init(category: String? = nil, department: Double? = nil, description: String, imageURL: String? = nil, price: Price, quantity: Int? = nil, sku: String) {
        self.category = category
        self.department = department
        self.description = description
        self.imageURL = imageURL
        self.price = price
        self.quantity = quantity
        self.sku = sku
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.category = try container.mkDecodeIfPresent(String.self, forKey: .category)
        self.department = try container.mkDecodeIfPresent(Double.self, forKey: .department)
        self.description = try container.mkDecode(String.self, forKey: .description)
        self.imageURL = try container.mkDecodeIfPresent(String.self, forKey: .imageURL)
        self.price = try container.mkDecode(Price.self, forKey: .price)
        self.quantity = try container.mkDecodeIfPresent(Int.self, forKey: .quantity)
        self.sku = try container.mkDecode(String.self, forKey: .sku)
    }
}
