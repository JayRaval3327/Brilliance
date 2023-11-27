//
//  TestOpportunityProductsRouter.swift
//  tiffany-clienteling-iosTests
//
//  Created by Yona Harel on 27/11/2023.
//

import Foundation
@testable import tiffany_clienteling_ios

final class TestOpportunityProductsRouter: OpportunitiyProductsRouter {
    func presentAddProductScreen(opportunityId: String, onDone: @escaping (ProductOpportunityDisplayable?) -> Void) {
        return self._presentAddProducts(opportunityId, onDone)
    }
    
    func pushToProductDetails(productDisplayable: ProductOpportunityDisplayable, opportunityID: String, onDone: @escaping (ProductOpportunityDisplayable?) -> Void) {
        return self._pushToProductDetails(productDisplayable, opportunityID, onDone)
    }
    
    var _presentAddProducts: (String, (ProductOpportunityDisplayable?) -> Void) -> Void = { _, _ in
        fatalError()
    }
    var _pushToProductDetails: (ProductOpportunityDisplayable, String, (ProductOpportunityDisplayable?) -> Void) -> Void = { _, _, _ in
        fatalError()
    }
}
