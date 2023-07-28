/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct Clients1: Codable, Equatable {

    let clients: [ClientWithSubtitle1]
    let interpretedSearchValue: InterpretedSearchValue?
    /// The `cursor` to be provided for fetching remaining results.
    let nextCursor: String?
    /// Total number of pages for the given result.
    let totalNumberOfPages: Int?

    enum CodingKeys: String, CodingKey {
        case clients = "clients"
        case interpretedSearchValue = "interpretedSearchValue"
        case nextCursor = "next_cursor"
        case totalNumberOfPages = "totalNumberOfPages"
    }

    init(clients: [ClientWithSubtitle1], interpretedSearchValue: InterpretedSearchValue? = nil, nextCursor: String? = nil, totalNumberOfPages: Int? = nil) {
        self.clients = clients
        self.interpretedSearchValue = interpretedSearchValue
        self.nextCursor = nextCursor
        self.totalNumberOfPages = totalNumberOfPages
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.clients = try container.mkDecode([ClientWithSubtitle1].self, forKey: .clients)
        self.interpretedSearchValue = try container.mkDecodeIfPresent(InterpretedSearchValue.self, forKey: .interpretedSearchValue)
        self.nextCursor = try container.mkDecodeIfPresent(String.self, forKey: .nextCursor)
        self.totalNumberOfPages = try container.mkDecodeIfPresent(Int.self, forKey: .totalNumberOfPages)
    }
}
