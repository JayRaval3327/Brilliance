/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct TimelineOpportunityEntry: Codable, Equatable {

    enum TimelineOpportunityEntryType: String, Codable, Equatable, CaseIterable {
        case opportunity = "opportunity"
    }

    let advisor: Advisor?
    let amount: Price?
    let client: Client?
    let closeDate: UTCDate
    let createdDate: ISO8601DateTimeString?
    let description: String?
    let id: String
    let lostReason: String?
    let opportunityType: String?
    let skuImages: [String]?
    let stageName: String?
    let title: String
    let type: TimelineOpportunityEntryType?

    enum CodingKeys: String, CodingKey {
        case advisor = "advisor"
        case amount = "amount"
        case client = "client"
        case closeDate = "closeDate"
        case createdDate = "createdDate"
        case description = "description"
        case id = "id"
        case lostReason = "lostReason"
        case opportunityType = "opportunityType"
        case skuImages = "skuImages"
        case stageName = "stageName"
        case title = "title"
        case type = "type"
    }

    init(advisor: Advisor? = nil, amount: Price? = nil, client: Client? = nil, closeDate: UTCDate, createdDate: ISO8601DateTimeString? = nil, description: String? = nil, id: String, lostReason: String? = nil, opportunityType: String? = nil, skuImages: [String]? = nil, stageName: String? = nil, title: String, type: TimelineOpportunityEntryType? = nil) {
        self.advisor = advisor
        self.amount = amount
        self.client = client
        self.closeDate = closeDate
        self.createdDate = createdDate
        self.description = description
        self.id = id
        self.lostReason = lostReason
        self.opportunityType = opportunityType
        self.skuImages = skuImages
        self.stageName = stageName
        self.title = title
        self.type = type
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.advisor = try container.mkDecodeIfPresent(Advisor.self, forKey: .advisor)
        self.amount = try container.mkDecodeIfPresent(Price.self, forKey: .amount)
        self.client = try container.mkDecodeIfPresent(Client.self, forKey: .client)
        self.closeDate = try container.mkDecode(UTCDate.self, forKey: .closeDate)
        self.createdDate = try container.mkDecodeIfPresent(ISO8601DateTimeString.self, forKey: .createdDate)
        self.description = try container.mkDecodeIfPresent(String.self, forKey: .description)
        self.id = try container.mkDecode(String.self, forKey: .id)
        self.lostReason = try container.mkDecodeIfPresent(String.self, forKey: .lostReason)
        self.opportunityType = try container.mkDecodeIfPresent(String.self, forKey: .opportunityType)
        self.skuImages = try container.mkDecodeIfPresent([String].self, forKey: .skuImages)
        self.stageName = try container.mkDecodeIfPresent(String.self, forKey: .stageName)
        self.title = try container.mkDecode(String.self, forKey: .title)
        self.type = try container.mkDecodeIfPresent(TimelineOpportunityEntryType.self, forKey: .type)
    }
}
