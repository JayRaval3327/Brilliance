/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct ClientOpportunityInfo: Codable, Equatable {

    let id: String
    let isContactable: Bool
    let name: String

    enum CodingKeys: String, CodingKey {
        case id = "id"
        case isContactable = "isContactable"
        case name = "name"
    }

    init(id: String, isContactable: Bool, name: String) {
        self.id = id
        self.isContactable = isContactable
        self.name = name
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.mkDecode(String.self, forKey: .id)
        self.isContactable = try container.mkDecode(Bool.self, forKey: .isContactable)
        self.name = try container.mkDecode(String.self, forKey: .name)
    }
}
