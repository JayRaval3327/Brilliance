//
//  OpportunityProductDisplayable.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-07-05.
//

import Foundation

public struct OpportunityProductDisplayable {
    
    let product: Product?
    let opportunityProduct: OpportunityProduct?
    
    init(product: Product? = nil, opportunityProduct: OpportunityProduct? = nil) {
        self.product = product
        self.opportunityProduct = opportunityProduct
    }

}
