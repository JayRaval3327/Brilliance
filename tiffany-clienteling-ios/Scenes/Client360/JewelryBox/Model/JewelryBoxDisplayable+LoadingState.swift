//
//  JewelryBoxDisplayable+LoadingState.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 22/06/2023.
//

import Foundation
import SwiftUI

extension Array where Element == JewelryBoxOrderDisplayable {
    static var loadingStateOrders: Self {
        return (0...9).map { maxLength in
            return JewelryBoxOrderDisplayable(id: UUID().uuidString,
                         sku: "Loading",
                         title: "Loading" + UUID().uuidString.prefix(maxLength),
                         productImage: .styledImage(identifier: "logo"),
                         date: Date())
        }
    }
}

extension SpendingBreakdownDisplayable {
    static var loadingStateDisplayable: Self {
        let colors: [Color] = [.red, .green, .blue, .orange, .yellow, .brown, .purple, .cyan, .orange]
        return SpendingBreakdownDisplayable(cards: [
            .graph(GraphCard(id: UUID().uuidString,
                             title: "Loading Graph Card",
                             subtitle: "Loading Graph Card",
                             items: (0...3).map { index in
                                 GraphItem(title: "Loading Item",
                                           subtitle: "Loading Item",
                                           color: colors[index],
                                           value: 25)
                             }))
        ])
    }
}
