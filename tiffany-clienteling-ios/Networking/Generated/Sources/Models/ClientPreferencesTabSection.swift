/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct ClientPreferencesTabSection: Codable, Equatable {

    let createable: Bool
    let description: String?
    let recordTypeId: String
    let records: [ClientPreferencesTabSectionRecord]
    let title: String?

    enum CodingKeys: String, CodingKey {
        case createable = "createable"
        case description = "description"
        case recordTypeId = "recordTypeId"
        case records = "records"
        case title = "title"
    }

    init(createable: Bool, description: String? = nil, recordTypeId: String, records: [ClientPreferencesTabSectionRecord], title: String? = nil) {
        self.createable = createable
        self.description = description
        self.recordTypeId = recordTypeId
        self.records = records
        self.title = title
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.createable = try container.mkDecode(Bool.self, forKey: .createable)
        self.description = try container.mkDecodeIfPresent(String.self, forKey: .description)
        self.recordTypeId = try container.mkDecode(String.self, forKey: .recordTypeId)
        self.records = try container.mkDecode([ClientPreferencesTabSectionRecord].self, forKey: .records)
        self.title = try container.mkDecodeIfPresent(String.self, forKey: .title)
    }
}
