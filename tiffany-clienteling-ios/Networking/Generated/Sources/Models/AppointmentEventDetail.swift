/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct AppointmentEventDetail: Codable, Equatable {

    /// Appointment category
    enum AppointmentEventDetailCategory: String, Codable, Equatable, CaseIterable {
        case salesAll = "Sales_All"
        case services = "Services"
        case celebration = "Celebration"
        case salesLE = "Sales_L&E"
    }

    /// Appointment type
    enum AppointmentEventDetailType: String, Codable, Equatable, CaseIterable {
        case inStoreAppointment = "In-Store Appointment"
        case virtualAppointment = "Virtual Appointment"
    }

    let advisor: Advisor
    /// Appointment category
    let category: AppointmentEventDetailCategory?
    let client: AppointmentEventClient?
    /// Comments regarding the appointment
    let comments: String?
    let endTime: ISO8601DateTimeString
    /// Appointment id
    let id: String
    /// Whether the user is allowed do edit the appointment or not
    let isEditable: Bool
    let startTime: ISO8601DateTimeString
    let store: Store?
    /// Appointment type
    let type: AppointmentEventDetailType?

    enum CodingKeys: String, CodingKey {
        case advisor = "advisor"
        case category = "category"
        case client = "client"
        case comments = "comments"
        case endTime = "endTime"
        case id = "id"
        case isEditable = "isEditable"
        case startTime = "startTime"
        case store = "store"
        case type = "type"
    }

    init(advisor: Advisor, category: AppointmentEventDetailCategory? = nil, client: AppointmentEventClient? = nil, comments: String? = nil, endTime: ISO8601DateTimeString, id: String, isEditable: Bool, startTime: ISO8601DateTimeString, store: Store? = nil, type: AppointmentEventDetailType? = nil) {
        self.advisor = advisor
        self.category = category
        self.client = client
        self.comments = comments
        self.endTime = endTime
        self.id = id
        self.isEditable = isEditable
        self.startTime = startTime
        self.store = store
        self.type = type
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.advisor = try container.mkDecode(Advisor.self, forKey: .advisor)
        self.category = try container.mkDecodeIfPresent(AppointmentEventDetailCategory.self, forKey: .category)
        self.client = try container.mkDecodeIfPresent(AppointmentEventClient.self, forKey: .client)
        self.comments = try container.mkDecodeIfPresent(String.self, forKey: .comments)
        self.endTime = try container.mkDecode(ISO8601DateTimeString.self, forKey: .endTime)
        self.id = try container.mkDecode(String.self, forKey: .id)
        self.isEditable = try container.mkDecode(Bool.self, forKey: .isEditable)
        self.startTime = try container.mkDecode(ISO8601DateTimeString.self, forKey: .startTime)
        self.store = try container.mkDecodeIfPresent(Store.self, forKey: .store)
        self.type = try container.mkDecodeIfPresent(AppointmentEventDetailType.self, forKey: .type)
    }
}
