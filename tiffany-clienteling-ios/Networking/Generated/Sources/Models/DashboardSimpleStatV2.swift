/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct DashboardSimpleStatV2: Codable, Equatable {

    enum DashboardSimpleStatV2Type: String, Codable, Equatable, CaseIterable {
        case simpleStat = "simpleStat"
    }

    let subtitle: DashboardTranslation?
    let title: DashboardTranslation
    let type: DashboardSimpleStatV2Type
    let value: TypedValue

    enum CodingKeys: String, CodingKey {
        case subtitle = "subtitle"
        case title = "title"
        case type = "type"
        case value = "value"
    }

    init(subtitle: DashboardTranslation? = nil, title: DashboardTranslation, type: DashboardSimpleStatV2Type, value: TypedValue) {
        self.subtitle = subtitle
        self.title = title
        self.type = type
        self.value = value
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.subtitle = try container.mkDecodeIfPresent(DashboardTranslation.self, forKey: .subtitle)
        self.title = try container.mkDecode(DashboardTranslation.self, forKey: .title)
        self.type = try container.mkDecode(DashboardSimpleStatV2Type.self, forKey: .type)
        self.value = try container.mkDecode(TypedValue.self, forKey: .value)
    }
}
