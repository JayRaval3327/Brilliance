/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct ClientPreferencesTabSectionRecord: Codable, Equatable {

    let editable: Bool
    let recordId: String
    let title: String
    let values: [TypedValue]

    enum CodingKeys: String, CodingKey {
        case editable = "editable"
        case recordId = "recordId"
        case title = "title"
        case values = "values"
    }

    init(editable: Bool, recordId: String, title: String, values: [TypedValue]) {
        self.editable = editable
        self.recordId = recordId
        self.title = title
        self.values = values
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.editable = try container.mkDecode(Bool.self, forKey: .editable)
        self.recordId = try container.mkDecode(String.self, forKey: .recordId)
        self.title = try container.mkDecode(String.self, forKey: .title)
        self.values = try container.mkDecode([TypedValue].self, forKey: .values)
    }
}
