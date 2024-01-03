/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct ClientListJSendSuccessClientListJSendSuccessPluginResponseClientListJSendSuccessPluginResponseCommonQueryResultClientListJSendSuccessPluginResponseCommonQueryResultClientListWithPagination: Codable, Equatable {

    let header: ClientListHeader
    let id: String
    let isEditable: Bool
    let listLevel: ListLevel
    let members: [ClientListMember]?
    /// The `cursor` to be provided for fetching remaining results.
    let nextCursor: String?
    let status: ListStatus?
    let tabs: [TabClientListItem]?
    let title: String?
    /// Total number of clients for the given list
    let totalMembers: Int?

    enum CodingKeys: String, CodingKey {
        case header = "header"
        case id = "id"
        case isEditable = "isEditable"
        case listLevel = "listLevel"
        case members = "members"
        case nextCursor = "next_cursor"
        case status = "status"
        case tabs = "tabs"
        case title = "title"
        case totalMembers = "totalMembers"
    }

    init(header: ClientListHeader, id: String, isEditable: Bool, listLevel: ListLevel, members: [ClientListMember]? = nil, nextCursor: String? = nil, status: ListStatus? = nil, tabs: [TabClientListItem]? = nil, title: String? = nil, totalMembers: Int? = nil) {
        self.header = header
        self.id = id
        self.isEditable = isEditable
        self.listLevel = listLevel
        self.members = members
        self.nextCursor = nextCursor
        self.status = status
        self.tabs = tabs
        self.title = title
        self.totalMembers = totalMembers
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.header = try container.mkDecode(ClientListHeader.self, forKey: .header)
        self.id = try container.mkDecode(String.self, forKey: .id)
        self.isEditable = try container.mkDecode(Bool.self, forKey: .isEditable)
        self.listLevel = try container.mkDecode(ListLevel.self, forKey: .listLevel)
        self.members = try container.mkDecodeIfPresent([ClientListMember].self, forKey: .members)
        self.nextCursor = try container.mkDecodeIfPresent(String.self, forKey: .nextCursor)
        self.status = try container.mkDecodeIfPresent(ListStatus.self, forKey: .status)
        self.tabs = try container.mkDecodeIfPresent([TabClientListItem].self, forKey: .tabs)
        self.title = try container.mkDecodeIfPresent(String.self, forKey: .title)
        self.totalMembers = try container.mkDecodeIfPresent(Int.self, forKey: .totalMembers)
    }
}
