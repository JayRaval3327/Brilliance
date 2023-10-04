// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// A preview appointments screen that can show the unassigned appointments and the future appointments
public struct AppointmentsContainerDisplayable {

    /// The unassigned appointments to show
    public let unassignedAppointments: [UnassignedAppointmentItem]

    /// The timeline sections for the appointments - use this value to populate the appointments to be displayed in timeline sections
    public let futureAppointments: [TimelineDisplayable.Section]

    /// Creates a new `AppointmentsContainerDisplayable`
    /// - Parameter unassignedAppointments: The unassigned appointments to show
    /// - Parameter futureAppointments: The timeline sections for the appointments - use this value to populate the appointments to be displayed in timeline sections
    public init(unassignedAppointments: [UnassignedAppointmentItem], futureAppointments: [TimelineDisplayable.Section]) {
        self.unassignedAppointments = unassignedAppointments
        self.futureAppointments = futureAppointments
    }
}
