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
    let tag: TagFactory?
    let amount: String
    let name: String
    let clientName: String?
    let type: String?
    let images: [URL]
    
    init(id: String,
         tag: TagFactory? = nil,
         amount: String,
         name: String,
         clientName: String? = nil,
         type: String? = nil,
         images: [URL] = []) {
        self.id = id
        self.tag = tag
        self.amount = amount
        self.name = name
        self.clientName = clientName
        self.type = type
        self.images = images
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
