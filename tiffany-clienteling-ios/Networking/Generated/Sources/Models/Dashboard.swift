/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

/// Dashboard object containing components and filters.

struct Dashboard: Codable, Equatable {

    /// Represent dashboard components build from Salesforce reports.
    let components: [DashboardComponent]
    let title: DashboardTranslation?

    enum CodingKeys: String, CodingKey {
        case components = "components"
        case title = "title"
    }

    init(components: [DashboardComponent], title: DashboardTranslation? = nil) {
        self.components = components
        self.title = title
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.components = try container.mkDecode([DashboardComponent].self, forKey: .components)
        self.title = try container.mkDecodeIfPresent(DashboardTranslation.self, forKey: .title)
    }
}
