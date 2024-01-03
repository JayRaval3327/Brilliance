/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct InterpretedSearchValue: Codable, Equatable {

    let cRMFieldName: String
    let type: String
    let value: String

    enum CodingKeys: String, CodingKey {
        case cRMFieldName = "CRMFieldName"
        case type = "type"
        case value = "value"
    }

    init(cRMFieldName: String, type: String, value: String) {
        self.cRMFieldName = cRMFieldName
        self.type = type
        self.value = value
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.cRMFieldName = try container.mkDecode(String.self, forKey: .cRMFieldName)
        self.type = try container.mkDecode(String.self, forKey: .type)
        self.value = try container.mkDecode(String.self, forKey: .value)
    }
}
