// Copyright © 2023 LVMH. All rights reserved.

import Foundation
import SwiftUI
import Combine

/// A widget to display appointments
public struct AppointmentsWidget {

    private enum Labels {
        static let numberOfAppointments = MKLocalizedString("appointments.widget.title",
                                                            comment: "The title for the appointments widget. The placeholder is the number of appointments.")
    }

    /// The text to show for the appointments widget. If you create this widget with the initialiser that only has appointments, the title will be the number of appointments.
    public let title: String
    /// The appointments that will be displayed in the widget. You should keep this to a small number.
    public let appointments: [AppointmentWidgetItem]

    /// Creates a new `AppointmentsWidget`
    /// - Parameter title: The text to show for the appointments widget.
    /// - Parameter appointments: The appointments to display in the widget.
    public init(title: String,
                appointments: [AppointmentWidgetItem]) {
        self.title = title
        self.appointments = appointments
    }

    /// Creates a new `AppointmentsWidget` with a title that is the number of appointments
    /// - Parameter appointments: The appointments to display in the widget.
    public init(appointments: [AppointmentWidgetItem]) {
        self.title = String(format: Labels.numberOfAppointments, appointments.count)
        self.appointments = appointments
    }
}
