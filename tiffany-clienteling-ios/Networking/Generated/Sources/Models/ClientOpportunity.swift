/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct ClientOpportunity: Codable, Equatable {

    let advisor: Advisor?
    let amount: Price?
    let client: ClientOpportunityInfo?
    let closeDate: UTCDate
    let createdDate: ISO8601DateTimeString?
    let description: String?
    let id: String
    let lostReason: String?
    let name: String
    let skuImages: [String]?
    let stageName: String?
    let type: String?

    enum CodingKeys: String, CodingKey {
        case advisor = "advisor"
        case amount = "amount"
        case client = "client"
        case closeDate = "closeDate"
        case createdDate = "createdDate"
        case description = "description"
        case id = "id"
        case lostReason = "lostReason"
        case name = "name"
        case skuImages = "skuImages"
        case stageName = "stageName"
        case type = "type"
    }

    init(advisor: Advisor? = nil, amount: Price? = nil, client: ClientOpportunityInfo? = nil, closeDate: UTCDate, createdDate: ISO8601DateTimeString? = nil, description: String? = nil, id: String, lostReason: String? = nil, name: String, skuImages: [String]? = nil, stageName: String? = nil, type: String? = nil) {
        self.advisor = advisor
        self.amount = amount
        self.client = client
        self.closeDate = closeDate
        self.createdDate = createdDate
        self.description = description
        self.id = id
        self.lostReason = lostReason
        self.name = name
        self.skuImages = skuImages
        self.stageName = stageName
        self.type = type
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.advisor = try container.mkDecodeIfPresent(Advisor.self, forKey: .advisor)
        self.amount = try container.mkDecodeIfPresent(Price.self, forKey: .amount)
        self.client = try container.mkDecodeIfPresent(ClientOpportunityInfo.self, forKey: .client)
        self.closeDate = try container.mkDecode(UTCDate.self, forKey: .closeDate)
        self.createdDate = try container.mkDecodeIfPresent(ISO8601DateTimeString.self, forKey: .createdDate)
        self.description = try container.mkDecodeIfPresent(String.self, forKey: .description)
        self.id = try container.mkDecode(String.self, forKey: .id)
        self.lostReason = try container.mkDecodeIfPresent(String.self, forKey: .lostReason)
        self.name = try container.mkDecode(String.self, forKey: .name)
        self.skuImages = try container.mkDecodeIfPresent([String].self, forKey: .skuImages)
        self.stageName = try container.mkDecodeIfPresent(String.self, forKey: .stageName)
        self.type = try container.mkDecodeIfPresent(String.self, forKey: .type)
    }
}
