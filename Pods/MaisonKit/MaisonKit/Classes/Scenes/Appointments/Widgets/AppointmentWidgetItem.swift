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
    /// The client's name related to the appointment.
    public let client: String
    /// a tag to display for the appointment
    public let tag: String?
    /// Creates a new `AppointmentWidgetItem`
    /// - Parameters:
    ///   - id: ID of the appointment.
    ///   - startTime: The start time of the appointment.
    ///   - endTime: The end time of the appointment
    ///   - subtitle: The appointment's subtitle
    ///   - client: The client's name related to the appointment.
    ///   - tag: a string to display as the tag for the appointment
    public init(id: String, startTime: Date, endTime: Date, subtitle: String, client: String, tag: String?) {
        self.id = id
        self.startTime = startTime
        self.endTime = endTime
        self.subtitle = subtitle
        self.client = client
        self.tag = tag
    }
}

extension AppointmentWidgetItem {
    private enum Labels {
        // swiftlint:disable line_length
        static let timeSlotDescriptionText = MKLocalizedString("widgets.appointments.item.time-slot-description",
                                                               comment: "Localized time slot description for an appointment item. The first placeholder is the start time and the second one is the end time.")
        // swiftlint:enable line_length
    }
    var timeSlotDescription: String {
        let startTime = self.startTime.formatted(date: .omitted, time: .shortened)
        let endTime = self.endTime.formatted(date: .omitted, time: .shortened)
        return String(format: Labels.timeSlotDescriptionText, startTime, endTime)
    }
}
