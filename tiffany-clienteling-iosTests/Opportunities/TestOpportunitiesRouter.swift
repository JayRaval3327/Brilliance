//
//  TestOpportunitiesRouter.swift
//  tiffany-clienteling-iosTests
//
//  Created by Jay Raval on 2023-12-01.
//

import Foundation
@testable import tiffany_clienteling_ios

final class TestOpportunitiesRouter: OpportunitiesRouter {
    
    func presentCreateNewOpportunityScreen(clientId: String?, onDone: @escaping (String?) -> Void) {
        fatalError()
    }
    
    func presentOpportunityDetailsScreen(clientId: String?, opportunityId: String, onDelete: @escaping (Bool) -> Void) {
        fatalError()
    }
    
    func presentOpportunityProducts(opportunityID: String, products: [tiffany_clienteling_ios.ProductOpportunityDisplayable], onDone: @escaping () -> Void) {
        fatalError()
    }
    
    func presentOpportunitiesFilterScreen(filterData: OpportunitiesFilterData?, onDone: @escaping (OpportunitiesFilterData?) -> Void) {
        self._presentOpportunitiesFilterScreen(filterData, onDone)
    }
    
    var _presentOpportunitiesFilterScreen: (OpportunitiesFilterData?, (OpportunitiesFilterData?) -> Void) -> Void = { _, _ in
        fatalError()
    }
}
