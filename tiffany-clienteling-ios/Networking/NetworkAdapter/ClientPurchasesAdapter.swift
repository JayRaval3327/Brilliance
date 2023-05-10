//
//  ClientPurchasesAdapter.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 09/05/2023.
//

import Foundation
import MaisonKit

protocol ClientPurchasesAdapter {
    func getAllPurchasesForClient(clientId: String) async throws -> JewelryBoxDisplayable
}

extension NetworkAdapter: ClientPurchasesAdapter {
    func getAllPurchasesForClient(clientId: String) async throws -> JewelryBoxDisplayable {
        return JewelryBoxDisplayable(clientPurchases: [])
    }
}
