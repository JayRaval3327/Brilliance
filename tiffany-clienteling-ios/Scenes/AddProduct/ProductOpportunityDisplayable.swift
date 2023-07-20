//
//  ProductOpportunityDisplayable.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-07-05.
//

import Foundation
import MaisonKit

public struct ProductOpportunityDisplayable {
    
    let id: String
    let category: String?
    let currencyIsoCode: String?
    let department: Double?
    let description: String?
    let imageURL: String?
    var quantity: Int
    let sku: String
    let totalPrice: Double
    let unitPrice: Double
    
    var priceWithCurrency: String? {
        return CurrencyConvertable(fractionalUnitAmount: Int(unitPrice),
                                         numberOfFractionalUnitsInMonetaryUnit: 0,
                                   currencyCode: self.currencyIsoCode ?? "USD").toString()
    }
    
    var totalPriceWithCurrency: String? {
        let totalPrice = Double(quantity) * (unitPrice)
        return CurrencyConvertable(fractionalUnitAmount: Int(totalPrice),
                                         numberOfFractionalUnitsInMonetaryUnit: 0,
                                   currencyCode: self.currencyIsoCode ?? "USD").toString()
    }
        
    public init(id: String = "", category: String? = nil, currencyIsoCode: String? = nil, department: Double? = nil, description: String? = nil, imageURL: String? = "", quantity: Int = 1, sku: String, totalPrice: Double = 0.0, unitPrice: Double = 0.0) {
        self.id = id
        self.category = category
        self.currencyIsoCode = currencyIsoCode
        self.department = department
        self.description = description
        self.imageURL = imageURL
        self.quantity = quantity
        self.sku = sku
        self.totalPrice = totalPrice
        self.unitPrice = unitPrice
    }
}
