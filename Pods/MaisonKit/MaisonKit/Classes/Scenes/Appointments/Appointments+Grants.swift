// Copyright © 2023 LVMH. All rights reserved.

import Foundation

public extension Grant {

    /// A grant to allow a user to book an appointment.
    static let bookAnAppointment = Grant("maisonkit.appointments.book-appointment",
                                         description: "A grant to allow a user to book an appointment")

    /// A grant to allow a user to assign an appointment to a different CA when creating an appointment
    static let assignNewAppointment = Grant("maisonkit.appointments.assign-new-appointment",
                                            description: "A grant to allow a user to assign an appointment to a different CA when creating an appointment")
    /// A grant to allow user to re assign an appointment
    static let reassignAppointment = Grant("maisonkit.appointments.re-assign-appointment",
                                           description: "A grant to allow user to re assign an appointment")

    /// A grant to allow a user to view an unassigned appointment
    static let viewUnassignedAppointments = Grant("maisonkit.appointments.view-unassigned-appointments",
                                                  description: "A grant to allow a user to view an unassigned appointment")

    /// A grant to allow a user to view the store appointments
    static let viewStoreAppointments = Grant("maisonkit.appointments.view-store-appointments",
                                             description: "A grant to allow a user to view the store appointments")
    /// A grant to allow a user to edit an  appointment
    static let canEditAppointmentDetails = Grant("maisonkit.appointments.edit-appointments",
                                                 description: "A grant to allow a user to edit appointment")
}
