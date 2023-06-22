/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct ClientListMembersResponse: Codable, Equatable {

    let result: [ClientListMember]

    enum CodingKeys: String, CodingKey {
        case result = "result"
    }

    init(result: [ClientListMember]) {
        self.result = result
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.result = try container.mkDecode([ClientListMember].self, forKey: .result)
    }
}
