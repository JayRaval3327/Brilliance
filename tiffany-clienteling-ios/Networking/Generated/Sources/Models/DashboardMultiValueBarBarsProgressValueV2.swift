/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct DashboardMultiValueBarBarsProgressValueV2: Codable, Equatable {

    let color: String
    let displayValue: DashboardTranslation
    let name: DashboardTranslation
    let value: Double

    enum CodingKeys: String, CodingKey {
        case color = "color"
        case displayValue = "displayValue"
        case name = "name"
        case value = "value"
    }

    init(color: String, displayValue: DashboardTranslation, name: DashboardTranslation, value: Double) {
        self.color = color
        self.displayValue = displayValue
        self.name = name
        self.value = value
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.color = try container.mkDecode(String.self, forKey: .color)
        self.displayValue = try container.mkDecode(DashboardTranslation.self, forKey: .displayValue)
        self.name = try container.mkDecode(DashboardTranslation.self, forKey: .name)
        self.value = try container.mkDecode(Double.self, forKey: .value)
    }
}
