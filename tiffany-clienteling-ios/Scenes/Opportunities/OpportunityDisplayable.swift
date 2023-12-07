//
//  OpportunityDisplayable.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 01/06/2023.
//

import Foundation
import MaisonKit
import MaisonKitUI

struct OpportunityDisplayable: Identifiable {
    let id: String
    let tag: String?
    let amount: String
    let name: String
    let clientName: String?
    let type: String?
    let closeDate: Date?
    let hasProducts: Bool
    
    init(id: String, 
         tag: String? = nil,
         amount: String,
         name: String,
         clientName: String? = nil,
         type: String? = nil,
         closeDate: Date? = nil,
         hasProducts: Bool) {
        self.id = id
        self.tag = tag
        self.amount = amount
        self.name = name
        self.clientName = clientName
        self.type = type
        self.closeDate = closeDate
        self.hasProducts = hasProducts
    }
}

extension Array where Element == OpportunityDisplayable {
    static var loading: Self {
        return (1...6).map { _ in
            OpportunityDisplayable(id: UUID().uuidString,
                                   tag: "Loading",
                                   amount: "123",
                                   name: "Opportunity",
                                   hasProducts: true)
        }
    }
}
