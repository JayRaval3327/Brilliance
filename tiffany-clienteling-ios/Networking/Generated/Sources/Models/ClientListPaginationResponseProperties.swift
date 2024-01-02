/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct ClientListPaginationResponseProperties: Codable, Equatable {

    /// The `cursor` to be provided for fetching remaining results.
    let nextCursor: String?
    /// Total number of clients for the given list
    let totalMembers: Int?

    enum CodingKeys: String, CodingKey {
        case nextCursor = "next_cursor"
        case totalMembers = "totalMembers"
    }

    init(nextCursor: String? = nil, totalMembers: Int? = nil) {
        self.nextCursor = nextCursor
        self.totalMembers = totalMembers
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.nextCursor = try container.mkDecodeIfPresent(String.self, forKey: .nextCursor)
        self.totalMembers = try container.mkDecodeIfPresent(Int.self, forKey: .totalMembers)
    }
}
