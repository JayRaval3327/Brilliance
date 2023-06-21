//
//  MockOpportunityListAdapter.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-15.
//

import Foundation
import Combine
import MaisonKit
import SwiftUI
import StylableSwiftUI

struct MockOpportunityListAdapter: OpportunitiesAdapter {
    
    func getOpportunities() -> ClientOpportunitiesDisplayable{
        let opportunities = [Opportunity(id: UUID().uuidString, title: "Opportunity 1", description: "Subtitle 1", amount: "7635", tag: "Intent to purchase"),
                             Opportunity(id: UUID().uuidString, title: "Opportunity 2", description: "Subtitle 2", amount: "14200", tag: "Closed"),
                             Opportunity(id: UUID().uuidString, title: "Opportunity 3", description: "Subtitle 3", amount: "7635", tag: "Intent to purchase")]
        
        return ClientOpportunitiesDisplayable(id: UUID().uuidString, opportunities: opportunities)
    }
    
    func getClientOpportunities() -> AnyPublisher<Result<ClientOpportunitiesDisplayable, MaisonKit.ErrorDisplayable>, Error> {
        let opportunity = self.getOpportunities()
        
        return Just(.success(opportunity))
            .delay(for: .milliseconds(10), scheduler: DispatchQueue.main)
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }
}
