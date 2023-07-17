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
    
    let products: [OpportunityProduct]

    public init(products: [OpportunityProduct] = []) {
        self.products = products
    }
}

extension OpportunityProductsDisplayable {
    static var loading: Self {
        return OpportunityProductsDisplayable(products: [OpportunityProduct(currencyIsoCode: "USD", id: "Loading Content", imageURL: "https://i.postimg.cc/50DTqdPC/Rectangle-20.png", quantity: 0, sku: "Loading Content", totalPrice: 0, unitPrice: 0)])
    }
}

extension OpportunityProductsDisplayable: EmptyStateRepresentable {
    public var isEmpty: Bool {
        return self.products.isEmpty
    }
}
