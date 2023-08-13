/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct UserKpisWidget: Codable, Equatable {

    enum UserKpisWidgetType: String, Codable, Equatable, CaseIterable {
        case kpis = "kpis"
    }

    let type: UserKpisWidgetType?
    let userKpis: [TypedValue]

    enum CodingKeys: String, CodingKey {
        case type = "type"
        case userKpis = "userKpis"
    }

    init(type: UserKpisWidgetType? = nil, userKpis: [TypedValue]) {
        self.type = type
        self.userKpis = userKpis
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.type = try container.mkDecodeIfPresent(UserKpisWidgetType.self, forKey: .type)
        self.userKpis = try container.mkDecode([TypedValue].self, forKey: .userKpis)
    }
}
