/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2024 LVMH. All rights reserved.

import Foundation

struct LegacyAppointmentEventDetail: Codable, Equatable {

    enum LegacyAppointmentEventDetailResponseType: String, Codable, Equatable, CaseIterable {
        case legacy = "legacy"
    }

    let advisor: Advisor
    let appointmentAttendanceStatus: AppointmentAttendanceStatus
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
    let responseType: LegacyAppointmentEventDetailResponseType
    let startTime: ISO8601DateTimeString
    let store: Store?
    /// Subject of the appointment
    let subject: String

    enum CodingKeys: String, CodingKey {
        case advisor = "advisor"
        case appointmentAttendanceStatus = "appointmentAttendanceStatus"
        case client = "client"
        case comments = "comments"
        case endTime = "endTime"
        case id = "id"
        case isCancelled = "isCancelled"
        case isEditable = "isEditable"
        case responseType = "responseType"
        case startTime = "startTime"
        case store = "store"
        case subject = "subject"
    }

    init(advisor: Advisor, appointmentAttendanceStatus: AppointmentAttendanceStatus, client: AppointmentEventClient? = nil, comments: String? = nil, endTime: ISO8601DateTimeString, id: String, isCancelled: Bool, isEditable: Bool, responseType: LegacyAppointmentEventDetailResponseType, startTime: ISO8601DateTimeString, store: Store? = nil, subject: String) {
        self.advisor = advisor
        self.appointmentAttendanceStatus = appointmentAttendanceStatus
        self.client = client
        self.comments = comments
        self.endTime = endTime
        self.id = id
        self.isCancelled = isCancelled
        self.isEditable = isEditable
        self.responseType = responseType
        self.startTime = startTime
        self.store = store
        self.subject = subject
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.advisor = try container.mkDecode(Advisor.self, forKey: .advisor)
        self.appointmentAttendanceStatus = try container.mkDecode(AppointmentAttendanceStatus.self, forKey: .appointmentAttendanceStatus)
        self.client = try container.mkDecodeIfPresent(AppointmentEventClient.self, forKey: .client)
        self.comments = try container.mkDecodeIfPresent(String.self, forKey: .comments)
        self.endTime = try container.mkDecode(ISO8601DateTimeString.self, forKey: .endTime)
        self.id = try container.mkDecode(String.self, forKey: .id)
        self.isCancelled = try container.mkDecode(Bool.self, forKey: .isCancelled)
        self.isEditable = try container.mkDecode(Bool.self, forKey: .isEditable)
        self.responseType = try container.mkDecode(LegacyAppointmentEventDetailResponseType.self, forKey: .responseType)
        self.startTime = try container.mkDecode(ISO8601DateTimeString.self, forKey: .startTime)
        self.store = try container.mkDecodeIfPresent(Store.self, forKey: .store)
        self.subject = try container.mkDecode(String.self, forKey: .subject)
    }
}
