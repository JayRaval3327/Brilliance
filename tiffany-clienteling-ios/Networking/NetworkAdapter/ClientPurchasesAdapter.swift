//
//  ClientPurchasesAdapter.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 09/05/2023.
//

import Foundation
import MaisonKit

protocol ClientPurchasesAdapter {
    func getAllPurchasesForClient(filters: [JewelryBoxDisplayable.Filter], clientId: String) async throws -> JewelryBoxDisplayable
    func getStatsForClient(clientId: String) async throws -> JewelryBoxBreakdonDisplayable
}

extension NetworkAdapter: ClientPurchasesAdapter {
    func getAllPurchasesForClient(filters: [JewelryBoxDisplayable.Filter], clientId: String) async throws -> JewelryBoxDisplayable {
        return JewelryBoxDisplayable(filters: [], purchases: [])
    }
    
    func getStatsForClient(clientId: String) async throws -> JewelryBoxBreakdonDisplayable {
        return JewelryBoxBreakdonDisplayable(cards: [
            .graph(.init(id: "graph",
                         title: "Purchases",
                         subtitle: "All Categories", items: [
                            .init(title: "Necklases", subtitle: "52%", value: 1),
                            .init(title: "Rings", subtitle: "32%", value: 4),
                            .init(title: "Other", subtitle: "16%", value: 5)
                         ])),
            .list(.init(id: "list",
                        title: "Countries Customer Shopped",
                        subtitle: "Countries Breakdown",
                        items: ["US", "Africa", "Israel"].map { .init(id: $0, title: $0) }))
        ])
    }
}

