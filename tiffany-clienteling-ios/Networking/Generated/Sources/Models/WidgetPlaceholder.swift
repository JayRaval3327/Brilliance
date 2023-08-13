/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct WidgetPlaceholder: Codable, Equatable {

    enum WidgetPlaceholderType: String, Codable, Equatable, CaseIterable {
        case appointments = "appointments"
        case news = "news"
        case kpis = "kpis"
    }

    let type: WidgetPlaceholderType
    let widgetId: String

    enum CodingKeys: String, CodingKey {
        case type = "type"
        case widgetId = "widgetId"
    }

    init(type: WidgetPlaceholderType, widgetId: String) {
        self.type = type
        self.widgetId = widgetId
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.type = try container.mkDecode(WidgetPlaceholderType.self, forKey: .type)
        self.widgetId = try container.mkDecode(String.self, forKey: .widgetId)
    }
}
