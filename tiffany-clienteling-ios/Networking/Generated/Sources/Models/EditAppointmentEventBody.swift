/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct EditAppointmentEventBody: Codable, Equatable {

    let appointmentAttendanceStatus: AppointmentAttendanceStatus?
    let category: AppointmentEventCategory?
    /// Client id
    let clientId: String?
    /// Comments regarding the appointment
    let comments: String?
    let endTime: ISO8601DateTimeString?
    let startTime: ISO8601DateTimeString?
    /// Store id
    let storeCode: String?
    let type: ChannelKey?

    enum CodingKeys: String, CodingKey {
        case appointmentAttendanceStatus = "appointmentAttendanceStatus"
        case category = "category"
        case clientId = "clientId"
        case comments = "comments"
        case endTime = "endTime"
        case startTime = "startTime"
        case storeCode = "storeCode"
        case type = "type"
    }

    init(appointmentAttendanceStatus: AppointmentAttendanceStatus? = nil, category: AppointmentEventCategory? = nil, clientId: String? = nil, comments: String? = nil, endTime: ISO8601DateTimeString? = nil, startTime: ISO8601DateTimeString? = nil, storeCode: String? = nil, type: ChannelKey? = nil) {
        self.appointmentAttendanceStatus = appointmentAttendanceStatus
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
        self.appointmentAttendanceStatus = try container.mkDecodeIfPresent(AppointmentAttendanceStatus.self, forKey: .appointmentAttendanceStatus)
        self.category = try container.mkDecodeIfPresent(AppointmentEventCategory.self, forKey: .category)
        self.clientId = try container.mkDecodeIfPresent(String.self, forKey: .clientId)
        self.comments = try container.mkDecodeIfPresent(String.self, forKey: .comments)
        self.endTime = try container.mkDecodeIfPresent(ISO8601DateTimeString.self, forKey: .endTime)
        self.startTime = try container.mkDecodeIfPresent(ISO8601DateTimeString.self, forKey: .startTime)
        self.storeCode = try container.mkDecodeIfPresent(String.self, forKey: .storeCode)
        self.type = try container.mkDecodeIfPresent(ChannelKey.self, forKey: .type)
    }
}
