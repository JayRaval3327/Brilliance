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
    func getAllPurchasesForClient(filters: [JewelryBoxDisplayable.Filter], clientId: String) async throws -> JewelryBoxDisplayable
    func getStatsForClient(clientId: String) async throws -> JewelryBoxBreakdonDisplayable
}

extension NetworkAdapter: ClientPurchasesAdapter {
    func getAllPurchasesForClient(filters: [JewelryBoxDisplayable.Filter], clientId: String) async throws -> JewelryBoxDisplayable {
        return JewelryBoxDisplayable(filters: [], purchases: [])
    }
    
    func getStatsForClient(clientId: String) async throws -> JewelryBoxBreakdonDisplayable {
        let colors: [Color] = [ .red, .blue, .green, .yellow, .brown]
        let colorItems = ["US", "Africa", "Israel"].enumerated().map { SelectionListItem(id: $1, title: $1, content: .color(colors[$0])) }
        let items = (0..<5).map { SelectionListItem(id: "\($0)", title: "US", content: .image(.url(URL(string: "https://upload.wikimedia.org/wikipedia/en/thumb/a/a4/Flag_of_the_United_States.svg/255px-Flag_of_the_United_States.svg.png")!))) }
        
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
                        items: items))
        ])
    }
}

