//
//  JewelryBoxDisplayable+LoadingState.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 22/06/2023.
//

import Foundation

extension JewelryBoxDisplayable {
    static var loadingStateOrders: Self {
        let orders: [JewelryBoxDisplayable.Order] = (0...9).map { _ in
            let string = String(UUID().uuidString.prefix(7))
            return .init(orderNumber: string,
                         sku: string,
                         productDescription: string,
                         productImage: .styledImage(identifier: "logo"),
                         productDepartment: string,
                         discountUSD: 0,
                         discountLocal: 0,
                         unitPriceUSD: 0)
        }
        return JewelryBoxDisplayable(orders: orders)
    }
}
extension SpendingBreakdownDisplayable {
    static var loadingStateDisplayable: Self {
        return SpendingBreakdownDisplayable(cards: (0..<2).map { _ in
            let graphCard = GraphCard(id: UUID().uuidString,
                                      title: "Loading Graph Card",
                                      subtitle: "Loading Graph Card",
                                      items: (0...3).map { _ in
                GraphItem(title: "Loading Item", subtitle: "Loading Item", color: .green, value: 25)
            })
            return .graph(graphCard)
        })
    }
}
