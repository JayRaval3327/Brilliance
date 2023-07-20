//
//  ProductAddDisplayable.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-07-20.
//

import Foundation

struct ProductAddDisplayable {
    let id: String?
    let sku: String
    let quantity: Int
    
    public init(id: String?, sku: String, quantity: Int) {
        self.id = id
        self.sku = sku
        self.quantity = quantity
    }
}
