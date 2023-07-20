/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct DashboardSingleValueBarV2: Codable, Equatable {

    enum DashboardSingleValueBarV2Type: String, Codable, Equatable, CaseIterable {
        case singleValueBar = "singleValueBar"
    }

    let progressBarValue: DashboardSingleValueBarProgressValue
    let subtitle: DashboardTranslation?
    let title: DashboardTranslation
    let type: DashboardSingleValueBarV2Type
    let value: TypedValue

    enum CodingKeys: String, CodingKey {
        case progressBarValue = "progressBarValue"
        case subtitle = "subtitle"
        case title = "title"
        case type = "type"
        case value = "value"
    }

    init(progressBarValue: DashboardSingleValueBarProgressValue, subtitle: DashboardTranslation? = nil, title: DashboardTranslation, type: DashboardSingleValueBarV2Type, value: TypedValue) {
        self.progressBarValue = progressBarValue
        self.subtitle = subtitle
        self.title = title
        self.type = type
        self.value = value
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.progressBarValue = try container.mkDecode(DashboardSingleValueBarProgressValue.self, forKey: .progressBarValue)
        self.subtitle = try container.mkDecodeIfPresent(DashboardTranslation.self, forKey: .subtitle)
        self.title = try container.mkDecode(DashboardTranslation.self, forKey: .title)
        self.type = try container.mkDecode(DashboardSingleValueBarV2Type.self, forKey: .type)
        self.value = try container.mkDecode(TypedValue.self, forKey: .value)
    }
}
