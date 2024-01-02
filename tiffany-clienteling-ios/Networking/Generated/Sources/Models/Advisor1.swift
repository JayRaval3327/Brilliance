/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct Advisor1: Codable, Equatable {

    /// URI of the advisor's avatar image
    let avatar: URL?
    /// Advisor's id.
    let id: String
    /// Advisor's full name.
    let name: String

    enum CodingKeys: String, CodingKey {
        case avatar = "avatar"
        case id = "id"
        case name = "name"
    }

    init(avatar: URL? = nil, id: String, name: String) {
        self.avatar = avatar
        self.id = id
        self.name = name
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.avatar = try container.mkDecodeIfPresent(URL.self, forKey: .avatar)
        self.id = try container.mkDecode(String.self, forKey: .id)
        self.name = try container.mkDecode(String.self, forKey: .name)
    }
}
