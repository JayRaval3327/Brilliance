//
//  TestOpportunitySearchRouter.swift
//  tiffany-clienteling-iosTests
//
//  Created by Yona Harel on 28/11/2023.
//

import Foundation
@testable import tiffany_clienteling_ios

final class TestOpportunitySearchRouter: OpportunitySearchRouter { 
    func presentOpportunityDetails(opportunityID: OpportunityDisplayable.ID, didDeleteOpportunity: @escaping () -> Void) {
        self._pushOpportunityDetails(opportunityID, didDeleteOpportunity)
    }
    var _pushOpportunityDetails: (OpportunityDisplayable.ID, @escaping () -> Void) -> Void = { _, _ in fatalError() }
}
