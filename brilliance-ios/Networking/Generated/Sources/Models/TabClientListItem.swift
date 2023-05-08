/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// The item representing each tab of the client list view with its content.

struct TabClientListItem: Codable, Equatable {

    /// The id of the current tab
    let id: String
    let members: [ClientListMember]
    /// The `cursor` to be provided for fetching remaining results.
    let nextCursor: String?
    /// The translation key of the title of the tab
    let title: String
    /// Total number of clients that belong to this tab
    let totalMembers: Int?

    enum CodingKeys: String, CodingKey {
        case id = "id"
        case members = "members"
        case nextCursor = "nextCursor"
        case title = "title"
        case totalMembers = "totalMembers"
    }

    init(id: String, members: [ClientListMember], nextCursor: String? = nil, title: String, totalMembers: Int? = nil) {
        self.id = id
        self.members = members
        self.nextCursor = nextCursor
        self.title = title
        self.totalMembers = totalMembers
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.mkDecode(String.self, forKey: .id)
        self.members = try container.mkDecode([ClientListMember].self, forKey: .members)
        self.nextCursor = try container.mkDecodeIfPresent(String.self, forKey: .nextCursor)
        self.title = try container.mkDecode(String.self, forKey: .title)
        self.totalMembers = try container.mkDecodeIfPresent(Int.self, forKey: .totalMembers)
    }
}
