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
    let orders: [Order]
    let sortItems: [SortItem]

    struct Order: Identifiable {
        let id: String
        let sku: String?
        let title: String?
        let productImage: ImageSource?
        let date: Date?
    }
}

struct SpendingBreakdownDisplayable {
    
    let cards: [CardDisplayable]
    
    enum CardDisplayable {
        case graph(GraphCard)
        case list(ListCard)
        case custom(CustomCard)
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
        let color: Color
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

extension JewelryBoxDisplayable: EmptyStateRepresentable {
    var isEmpty: Bool {
        return self.orders.isEmpty
    }
}
extension SpendingBreakdownDisplayable: EmptyStateRepresentable {
    var isEmpty: Bool {
        return self.cards.isEmpty
    }
}
