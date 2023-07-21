//
//  OpportunityProductsDisplayable.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-07-11.
//

import Foundation
import MaisonKit
import MaisonKitUI

struct OpportunityProductsDisplayable: Codable {
    
    var products: [OpportunityProduct]

    public init(products: [OpportunityProduct] = []) {
        self.products = products
    }
}

extension OpportunityProductsDisplayable {
    static var loading: Self {
        return OpportunityProductsDisplayable(products: [OpportunityProduct(currencyIsoCode: "USD",
                                                                            id: "Loading Content",
                                                                            imageURL: "https://i.postimg.cc/50DTqdPC/Rectangle-20.png",
                                                                            quantity: 1,
                                                                            sku: "Loading Content",
                                                                            totalPrice: Price(currency: "USD", divisor: 1, value: 1),
                                                                            unitPrice: Price(currency: "USD", divisor: 1, value: 1))])
    }
}

extension OpportunityProductsDisplayable: EmptyStateRepresentable {
    public var isEmpty: Bool {
        return self.products.isEmpty
    }
}
