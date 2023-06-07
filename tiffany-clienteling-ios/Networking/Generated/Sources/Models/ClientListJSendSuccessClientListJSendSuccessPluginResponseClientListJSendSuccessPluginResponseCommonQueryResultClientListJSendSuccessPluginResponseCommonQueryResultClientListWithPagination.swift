/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct ClientListJSendSuccessClientListJSendSuccessPluginResponseClientListJSendSuccessPluginResponseCommonQueryResultClientListJSendSuccessPluginResponseCommonQueryResultClientListWithPagination: Codable, Equatable {

    let header: ClientListHeader
    let id: String
    let members: [ClientListMember]
    /// The `cursor` to be provided for fetching remaining results.
    let nextCursor: String?
    let tabs: [TabClientListItem]?
    /// Total number of clients for the given list
    let totalMembers: Int?

    enum CodingKeys: String, CodingKey {
        case header = "header"
        case id = "id"
        case members = "members"
        case nextCursor = "next_cursor"
        case tabs = "tabs"
        case totalMembers = "totalMembers"
    }

    init(header: ClientListHeader, id: String, members: [ClientListMember], nextCursor: String? = nil, tabs: [TabClientListItem]? = nil, totalMembers: Int? = nil) {
        self.header = header
        self.id = id
        self.members = members
        self.nextCursor = nextCursor
        self.tabs = tabs
        self.totalMembers = totalMembers
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.header = try container.mkDecode(ClientListHeader.self, forKey: .header)
        self.id = try container.mkDecode(String.self, forKey: .id)
        self.members = try container.mkDecode([ClientListMember].self, forKey: .members)
        self.nextCursor = try container.mkDecodeIfPresent(String.self, forKey: .nextCursor)
        self.tabs = try container.mkDecodeIfPresent([TabClientListItem].self, forKey: .tabs)
        self.totalMembers = try container.mkDecodeIfPresent(Int.self, forKey: .totalMembers)
    }
}
