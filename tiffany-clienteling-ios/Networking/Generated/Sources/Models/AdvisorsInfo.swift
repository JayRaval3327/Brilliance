/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct AdvisorsInfo: Codable, Equatable {

    let advisors: [Advisor]

    enum CodingKeys: String, CodingKey {
        case advisors = "advisors"
    }

    init(advisors: [Advisor]) {
        self.advisors = advisors
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.advisors = try container.mkDecode([Advisor].self, forKey: .advisors)
    }
}
