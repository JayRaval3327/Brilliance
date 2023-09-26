// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// An item representing an appointment in the appointments widget
public struct AppointmentWidgetItem: Identifiable {
    /// ID of the appointment.
    public let id: String
    /// The start time of the appointment.
    public let startTime: Date
    /// The end time of the appointment
    public let endTime: Date
    /// The appointment's subtitle
    public let subtitle: String
    /// The sales advisor's name related to the appointment.
    public let advisor: String
    /// a tag to display for the appointment
    public let tag: TagFactory
    /// Creates a new `AppointmentWidgetItem`
    /// - Parameters:
    ///   - id: ID of the appointment.
    ///   - startTime: The start time of the appointment.
    ///   - endTime: The end time of the appointment
    ///   - subtitle: The appointment's subtitle
    ///   - advisor: The sales advisor's name related to the appointment.
    ///   - tag: a `TagFactory` object to display for the appointment
    public init(id: String, startTime: Date, endTime: Date, subtitle: String, advisor: String, tag: TagFactory) {
        self.id = id
        self.startTime = startTime
        self.endTime = endTime
        self.subtitle = subtitle
        self.advisor = advisor
        self.tag = tag
    }
}

public extension AppointmentWidgetItem {
    private enum Labels {
        static let timeSlotDescriptionText = MKLocalizedString("widgets.appointments.item.time-slot-description",
                                                               comment: "Localized time slot description for an appointment item")
    }
    var timeSlotDescription: String {
        let startTime = self.startTime.formatted(date: .omitted, time: .shortened)
        let endTime = self.endTime.formatted(date: .omitted, time: .shortened)
        return String(format: Labels.timeSlotDescriptionText, startTime, endTime)
    }
}

extension AppointmentsWidget {
    static let loadingDisplayable: Self = AppointmentsWidget(
        title: "Loading Title",
        appointments: [
            .init(id: "1",
                  startTime: .now,
                  endTime: .distantFuture,
                  subtitle: "Some subtitle",
                  advisor: "Sarah Materazzo",
                  tag: TagFactory(title: "Loading")),
            .init(id: "2",
                  startTime: .now,
                  endTime: .distantFuture,
                  subtitle: "Some subtitle",
                  advisor: "Sarah Materazzo",
                  tag: TagFactory(title: "Loading"))
        ]
    )
}
