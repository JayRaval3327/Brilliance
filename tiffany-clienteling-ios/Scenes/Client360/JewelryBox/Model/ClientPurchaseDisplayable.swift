//
//  ClientPurchaseDisplayable.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 09/05/2023.
//

import Foundation
import MaisonKit
import SwiftUI

struct JewelryBoxDisplayable {
   
    let filters: [Filter]
    let purchases: [Purchase]
    
    struct Purchase: Identifiable {
        let id = UUID()
        let orderNumber: String
        let sku: String
        let productDescription: String
        let productImage: ImageSource
        let productDepartment: String
        let discountUSD: Int
        let discountLocal: Int
        let unitPriceUSD: Double
    }
}



struct JewelryBoxBreakdonDisplayable {
    
    let cards: [CardDisplayable]
    
    enum CardDisplayable: Identifiable {
        case graph(GraphCard)
        case list(ListCard)
        case custom(CustomCard)
        
        var id: String {
            switch self {
            case .graph(let graph):
                return graph.id
            case .list(let list):
                return list.id
            case .custom(let custom):
                return custom.id
            }
        }
    }

    struct GraphCard {
        let id: String
        let title: String
        let subtitle: String?
        let items: [GraphItem]
    }
    
    struct ListCard {
        let id: String
        let title: String
        let subtitle: String?
        let items: [SelectionListItem]
    }
    
    struct GraphItem {
        let title: String
        let subtitle: String?
        let value: Double
    }
    
    struct CustomCard {
        let id: String
        let content: () -> any View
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
