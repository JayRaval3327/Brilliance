/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct OutreachReasonsResponse: Codable, Equatable {

    let reasons: [OutreachReasons]

    enum CodingKeys: String, CodingKey {
        case reasons = "reasons"
    }

    init(reasons: [OutreachReasons]) {
        self.reasons = reasons
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.reasons = try container.mkDecode([OutreachReasons].self, forKey: .reasons)
    }
}
