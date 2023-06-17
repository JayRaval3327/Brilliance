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

struct MockOpportunityListAdapter:OpportunitiesAdapter {
    
    func getOpportunities() -> ClientOpportunitiesDisplayable{
        let opportunities = [opportunity(id: UUID().uuidString, title: "QWERTY1", description: "abc1", amount: "7635", tag: TagFactory(title: "Blah", style: .tertiary)),
                             opportunity(id: UUID().uuidString, title: "QWERTY2", description: "abc2", amount: "14200", tag: TagFactory(title: "Blah", style: .primary)),
                             opportunity(id: UUID().uuidString, title: "QWERTY3", description: "abc3", amount: "7635", tag: TagFactory(title: "Blah", style: .secondary))]
        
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
