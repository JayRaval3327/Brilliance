// 
//  JewelryBoxViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 04/05/2023.
//

import Combine
import MaisonKit

struct ClientPurchaseDisplayable: Identifiable {
    let id = UUID()
}

struct JewelryBoxDisplayable {
   
    let clientPurchases: [ClientPurchaseDisplayable]
    
    init(clientPurchases: [ClientPurchaseDisplayable]) {
        self.clientPurchases = clientPurchases
    }
    
}

final class JewelryBoxViewModel: ObservableObject {

}
