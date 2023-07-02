//
//  ClientPurchasesAdapter.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 09/05/2023.
//

import Foundation
import MaisonKit
import SwiftUI
import Combine

typealias SpendingBreakdownResultPublisher = AnyPublisher<Result<SpendingBreakdownDisplayable, ErrorDisplayable>, Error>

protocol ClientPurchasesAdapter {
    func getAllPurchasesForClient(filters: [JewelryBoxDisplayable.Filter], clientID: String) async throws -> JewelryBoxDisplayable
    func getStatsForClient(clientID: String) async throws -> SpendingBreakdownDisplayable
}

extension NetworkAdapter: ClientPurchasesAdapter {
    func getAllPurchasesForClient(filters: [JewelryBoxDisplayable.Filter], clientID: String) async throws -> JewelryBoxDisplayable {
        return try await self.networking.transactionsControllerJewelleryBoxOrderLine(clientId: clientID,
                                                                                     pageIndex: nil,
                                                                                     pageSize: nil,
                                                                                     sort: nil)
        .unwrapDefaultSuccessResponse()
        .mapToFutureViewModel { response in
            return JewelryBoxDisplayable(orders: response.orderline.map { item in
                JewelryBoxDisplayable.Order(sku: item.sku,
                                            title: item.productDescription,
                                            productImage: item.productImageURL.map { URL(string: $0) }?.map { .url($0) })
            }, sortItems: OrderLineSortKeys.allCases.map { .init(id: $0.rawValue, title: $0.rawValue) })
        }
        .value
    }
    
    func getStatsForClient(clientID: String) async throws -> SpendingBreakdownDisplayable {
    //        let publisher = self.updateSpendingBreakdown(for: clientID)
        //        return publisher
        //            .mapToResultViewModel { response in
        //                switch response {
        //                case .failure(let error): throw error
        //                case .success(let response): return SpendingBreakdownDisplayable(from: response.spendingBreakdown)
        //                }
        //            }
        return try await networking.transactionsControllerJewelleryBoxSpendingBreakdown(clientId: clientID)
            .unwrapDefaultSuccessResponse()
            .mapToFutureViewModel { SpendingBreakdownDisplayable(from: $0.spendingBreakdown) }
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
        let title = stat.title.isEmpty ? Localization.Strings.notAvailable : MKLocalizedString(stat.title, comment: "title of the stat")
        self.init(id: UUID().uuidString,
                  title: title,
                  subtitle: nil,
                  items: stat.items.map {
            let title = $0.title.isEmpty ? Localization.Strings.notAvailable : MKLocalizedString($0.title,
                                                                                                 comment: "title of the stat")
            return SpendingBreakdownDisplayable.GraphItem(title: title,
                                                          subtitle: $0.subtitle,
                                                          color: Color(hex: $0.color),
                                                          value: $0.value)
        })
    }
}
