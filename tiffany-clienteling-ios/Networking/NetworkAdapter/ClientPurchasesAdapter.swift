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
    func getStatsForClient(clientId: String) async throws -> [SpendingBreakdownItem]
}

extension NetworkAdapter: ClientPurchasesAdapter {
    func getAllPurchasesForClient(filters: [JewelryBoxDisplayable.Filter], clientId: String) async throws -> JewelryBoxDisplayable {
        return JewelryBoxDisplayable(filters: [], purchases: [])
    }
    
    func getStatsForClient(clientId: String) async throws -> [SpendingBreakdownItem] {
        return [SpendingBreakdownItem(familyDescription: "Necklaces", totalAmount: 1, amountPercent: 52),
                SpendingBreakdownItem(familyDescription: "Rings", totalAmount: 4, amountPercent: 32),
                SpendingBreakdownItem(familyDescription: "Other", totalAmount: 5, amountPercent: 16)]
    }
}
