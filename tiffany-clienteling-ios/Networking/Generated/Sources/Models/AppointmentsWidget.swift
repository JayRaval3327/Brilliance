/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct AppointmentsWidget: Codable, Equatable {

    enum AppointmentsWidgetType: String, Codable, Equatable, CaseIterable {
        case appointments = "appointments"
    }

    let appointments: [AppointmentEventV21]
    let type: AppointmentsWidgetType?

    enum CodingKeys: String, CodingKey {
        case appointments = "appointments"
        case type = "type"
    }

    init(appointments: [AppointmentEventV21], type: AppointmentsWidgetType? = nil) {
        self.appointments = appointments
        self.type = type
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.appointments = try container.mkDecode([AppointmentEventV21].self, forKey: .appointments)
        self.type = try container.mkDecodeIfPresent(AppointmentsWidgetType.self, forKey: .type)
    }
}
