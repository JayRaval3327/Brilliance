/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct WidgetsPlaceholders: Codable, Equatable {

    let widgets: [WidgetPlaceholder]?

    enum CodingKeys: String, CodingKey {
        case widgets = "widgets"
    }

    init(widgets: [WidgetPlaceholder]? = nil) {
        self.widgets = widgets
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.widgets = try container.mkDecodeIfPresent([WidgetPlaceholder].self, forKey: .widgets)
    }
}
