/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct ClientListMember: Codable, Equatable {

    let advisorId: String?
    let clientId: String
    let clientListMemberId: String?
    let clientName: String?
    /// Additional fields depending on search.
    let detailsFields: [TypedValue]?
    let email: String?
    let phone: String?
    let segments: [String]
    /// This field will be the first entry in detailsFields.
    let subtitle: TypedValue?

    enum CodingKeys: String, CodingKey {
        case advisorId = "advisorId"
        case clientId = "clientId"
        case clientListMemberId = "clientListMemberId"
        case clientName = "clientName"
        case detailsFields = "detailsFields"
        case email = "email"
        case phone = "phone"
        case segments = "segments"
        case subtitle = "subtitle"
    }

    init(advisorId: String? = nil, clientId: String, clientListMemberId: String? = nil, clientName: String? = nil, detailsFields: [TypedValue]? = nil, email: String? = nil, phone: String? = nil, segments: [String], subtitle: TypedValue? = nil) {
        self.advisorId = advisorId
        self.clientId = clientId
        self.clientListMemberId = clientListMemberId
        self.clientName = clientName
        self.detailsFields = detailsFields
        self.email = email
        self.phone = phone
        self.segments = segments
        self.subtitle = subtitle
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.advisorId = try container.mkDecodeIfPresent(String.self, forKey: .advisorId)
        self.clientId = try container.mkDecode(String.self, forKey: .clientId)
        self.clientListMemberId = try container.mkDecodeIfPresent(String.self, forKey: .clientListMemberId)
        self.clientName = try container.mkDecodeIfPresent(String.self, forKey: .clientName)
        self.detailsFields = try container.mkDecodeIfPresent([TypedValue].self, forKey: .detailsFields)
        self.email = try container.mkDecodeIfPresent(String.self, forKey: .email)
        self.phone = try container.mkDecodeIfPresent(String.self, forKey: .phone)
        self.segments = try container.mkDecode([String].self, forKey: .segments)
        self.subtitle = try container.mkDecodeIfPresent(TypedValue.self, forKey: .subtitle)
    }
}
