/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct ClientList: Codable, Equatable {

    let header: ClientListHeader
    let id: String
    let listLevel: ListLevel
    let members: [ClientListMember]?
    let tabs: [TabClientListItem]?
    let title: String?

    enum CodingKeys: String, CodingKey {
        case header = "header"
        case id = "id"
        case listLevel = "listLevel"
        case members = "members"
        case tabs = "tabs"
        case title = "title"
    }

    init(header: ClientListHeader, id: String, listLevel: ListLevel, members: [ClientListMember]? = nil, tabs: [TabClientListItem]? = nil, title: String? = nil) {
        self.header = header
        self.id = id
        self.listLevel = listLevel
        self.members = members
        self.tabs = tabs
        self.title = title
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.header = try container.mkDecode(ClientListHeader.self, forKey: .header)
        self.id = try container.mkDecode(String.self, forKey: .id)
        self.listLevel = try container.mkDecode(ListLevel.self, forKey: .listLevel)
        self.members = try container.mkDecodeIfPresent([ClientListMember].self, forKey: .members)
        self.tabs = try container.mkDecodeIfPresent([TabClientListItem].self, forKey: .tabs)
        self.title = try container.mkDecodeIfPresent(String.self, forKey: .title)
    }
}
