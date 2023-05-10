//
//  ClientPurchaseDisplayable.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 09/05/2023.
//

import Foundation
import MaisonKit

struct ClientPurchaseDisplayable: Identifiable {
    let id = UUID()
}

struct JewelryBoxDisplayable {
   
    let clientPurchases: [ClientPurchaseDisplayable]
    let filters: [Filter]
    
    init(clientPurchases: [ClientPurchaseDisplayable] = [],
         filters: [Filter] = []) {
        self.clientPurchases = clientPurchases
        self.filters = filters
    }
}

 extension JewelryBoxDisplayable {
    /// Model used for holding and displaying a filter related to the client timeline
    struct Filter: Filterable {

        /// The identifier for this filter. When this filter is selected, items with this filter ID will be kept, others filtered out.
        public let id: String

        /// The name of the filter displayed to the user
        public let name: String

        /// Creates a new Filter to be used in the timeline part in Client360 screen
        /// - Parameters:
        ///   - id: The identifier for this filter. When this filter is selected, items with this filter ID will be kept, others filtered out.
        ///   - name: The name of the filter displayed to the user
        public init(id: String, name: String) {
            self.id = id
            self.name = name
        }
    }
}
