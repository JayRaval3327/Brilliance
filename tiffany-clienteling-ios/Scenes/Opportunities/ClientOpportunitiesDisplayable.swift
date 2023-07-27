//
//  ClientOpportunitiesDisplayable.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 01/06/2023.
//

import Foundation
import MaisonKit
import MaisonKitUI

struct ClientOpportunitiesDisplayable: Codable {
    
    let opportunities: [ClientOpportunity]

    public init(opportunities: [ClientOpportunity] = []) {
        self.opportunities = opportunities
    }
}

extension ClientOpportunitiesDisplayable {
    static var loading: Self {
        return ClientOpportunitiesDisplayable(opportunities: [ClientOpportunity(closeDate: UTCDate(value: .now), id: "loading Content", name: "loading Content")])
    }
}

extension ClientOpportunitiesDisplayable: EmptyStateRepresentable {
    public var isEmpty: Bool {
        return self.opportunities.isEmpty
    }
}
