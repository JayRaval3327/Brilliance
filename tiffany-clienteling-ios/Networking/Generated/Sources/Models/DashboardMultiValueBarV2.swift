/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct DashboardMultiValueBarV2: Codable, Equatable {

    enum DashboardMultiValueBarV2Type: String, Codable, Equatable, CaseIterable {
        case multiValueBar = "multiValueBar"
    }

    let bars: [DashboardMultiValueBarBarsV2]
    let title: DashboardTranslation
    let type: DashboardMultiValueBarV2Type
    let value: DashboardTranslation

    enum CodingKeys: String, CodingKey {
        case bars = "bars"
        case title = "title"
        case type = "type"
        case value = "value"
    }

    init(bars: [DashboardMultiValueBarBarsV2], title: DashboardTranslation, type: DashboardMultiValueBarV2Type, value: DashboardTranslation) {
        self.bars = bars
        self.title = title
        self.type = type
        self.value = value
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.bars = try container.mkDecode([DashboardMultiValueBarBarsV2].self, forKey: .bars)
        self.title = try container.mkDecode(DashboardTranslation.self, forKey: .title)
        self.type = try container.mkDecode(DashboardMultiValueBarV2Type.self, forKey: .type)
        self.value = try container.mkDecode(DashboardTranslation.self, forKey: .value)
    }
}
