// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// The action made on the appointment.
/// This context will inform the type of outreach we will create and the templates we fetch.
/// It will also be used to customise the text of the awareness screen.
public enum AppointmentActionOutreachContext {
    /// Book an appointment
    case book
    /// Cancel an appointment
    case cancel
    /// Edit an appointment. The associated value is the original appointment data we had before editing.
    case edit(previousData: AppointmentDetailsDisplayable)
}
