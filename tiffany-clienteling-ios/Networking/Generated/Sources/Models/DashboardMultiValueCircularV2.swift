/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct DashboardMultiValueCircularV2: Codable, Equatable {

    enum DashboardMultiValueCircularV2Type: String, Codable, Equatable, CaseIterable {
        case multiValueCircular = "multiValueCircular"
    }

    let items: [DashboardMultiValueCircularItemV2]
    let title: DashboardTranslation
    let type: DashboardMultiValueCircularV2Type

    enum CodingKeys: String, CodingKey {
        case items = "items"
        case title = "title"
        case type = "type"
    }

    init(items: [DashboardMultiValueCircularItemV2], title: DashboardTranslation, type: DashboardMultiValueCircularV2Type) {
        self.items = items
        self.title = title
        self.type = type
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.items = try container.mkDecode([DashboardMultiValueCircularItemV2].self, forKey: .items)
        self.title = try container.mkDecode(DashboardTranslation.self, forKey: .title)
        self.type = try container.mkDecode(DashboardMultiValueCircularV2Type.self, forKey: .type)
    }
}
