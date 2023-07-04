// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// Data to return when closing book an appointment after creating the appointment
public struct BookAppointmentDoneData {

    /// The ID of the new appointment
    public let appointmentID: String
    /// The client ID the new appointment is attached to
    public let clientID: String

    /// Creates a new instance of `BookAppointmentDoneData`
    /// - Parameters:
    ///   - appointmentID: The ID of the new appointment
    ///   - clientID: The client ID the new appointment is attached to
    public init(appointmentID: String, clientID: String) {
        self.appointmentID = appointmentID
        self.clientID = clientID
    }
}
