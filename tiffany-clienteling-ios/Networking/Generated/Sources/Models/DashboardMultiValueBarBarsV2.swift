/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct DashboardMultiValueBarBarsV2: Codable, Equatable {

    let progressBarValues: [DashboardMultiValueBarBarsProgressValueV2]
    let title: DashboardTranslation

    enum CodingKeys: String, CodingKey {
        case progressBarValues = "progressBarValues"
        case title = "title"
    }

    init(progressBarValues: [DashboardMultiValueBarBarsProgressValueV2], title: DashboardTranslation) {
        self.progressBarValues = progressBarValues
        self.title = title
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.progressBarValues = try container.mkDecode([DashboardMultiValueBarBarsProgressValueV2].self, forKey: .progressBarValues)
        self.title = try container.mkDecode(DashboardTranslation.self, forKey: .title)
    }
}
