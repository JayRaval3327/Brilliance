// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// An enum to represent the attendance status of the appointment
public enum AppointmentAttendance {
    /// The client did attend the appointment
    case didAttend
    /// The client did not attend the appointment
    case didNotAttend
    /// The user has not specified the attendance yet
    case unspecified
    /// The time frame of setting the attendance has passed
    case expired
    /// Appointment has not started yet.
    case notStarted
}
