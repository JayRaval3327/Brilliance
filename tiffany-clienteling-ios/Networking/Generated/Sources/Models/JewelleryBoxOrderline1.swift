/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct JewelleryBoxOrderline1: Codable, Equatable {

    /// client SF Id
    let clientId: String
    let orderline: [OrderLine1]

    enum CodingKeys: String, CodingKey {
        case clientId = "clientId"
        case orderline = "orderline"
    }

    init(clientId: String, orderline: [OrderLine1]) {
        self.clientId = clientId
        self.orderline = orderline
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.clientId = try container.mkDecode(String.self, forKey: .clientId)
        self.orderline = try container.mkDecode([OrderLine1].self, forKey: .orderline)
    }
}
