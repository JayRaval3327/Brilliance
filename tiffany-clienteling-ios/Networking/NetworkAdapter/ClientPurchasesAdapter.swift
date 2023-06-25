//
//  ClientPurchasesAdapter.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 09/05/2023.
//

import Foundation
import MaisonKit
import SwiftUI

protocol ClientPurchasesAdapter {
    func getAllPurchasesForClient(filters: [JewelryBoxDisplayable.Filter], clientNumber: String) async throws -> JewelryBoxDisplayable
    func getStatsForClient(clientNumber: String) async throws -> SpendingBreakdownDisplayable
}

extension NetworkAdapter: ClientPurchasesAdapter {
    func getAllPurchasesForClient(filters: [JewelryBoxDisplayable.Filter], clientNumber: String) async throws -> JewelryBoxDisplayable {
        return try await self.networking.transactionsControllerJewelleryBoxOrderLine(ecmId: clientNumber,
                                                                                     pageIndex: nil,
                                                                                     pageSize: nil,
                                                                                     sort: nil)
        .unwrapDefaultSuccessResponse()
        .mapToFutureViewModel { response in
            return JewelryBoxDisplayable(orders: response.orderline.map { item in
                JewelryBoxDisplayable.Order(orderNumber: item.orderNumber,
                                            sku: item.sku,
                                            productDescription: item.productDescription,
                                            productImage: item.productImageURL.map { URL(string: $0) }?.map { .url($0) },
                                            productDepartment: item.productDepartment,
                                            discountUSD: item.discountUSD,
                                            discountLocal: item.discountLocal,
                                            unitPriceUSD: 0)
            })
        }
        .value
    }
    
    func getStatsForClient(clientNumber: String) async throws -> SpendingBreakdownDisplayable {
        return try await self.networking.transactionsControllerJewelleryBoxSpendingBreakdown(ecmId: clientNumber)
            .unwrapDefaultSuccessResponse()
            .mapToFutureViewModel { response in
                return SpendingBreakdownDisplayable(from: response.spendingBreakdown)
            }
            .value
    }
}

extension SpendingBreakdownDisplayable {
    init(from response: [JewelleryBoxSpendingBreakdown.JewelleryBoxSpendingBreakdownSpendingBreakdown]?) {
        let cards: [CardDisplayable] = response?.map { item in
            switch item {
            case .breakdownListStat(let stat):
                return .list(ListCard(from: stat))
            case .breakdownMultiValueCircular(let stat):
                return .graph(GraphCard(from: stat))
            }
        } ?? []
        self.init(cards: cards)
    }
}

extension SpendingBreakdownDisplayable.ListCard {
    init(from stat: BreakdownListStat) {
        self.init(id: stat.title,
                  title: MKLocalizedString(stat.title, comment: ""),
                  subtitle: nil,
                  items: stat.items.map { item in
            SelectionListItem(id: item.title, title: item.title, content: URL(string: item.icon).map { .image(.url($0)) })
        })
    }
}
extension SpendingBreakdownDisplayable.GraphCard {
    init(from stat: BreakdownMultiValueCircular) {
        self.init(id: stat.title,
                  title: MKLocalizedString(stat.title, comment: "title of the stat"),
                  subtitle: nil,
                  items: stat.items.map {
            .init(title: $0.title, subtitle: $0.subtitle, color: .init(hex: $0.color), value: $0.value)
        })
    }
}
