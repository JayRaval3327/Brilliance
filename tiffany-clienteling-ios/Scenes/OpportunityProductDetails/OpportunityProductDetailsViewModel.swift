// 
//  OpportunityProductDetailsViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-22.
//

import Combine
import MaisonKit

final class OpportunityProductDetailsViewModel: ObservableObject {

    private let router: OpportunityProductDetailsRouter
    let skuProduct: Product
    @Published var quantity: Int
    
    init(router: OpportunityProductDetailsRouter, skuProduct: Product, quantity: Int) {
        self.router = router
        self.quantity = quantity
        self.skuProduct = skuProduct
    }
}
