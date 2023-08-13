//
//  ProductOpportunityDisplayable.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-07-05.
//

import Foundation
import MaisonKit

struct ProductOpportunityDisplayable: Identifiable {
    let id: String
    let category: String?
    let currencyIsoCode: String?
    let department: Double?
    let description: String?
    let imageURL: String?
    private let quantity: Int
    let sku: String
    let totalPrice: Double
    let priceWithCurrency: CurrencyConvertable
    
    func getQuantity() -> Int {
        return self.quantity
    }
    
    init(id: String = UUID().uuidString,
         category: String? = nil,
         currencyIsoCode: String? = nil,
         department: Double? = nil,
         description: String? = nil,
         imageURL: String? = "",
         quantity: Int = 1,
         sku: String,
         totalPrice: Double = 0.0,
         priceWithCurrency: CurrencyConvertable) {
        self.id = id
        self.category = category
        self.currencyIsoCode = currencyIsoCode
        self.department = department
        self.description = description
        self.imageURL = imageURL
        self.quantity = quantity
        self.sku = sku
        self.totalPrice = totalPrice
        self.priceWithCurrency = priceWithCurrency
    }
}

extension ProductOpportunityDisplayable {
    func getImageSource() -> ImageSource {
        guard let imageURL, let url = URL(string: imageURL) else {
            return .disk(name: "list-placeholder")
        }
        return .url(url)
    }
}

extension ProductOpportunityDisplayable: Equatable {
    public static func == (lhs: ProductOpportunityDisplayable, rhs: ProductOpportunityDisplayable) -> Bool {
        return lhs.sku == rhs.sku
    }
}
