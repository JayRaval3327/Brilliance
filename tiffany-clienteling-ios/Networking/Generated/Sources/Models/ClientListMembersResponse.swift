/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct ClientListMembersResponse: Codable, Equatable {

    let nextCursor: String?
    let result: [ClientListMember]
    let totalMembers: Double?

    enum CodingKeys: String, CodingKey {
        case nextCursor = "next_cursor"
        case result = "result"
        case totalMembers = "totalMembers"
    }

    init(nextCursor: String? = nil, result: [ClientListMember], totalMembers: Double? = nil) {
        self.nextCursor = nextCursor
        self.result = result
        self.totalMembers = totalMembers
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.nextCursor = try container.mkDecodeIfPresent(String.self, forKey: .nextCursor)
        self.result = try container.mkDecode([ClientListMember].self, forKey: .result)
        self.totalMembers = try container.mkDecodeIfPresent(Double.self, forKey: .totalMembers)
    }
}
