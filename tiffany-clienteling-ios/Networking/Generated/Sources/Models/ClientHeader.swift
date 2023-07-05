/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct ClientHeader: Codable, Equatable {

    let advisorId: String?
    let basicInfo: [TypedValue]?
    let clientId: String
    /// In some localities (like Japan), client can have a local name (firstname + lastname)
    let clientLocalName: String?
    let clientName: String
    let clientNumber: String?
    let labels: [ClientLabel]?
    let storeId: String?
    let unassigned: Bool?

    enum CodingKeys: String, CodingKey {
        case advisorId = "advisorId"
        case basicInfo = "basicInfo"
        case clientId = "clientId"
        case clientLocalName = "clientLocalName"
        case clientName = "clientName"
        case clientNumber = "clientNumber"
        case labels = "labels"
        case storeId = "storeId"
        case unassigned = "unassigned"
    }

    init(advisorId: String? = nil, basicInfo: [TypedValue]? = nil, clientId: String, clientLocalName: String? = nil, clientName: String, clientNumber: String? = nil, labels: [ClientLabel]? = nil, storeId: String? = nil, unassigned: Bool? = nil) {
        self.advisorId = advisorId
        self.basicInfo = basicInfo
        self.clientId = clientId
        self.clientLocalName = clientLocalName
        self.clientName = clientName
        self.clientNumber = clientNumber
        self.labels = labels
        self.storeId = storeId
        self.unassigned = unassigned
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.advisorId = try container.mkDecodeIfPresent(String.self, forKey: .advisorId)
        self.basicInfo = try container.mkDecodeIfPresent([TypedValue].self, forKey: .basicInfo)
        self.clientId = try container.mkDecode(String.self, forKey: .clientId)
        self.clientLocalName = try container.mkDecodeIfPresent(String.self, forKey: .clientLocalName)
        self.clientName = try container.mkDecode(String.self, forKey: .clientName)
        self.clientNumber = try container.mkDecodeIfPresent(String.self, forKey: .clientNumber)
        self.labels = try container.mkDecodeIfPresent([ClientLabel].self, forKey: .labels)
        self.storeId = try container.mkDecodeIfPresent(String.self, forKey: .storeId)
        self.unassigned = try container.mkDecodeIfPresent(Bool.self, forKey: .unassigned)
    }
}
