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
    let tag: String?
    let amount: String
    let name: String
    let client: ClientOpportunityInfo?
    let type: String?
    let quickActions: [MenuAction]
    let assets: [ImageSource]
    let closeDate: Date?

    init(id: String,
         tag: String? = nil,
         amount: String,
         name: String,
         client: ClientOpportunityInfo? = nil,
         type: String? = nil,
         quickActions: [MenuAction] = [],
         assets: [ImageSource] = [],
         closeDate: Date? = nil) {
        self.id = id
        self.tag = tag
        self.amount = amount
        self.name = name
        self.client = client
        self.type = type
        self.quickActions = quickActions
        self.assets = assets
        self.closeDate = closeDate
    }
}

extension Array where Element == OpportunityDisplayable {
    static var loading: Self {
        return (1...12).map { _ in
            OpportunityDisplayable(id: UUID().uuidString,
                                   tag: "Loading",
                                   amount: "123",
                                   name: "Opportunity")
        }
    }
}

extension OpportunityDisplayable {
    init(from model: Opportunity) {
        let client: ClientOpportunityInfo? = {
            guard let clientID = model.clientID, let clientName = model.clientName else { return nil }
            return ClientOpportunityInfo(id: clientID, isContactable: model.isContactable, name: clientName)
        }()
        var menuActions: [MenuAction] = []
        if let client {
            if client.isContactable {
                menuActions.append(.outreachMenuAction(clientId: client.id))
            }
            menuActions.append(.client360Action(clientID: client.id))
        }
        self.init(id: model.id,
                  tag: model.tag,
                  amount: model.priceString ?? "",
                  name: model.name ?? "",
                  client: client,
                  type: model.type,
                  quickActions: menuActions,
                  closeDate: model.closeDate)
    }
}
