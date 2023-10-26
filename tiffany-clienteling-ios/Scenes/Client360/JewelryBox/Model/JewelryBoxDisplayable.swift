//
//  ClientPurchaseDisplayable.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 09/05/2023.
//

import Foundation
import MaisonKit
import SwiftUI

struct JewelryBoxOrderDisplayable {
    let id: String
    let sku: String?
    let title: String?
    let productImage: ImageSource?
    let date: Date?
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

extension SpendingBreakdownDisplayable: EmptyStateRepresentable {
    var isEmpty: Bool {
        return self.cards.isEmpty
    }
}
