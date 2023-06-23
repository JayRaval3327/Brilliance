/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// Dashboard object containing components and filters.

struct Dashboard: Codable, Equatable {

    /// Represent dashboard components build from Salesforce reports.
    let components: [DashboardComponent]
    /// Dashboard translated title
    let title: String?

    enum CodingKeys: String, CodingKey {
        case components = "components"
        case title = "title"
    }

    init(components: [DashboardComponent], title: String? = nil) {
        self.components = components
        self.title = title
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.components = try container.mkDecode([DashboardComponent].self, forKey: .components)
        self.title = try container.mkDecodeIfPresent(String.self, forKey: .title)
    }
}
