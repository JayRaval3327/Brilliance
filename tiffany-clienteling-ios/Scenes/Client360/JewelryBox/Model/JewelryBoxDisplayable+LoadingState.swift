//
//  JewelryBoxDisplayable+LoadingState.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 22/06/2023.
//

import Foundation

extension JewelryBoxDisplayable {
    static var loadingStateOrders: Self {
        let orders: [JewelryBoxDisplayable.Order] = (0...9).map { maxLength in
            return Order(id: UUID().uuidString,
                         sku: "Loading",
                         title: "Loading" + UUID().uuidString.prefix(maxLength),
                         productImage: .styledImage(identifier: "logo"),
                         date: ISO8601DateTime(value: Date()))
        }
        return JewelryBoxDisplayable(orders: orders, sortItems: [])
    }
}
extension SpendingBreakdownDisplayable {
    static var loadingStateDisplayable: Self {
        return SpendingBreakdownDisplayable(cards: (0..<2).map { _ in
            let graphCard = GraphCard(id: UUID().uuidString,
                                      title: "Loading Graph Card",
                                      subtitle: "Loading Graph Card",
                                      items: (0...3).map {  _ in
                GraphItem(title: "Loading Item",
                          subtitle: "Loading Item",
                          color: .gray,
                          value: 25)
            })
            return .graph(graphCard)
        })
    }
}
