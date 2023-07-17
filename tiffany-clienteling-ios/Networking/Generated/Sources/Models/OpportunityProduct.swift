/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct OpportunityProduct: Codable, Equatable {
    
    let category: String?
    let currencyIsoCode: String
    let department: Double?
    let description: String?
    let id: String
    let imageURL: String?
    let quantity: Double
    let sku: String
    let totalPrice: Double
    let unitPrice: Double

    enum CodingKeys: String, CodingKey {
        case category = "category"
        case currencyIsoCode = "CurrencyIsoCode"
        case department = "department"
        case description = "description"
        case id = "id"
        case imageURL = "imageURL"
        case quantity = "quantity"
        case sku = "sku"
        case totalPrice = "totalPrice"
        case unitPrice = "unitPrice"
    }

    init(category: String? = nil, currencyIsoCode: String, department: Double? = nil, description: String? = nil, id: String, imageURL: String? = nil, quantity: Double, sku: String, totalPrice: Double, unitPrice: Double) {
        self.category = category
        self.currencyIsoCode = currencyIsoCode
        self.department = department
        self.description = description
        self.id = id
        self.imageURL = imageURL
        self.quantity = quantity
        self.sku = sku
        self.totalPrice = totalPrice
        self.unitPrice = unitPrice
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.category = try container.mkDecodeIfPresent(String.self, forKey: .category)
        self.currencyIsoCode = try container.mkDecode(String.self, forKey: .currencyIsoCode)
        self.department = try container.mkDecodeIfPresent(Double.self, forKey: .department)
        self.description = try container.mkDecodeIfPresent(String.self, forKey: .description)
        self.id = try container.mkDecode(String.self, forKey: .id)
        self.imageURL = try container.mkDecodeIfPresent(String.self, forKey: .imageURL)
        self.quantity = try container.mkDecode(Double.self, forKey: .quantity)
        self.sku = try container.mkDecode(String.self, forKey: .sku)
        self.totalPrice = try container.mkDecode(Double.self, forKey: .totalPrice)
        self.unitPrice = try container.mkDecode(Double.self, forKey: .unitPrice)
    }
}
