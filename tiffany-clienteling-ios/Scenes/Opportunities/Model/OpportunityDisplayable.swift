//
//  OpportunityDisplayable.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 01/06/2023.
//

import Foundation
import MaisonKit
import MaisonKitUI

struct OpportunitiesDisplayable {
    /// The opportunities
    let opportunities: [OpportunityDisplayable]
    /// A list of sorting items used to sort the list members.
    let sortItems: [SortItem]?
    /// The selected sorting value
    let selectedSortValue: SelectedSortValue?
    /// The selected filters for these members rows data.
    let filterForm: DynamicFormDisplayable
       
    init(opportunities: [OpportunityDisplayable],
         sortItems: [SortItem]? = nil,
         selectedSortValue: SelectedSortValue? = nil,
         filterForm: DynamicFormDisplayable) {
        self.sortItems = sortItems
        self.selectedSortValue = selectedSortValue
        self.filterForm = filterForm
        self.opportunities = opportunities
    }
}

struct OpportunityDisplayable: Identifiable {
    let id: String
    let tag: TagFactory?
    let amount: String
    let name: String
    let clientName: String?
    let type: String?
    
    init(id: String,
         tag: TagFactory? = nil,
         amount: String,
         name: String,
         clientName: String? = nil,
         type: String? = nil) {
        self.id = id
        self.tag = tag
        self.amount = amount
        self.name = name
        self.clientName = clientName
        self.type = type
    }
}

extension Array where Element == OpportunityDisplayable {
    static var loading: Self {
        return (1...6).map { _ in
            OpportunityDisplayable(id: UUID().uuidString,
                                   tag: TagFactory(title: "Loading", style: .secondary),
                                   amount: "123",
                                   name: "Opportunity")
        }
    }
}

extension OpportunityDisplayable {
    init(from model: Opportunity) {
        self.init(id: model.id,
                  amount: model.priceString ?? "",
                  name: model.name ?? "",
                  clientName: model.clientName,
                  type: model.type)
    }
}
