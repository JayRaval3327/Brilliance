/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct ClientOpportunities: Codable, Equatable {

    let opportunities: [ClientOpportunity]?

    enum CodingKeys: String, CodingKey {
        case opportunities = "opportunities"
    }

    init(opportunities: [ClientOpportunity]? = nil) {
        self.opportunities = opportunities
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.opportunities = try container.mkDecodeIfPresent([ClientOpportunity].self, forKey: .opportunities)
    }
}
