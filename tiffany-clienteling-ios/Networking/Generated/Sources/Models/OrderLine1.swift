/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct OrderLine1: Codable, Equatable {

    let derivedFromOrder: String?
    let groupName: String?
    let orderLineKey: String?
    let orderNumber: String?
    let productDescription: String?
    let productImageURL: String?
    let quantity: Int?
    let salesTax: Double?
    let shipmentLine: String?
    let sku: String?
    let unitPriceLocal: Double?

    enum CodingKeys: String, CodingKey {
        case derivedFromOrder = "derivedFromOrder"
        case groupName = "groupName"
        case orderLineKey = "orderLineKey"
        case orderNumber = "orderNumber"
        case productDescription = "productDescription"
        case productImageURL = "productImageURL"
        case quantity = "quantity"
        case salesTax = "salesTax"
        case shipmentLine = "shipmentLine"
        case sku = "sku"
        case unitPriceLocal = "unitPriceLocal"
    }

    init(derivedFromOrder: String? = nil, groupName: String? = nil, orderLineKey: String? = nil, orderNumber: String? = nil, productDescription: String? = nil, productImageURL: String? = nil, quantity: Int? = nil, salesTax: Double? = nil, shipmentLine: String? = nil, sku: String? = nil, unitPriceLocal: Double? = nil) {
        self.derivedFromOrder = derivedFromOrder
        self.groupName = groupName
        self.orderLineKey = orderLineKey
        self.orderNumber = orderNumber
        self.productDescription = productDescription
        self.productImageURL = productImageURL
        self.quantity = quantity
        self.salesTax = salesTax
        self.shipmentLine = shipmentLine
        self.sku = sku
        self.unitPriceLocal = unitPriceLocal
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.derivedFromOrder = try container.mkDecodeIfPresent(String.self, forKey: .derivedFromOrder)
        self.groupName = try container.mkDecodeIfPresent(String.self, forKey: .groupName)
        self.orderLineKey = try container.mkDecodeIfPresent(String.self, forKey: .orderLineKey)
        self.orderNumber = try container.mkDecodeIfPresent(String.self, forKey: .orderNumber)
        self.productDescription = try container.mkDecodeIfPresent(String.self, forKey: .productDescription)
        self.productImageURL = try container.mkDecodeIfPresent(String.self, forKey: .productImageURL)
        self.quantity = try container.mkDecodeIfPresent(Int.self, forKey: .quantity)
        self.salesTax = try container.mkDecodeIfPresent(Double.self, forKey: .salesTax)
        self.shipmentLine = try container.mkDecodeIfPresent(String.self, forKey: .shipmentLine)
        self.sku = try container.mkDecodeIfPresent(String.self, forKey: .sku)
        self.unitPriceLocal = try container.mkDecodeIfPresent(Double.self, forKey: .unitPriceLocal)
    }
}
