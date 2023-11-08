/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct BasicAppointmentEventDetail: Codable, Equatable {

    enum BasicAppointmentEventDetailResponseType: String, Codable, Equatable, CaseIterable {
        case basic = "basic"
    }

    let advisor: Advisor
    let appointmentAttendanceStatus: AppointmentAttendanceStatus
    let category: AppointmentEventCategory?
    let client: AppointmentEventClient?
    /// Comments regarding the appointment
    let comments: String?
    let endTime: ISO8601DateTimeString
    /// Appointment id
    let id: String
    /// Whether the appointment is cancelled or not
    let isCancelled: Bool
    /// Whether the user is allowed do edit the appointment or not
    let isEditable: Bool
    let responseType: BasicAppointmentEventDetailResponseType
    let startTime: ISO8601DateTimeString
    let store: Store?
    let type: ChannelKey?

    enum CodingKeys: String, CodingKey {
        case advisor = "advisor"
        case appointmentAttendanceStatus = "appointmentAttendanceStatus"
        case category = "category"
        case client = "client"
        case comments = "comments"
        case endTime = "endTime"
        case id = "id"
        case isCancelled = "isCancelled"
        case isEditable = "isEditable"
        case responseType = "responseType"
        case startTime = "startTime"
        case store = "store"
        case type = "type"
    }

    init(advisor: Advisor, appointmentAttendanceStatus: AppointmentAttendanceStatus, category: AppointmentEventCategory? = nil, client: AppointmentEventClient? = nil, comments: String? = nil, endTime: ISO8601DateTimeString, id: String, isCancelled: Bool, isEditable: Bool, responseType: BasicAppointmentEventDetailResponseType, startTime: ISO8601DateTimeString, store: Store? = nil, type: ChannelKey? = nil) {
        self.advisor = advisor
        self.appointmentAttendanceStatus = appointmentAttendanceStatus
        self.category = category
        self.client = client
        self.comments = comments
        self.endTime = endTime
        self.id = id
        self.isCancelled = isCancelled
        self.isEditable = isEditable
        self.responseType = responseType
        self.startTime = startTime
        self.store = store
        self.type = type
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.advisor = try container.mkDecode(Advisor.self, forKey: .advisor)
        self.appointmentAttendanceStatus = try container.mkDecode(AppointmentAttendanceStatus.self, forKey: .appointmentAttendanceStatus)
        self.category = try container.mkDecodeIfPresent(AppointmentEventCategory.self, forKey: .category)
        self.client = try container.mkDecodeIfPresent(AppointmentEventClient.self, forKey: .client)
        self.comments = try container.mkDecodeIfPresent(String.self, forKey: .comments)
        self.endTime = try container.mkDecode(ISO8601DateTimeString.self, forKey: .endTime)
        self.id = try container.mkDecode(String.self, forKey: .id)
        self.isCancelled = try container.mkDecode(Bool.self, forKey: .isCancelled)
        self.isEditable = try container.mkDecode(Bool.self, forKey: .isEditable)
        self.responseType = try container.mkDecode(BasicAppointmentEventDetailResponseType.self, forKey: .responseType)
        self.startTime = try container.mkDecode(ISO8601DateTimeString.self, forKey: .startTime)
        self.store = try container.mkDecodeIfPresent(Store.self, forKey: .store)
        self.type = try container.mkDecodeIfPresent(ChannelKey.self, forKey: .type)
    }
}
