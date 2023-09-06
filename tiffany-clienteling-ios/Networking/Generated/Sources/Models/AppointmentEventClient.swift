/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct AppointmentEventClient: Codable, Equatable {

    /// Client's id.
    let id: String
    /// True if client spend more than 10K
    let is10kSpend: Bool
    /// Client's full name.
    let name: String

    enum CodingKeys: String, CodingKey {
        case id = "id"
        case is10kSpend = "is10kSpend"
        case name = "name"
    }

    init(id: String, is10kSpend: Bool, name: String) {
        self.id = id
        self.is10kSpend = is10kSpend
        self.name = name
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.mkDecode(String.self, forKey: .id)
        self.is10kSpend = try container.mkDecode(Bool.self, forKey: .is10kSpend)
        self.name = try container.mkDecode(String.self, forKey: .name)
    }
}
