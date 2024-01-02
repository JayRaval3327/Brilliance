/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct ClientListMember: Codable, Equatable {

    let advisorId: String?
    let clientId: String
    let clientListMemberId: String?
    let clientName: String?
    let contactable: Bool?
    /// Additional fields depending on search.
    let detailsFields: [TypedValue]?
    let email: String?
    let labels: [ClientLabel]
    let phone: String?
    let segments: [String]
    /// This field will be the first entry in detailsFields.
    let subtitle: TypedValue?
    let unassigned: UnassignedTags?

    enum CodingKeys: String, CodingKey {
        case advisorId = "advisorId"
        case clientId = "clientId"
        case clientListMemberId = "clientListMemberId"
        case clientName = "clientName"
        case contactable = "contactable"
        case detailsFields = "detailsFields"
        case email = "email"
        case labels = "labels"
        case phone = "phone"
        case segments = "segments"
        case subtitle = "subtitle"
        case unassigned = "unassigned"
    }

    init(advisorId: String? = nil, clientId: String, clientListMemberId: String? = nil, clientName: String? = nil, contactable: Bool? = nil, detailsFields: [TypedValue]? = nil, email: String? = nil, labels: [ClientLabel], phone: String? = nil, segments: [String], subtitle: TypedValue? = nil, unassigned: UnassignedTags? = nil) {
        self.advisorId = advisorId
        self.clientId = clientId
        self.clientListMemberId = clientListMemberId
        self.clientName = clientName
        self.contactable = contactable
        self.detailsFields = detailsFields
        self.email = email
        self.labels = labels
        self.phone = phone
        self.segments = segments
        self.subtitle = subtitle
        self.unassigned = unassigned
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.advisorId = try container.mkDecodeIfPresent(String.self, forKey: .advisorId)
        self.clientId = try container.mkDecode(String.self, forKey: .clientId)
        self.clientListMemberId = try container.mkDecodeIfPresent(String.self, forKey: .clientListMemberId)
        self.clientName = try container.mkDecodeIfPresent(String.self, forKey: .clientName)
        self.contactable = try container.mkDecodeIfPresent(Bool.self, forKey: .contactable)
        self.detailsFields = try container.mkDecodeIfPresent([TypedValue].self, forKey: .detailsFields)
        self.email = try container.mkDecodeIfPresent(String.self, forKey: .email)
        self.labels = try container.mkDecode([ClientLabel].self, forKey: .labels)
        self.phone = try container.mkDecodeIfPresent(String.self, forKey: .phone)
        self.segments = try container.mkDecode([String].self, forKey: .segments)
        self.subtitle = try container.mkDecodeIfPresent(TypedValue.self, forKey: .subtitle)
        self.unassigned = try container.mkDecodeIfPresent(UnassignedTags.self, forKey: .unassigned)
    }
}
