//
//  FormOpportunityDisplayable.swift
//  tiffany-clienteling-ios
//
//  Created by Jay Raval on 2023-06-05.
//

import Foundation


struct FormOpportunityDisplayable {
    
    public let type: String
    public let opportunityName: String
    public let closeDate: String
    public let amount: String
    public let stage: String
    public let lastReason: String
    public let description: String
    
    
    init(type: String, opportunityName: String, closeDate: String, amount: String, stage: String, lastReason: String, description: String) {
        self.type = type
        self.opportunityName = opportunityName
        self.closeDate = closeDate
        self.amount = amount
        self.stage = stage
        self.lastReason = lastReason
        self.description = description
    }
    
}
