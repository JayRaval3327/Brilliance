/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct ClientOpportunity: Codable, Equatable {

    let amount: Double?
    let closeDate: UTCDate
    let description: String?
    let id: String
    let lostReason: String?
    let name: String
    let stageName: String?
    let type: String?

    enum CodingKeys: String, CodingKey {
        case amount = "amount"
        case closeDate = "closeDate"
        case description = "description"
        case id = "id"
        case lostReason = "lostReason"
        case name = "name"
        case stageName = "stageName"
        case type = "type"
    }

    init(amount: Double? = nil, closeDate: UTCDate, description: String? = nil, id: String, lostReason: String? = nil, name: String, stageName: String? = nil, type: String? = nil) {
        self.amount = amount
        self.closeDate = closeDate
        self.description = description
        self.id = id
        self.lostReason = lostReason
        self.name = name
        self.stageName = stageName
        self.type = type
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.amount = try container.mkDecodeIfPresent(Double.self, forKey: .amount)
        self.closeDate = try container.mkDecode(UTCDate.self, forKey: .closeDate)
        self.description = try container.mkDecodeIfPresent(String.self, forKey: .description)
        self.id = try container.mkDecode(String.self, forKey: .id)
        self.lostReason = try container.mkDecodeIfPresent(String.self, forKey: .lostReason)
        self.name = try container.mkDecode(String.self, forKey: .name)
        self.stageName = try container.mkDecodeIfPresent(String.self, forKey: .stageName)
        self.type = try container.mkDecodeIfPresent(String.self, forKey: .type)
    }
}
