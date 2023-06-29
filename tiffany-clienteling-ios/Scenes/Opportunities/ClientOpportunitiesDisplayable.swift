//
//  ClientOpportunitiesDisplayable.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 01/06/2023.
//

import Foundation
import MaisonKit
import MaisonKitUI

struct ClientOpportunitiesDisplayable: Identifiable {
    /// The client ID.
    let id: String
    let opportunities: [ClientOpportunity]

    public init(id: String,
                opportunities: [ClientOpportunity] = []) {
        self.id = id
        self.opportunities = opportunities
    }
}


struct Opportunity: Identifiable {

    /// The opportunity ID.
    let id: String
    let title: String
    let description: String
    let amount: String
    let tag: String
//    let tags: [TagFactory]

    public init(id: String,
                title: String,
                description: String,
                amount: String,
                tag: String) {
        self.id = id
        self.title = title
        self.description = description
        self.amount = amount
        self.tag = tag
//        var tags = segments.map { TagFactory(title: $0, style: .secondary) }
//        if isMyCustomer {
//            tags.append(TagFactory(makeView: { Tag.mine }))
//        }
//        self.tags = tags
    }
}
