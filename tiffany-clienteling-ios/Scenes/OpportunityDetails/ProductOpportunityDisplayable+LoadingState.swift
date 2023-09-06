//
//  OpportunityProductsDisplayable.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-07-11.
//

import Foundation
import MaisonKit
import MaisonKitUI

extension Array where Element == ProductOpportunityDisplayable {
    static var loading: Self {
        return [
            ProductOpportunityDisplayable(id: "Loading Content",
                                           category: "",
                                           currencyIsoCode: "USD",
                                           department: nil,
                                           description: nil,
                                           imageURL: "https://i.postimg.cc/50DTqdPC/Rectangle-20.png",
                                           quantity: 1,
                                           sku: "",
                                           totalPrice: 0,
                                           priceWithCurrency: CurrencyConvertable.init(fractionalUnitAmount: 0,
                                                                                       numberOfFractionalUnitsInMonetaryUnit: 0,
                                                                                       currencyCode: "USD")
                                         ),
            ProductOpportunityDisplayable(id: "Loading Content1",
                                           category: "",
                                           currencyIsoCode: "USD",
                                           department: nil,
                                           description: nil,
                                           imageURL: "https://i.postimg.cc/50DTqdPC/Rectangle-20.png",
                                           quantity: 1,
                                           sku: "",
                                           totalPrice: 0,
                                           priceWithCurrency: CurrencyConvertable.init(fractionalUnitAmount: 0,
                                                                                       numberOfFractionalUnitsInMonetaryUnit: 0,
                                                                                       currencyCode: "USD")
                                         ),
            ProductOpportunityDisplayable(id: "Loading Content2",
                                           category: "",
                                           currencyIsoCode: "USD",
                                           department: nil,
                                           description: nil,
                                           imageURL: "https://i.postimg.cc/50DTqdPC/Rectangle-20.png",
                                           quantity: 1,
                                           sku: "",
                                           totalPrice: 0,
                                           priceWithCurrency: CurrencyConvertable.init(fractionalUnitAmount: 0,
                                                                                       numberOfFractionalUnitsInMonetaryUnit: 0,
                                                                                       currencyCode: "USD")
                                         )]
        
    }
}
