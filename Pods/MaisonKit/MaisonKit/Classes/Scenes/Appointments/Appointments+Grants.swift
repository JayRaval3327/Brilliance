// Copyright © 2023 LVMH. All rights reserved.

import Foundation

public extension Grant {
    /// A grant to allow a user to assign an appointment to a different CA when creating an appointment
    static let assignNewAppointment = Grant("maisonkit.appointments.assign-new-appointment",
                                            description: "A grant to allow a user to assign an appointment to a different CA when creating an appointment")
    static let viewUnassignedAppointments = Grant("maisonkit.appointments.view-unassigned-appointments",
                                                  description: "A grant to allow a user to view an unassigned appointment")
    static let reassignAppointment = Grant("maisonkit.appointments.re-assign-appointment",
                                           description: "A grant to allow user to re assign an appointment")
}
