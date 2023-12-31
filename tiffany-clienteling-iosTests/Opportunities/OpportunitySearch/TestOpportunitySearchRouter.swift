//
//  TestOpportunitySearchRouter.swift
//  tiffany-clienteling-iosTests
//
//  Created by Yona Harel on 28/11/2023.
//

import Foundation
import MaisonKit
@testable import tiffany_clienteling_ios

final class TestOpportunitySearchRouter: OpportunitySearchRouter {
    func presentActionScene(factory: @escaping (ActionTypeHandler) -> RouteDescriptor, preferredPresentationStyle: PresentationStyle?) {}
    
    func presentActionScene(factory: @escaping (ActionTypeHandler) -> AnyScene, preferredPresentationStyle: PresentationStyle?) {}
    
    func presentOpportunityDetails(opportunityID: OpportunityDisplayable.ID) {
        self._pushOpportunityDetails(opportunityID)
    }
    var _pushOpportunityDetails: (OpportunityDisplayable.ID) -> Void = { _ in fatalError() }
}
