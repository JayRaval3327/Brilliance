/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct DashboardMultiValueBar: Codable, Equatable {

    enum DashboardMultiValueBarType: String, Codable, Equatable, CaseIterable {
        case multiValueBar = "multiValueBar"
    }

    let bars: [DashboardMultiValueBarBars]
    let title: String
    let type: DashboardMultiValueBarType
    let value: TypedValue

    enum CodingKeys: String, CodingKey {
        case bars = "bars"
        case title = "title"
        case type = "type"
        case value = "value"
    }

    init(bars: [DashboardMultiValueBarBars], title: String, type: DashboardMultiValueBarType, value: TypedValue) {
        self.bars = bars
        self.title = title
        self.type = type
        self.value = value
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.bars = try container.mkDecode([DashboardMultiValueBarBars].self, forKey: .bars)
        self.title = try container.mkDecode(String.self, forKey: .title)
        self.type = try container.mkDecode(DashboardMultiValueBarType.self, forKey: .type)
        self.value = try container.mkDecode(TypedValue.self, forKey: .value)
    }
}
