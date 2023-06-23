/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct ClientListFilter: Codable, Equatable {

    let fieldApi: String?
    let isActive: Bool?
    let isMulti: Bool?
    let label: String?
    let objectName: String?

    enum CodingKeys: String, CodingKey {
        case fieldApi = "fieldApi"
        case isActive = "isActive"
        case isMulti = "isMulti"
        case label = "label"
        case objectName = "objectName"
    }

    init(fieldApi: String? = nil, isActive: Bool? = nil, isMulti: Bool? = nil, label: String? = nil, objectName: String? = nil) {
        self.fieldApi = fieldApi
        self.isActive = isActive
        self.isMulti = isMulti
        self.label = label
        self.objectName = objectName
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.fieldApi = try container.mkDecodeIfPresent(String.self, forKey: .fieldApi)
        self.isActive = try container.mkDecodeIfPresent(Bool.self, forKey: .isActive)
        self.isMulti = try container.mkDecodeIfPresent(Bool.self, forKey: .isMulti)
        self.label = try container.mkDecodeIfPresent(String.self, forKey: .label)
        self.objectName = try container.mkDecodeIfPresent(String.self, forKey: .objectName)
    }
}
