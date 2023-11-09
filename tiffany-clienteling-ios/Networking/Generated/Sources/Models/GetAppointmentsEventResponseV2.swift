/// THIS IS AN AUTO-GENERATED FILE. DO NOT EDIT IT.
/// IF YOU EDIT THIS FILE, THE MOST LIKELY SCENARIO IS THAT
/// YOUR CHANGES WILL BE OVERRIDDEN NEXT TIME THE FILE IS GENERATED.
///
/// Copyright © 2023 LVMH. All rights reserved.

import Foundation

struct GetAppointmentsEventResponseV2: Codable, Equatable {

    let appointments: [AppointmentEventDetail]

    enum CodingKeys: String, CodingKey {
        case appointments = "appointments"
    }

    init(appointments: [AppointmentEventDetail]) {
        self.appointments = appointments
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.appointments = try container.mkDecode([AppointmentEventDetail].self, forKey: .appointments)
    }
}
