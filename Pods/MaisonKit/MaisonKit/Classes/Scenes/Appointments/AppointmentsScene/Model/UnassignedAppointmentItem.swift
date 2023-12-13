// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// The object for holding the unassigned appointment preview data
public struct UnassignedAppointmentItem: Identifiable {

    /// The appointment ID
    public let id: String
    /// The date and slot time this appointment is booked on
    public let date: DateAndSlot
    /// The name of the client this appointment belong to
    public let clientName: String

    /// Creates a new `UnassignedAppointmentItem`
    /// - Parameters:
    ///   - id: The appointment ID
    ///   - date: The date and slot time this appointment is booked on
    ///   - clientName: The name of the client this appointment belong to
    public init(id: String, date: DateAndSlot, clientName: String) {
        self.id = id
        self.date = date
        self.clientName = clientName
    }
}
