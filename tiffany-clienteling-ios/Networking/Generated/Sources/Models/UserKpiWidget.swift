/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct UserKpiWidget: Codable, Equatable {

    let nbAppointment: Int
    let nbOutreach: Int
    let nbPurchasingClient: Int

    enum CodingKeys: String, CodingKey {
        case nbAppointment = "nbAppointment"
        case nbOutreach = "nbOutreach"
        case nbPurchasingClient = "nbPurchasingClient"
    }

    init(nbAppointment: Int, nbOutreach: Int, nbPurchasingClient: Int) {
        self.nbAppointment = nbAppointment
        self.nbOutreach = nbOutreach
        self.nbPurchasingClient = nbPurchasingClient
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.nbAppointment = try container.mkDecode(Int.self, forKey: .nbAppointment)
        self.nbOutreach = try container.mkDecode(Int.self, forKey: .nbOutreach)
        self.nbPurchasingClient = try container.mkDecode(Int.self, forKey: .nbPurchasingClient)
    }
}
