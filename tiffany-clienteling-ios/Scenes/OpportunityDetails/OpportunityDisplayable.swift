//
//  OpportunityDisplayable.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-24.
//

import Foundation

struct OpportunityDisplayable: Identifiable {
    /// The client ID.
    let id: String
    let opportunity: Opportunity

    public init(id: String,
                opportunity: Opportunity) {
        self.id = id
        self.opportunity = opportunity
    }
}
