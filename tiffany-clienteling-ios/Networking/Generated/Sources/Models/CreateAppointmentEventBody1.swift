/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct CreateAppointmentEventBody1: Codable, Equatable {

    /// Appointment category
    let category: String?
    /// Client id
    let clientId: String?
    /// Comments regarding the appointment
    let comments: String?
    let endTime: ISO8601DateTimeString?
    let startTime: ISO8601DateTimeString?
    /// Store id
    let storeCode: String?
    /// Appointment type
    let type: String?

    enum CodingKeys: String, CodingKey {
        case category = "category"
        case clientId = "clientId"
        case comments = "comments"
        case endTime = "endTime"
        case startTime = "startTime"
        case storeCode = "storeCode"
        case type = "type"
    }

    init(category: String? = nil, clientId: String? = nil, comments: String? = nil, endTime: ISO8601DateTimeString? = nil, startTime: ISO8601DateTimeString? = nil, storeCode: String? = nil, type: String? = nil) {
        self.category = category
        self.clientId = clientId
        self.comments = comments
        self.endTime = endTime
        self.startTime = startTime
        self.storeCode = storeCode
        self.type = type
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.category = try container.mkDecodeIfPresent(String.self, forKey: .category)
        self.clientId = try container.mkDecodeIfPresent(String.self, forKey: .clientId)
        self.comments = try container.mkDecodeIfPresent(String.self, forKey: .comments)
        self.endTime = try container.mkDecodeIfPresent(ISO8601DateTimeString.self, forKey: .endTime)
        self.startTime = try container.mkDecodeIfPresent(ISO8601DateTimeString.self, forKey: .startTime)
        self.storeCode = try container.mkDecodeIfPresent(String.self, forKey: .storeCode)
        self.type = try container.mkDecodeIfPresent(String.self, forKey: .type)
    }
}
