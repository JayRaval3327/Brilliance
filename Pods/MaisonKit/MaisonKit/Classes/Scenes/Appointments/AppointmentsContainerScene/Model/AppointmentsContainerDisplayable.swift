// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// A preview appointments screen that can show the unassigned appointments and the future appointments
public struct AppointmentsContainerDisplayable {

    /// The unassigned appointments to show
    public let unassignedAppointments: [UnassignedAppointmentItem]

    /// Creates a new `AppointmentsContainerDisplayable`
    /// - Parameter unassignedAppointments: The unassigned appointments to show
    public init(unassignedAppointments: [UnassignedAppointmentItem]) {
        self.unassignedAppointments = unassignedAppointments
    }
}
