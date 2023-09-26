// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// A section of appointments that includes the objects to display the timeline section of appointments
/// and a number of indicators to be displayed on a calendar
public struct AppointmentsSection {

    /// The timeline section for the appointments - use this value to populate
    /// the appointments to be displayed in a timeline section
    public let appointments: TimelineDisplayable.Section

    /// The number of indicators that should be displayed for the date this section represents
    /// in a calendar accompanying the timeline
    public let numberOfIndicators: UInt

    /// Creates a new `AppointmentsSection`.
    /// - Parameters:
    ///   - appointments: The timeline section for the appointments - use this value to populate
    ///   the appointments to be displayed in a timeline section
    ///   - numberOfIndicators: The number of indicators that should be displayed for the date this section represents
    ///   in a calendar accompanying the timeline
    public init(appointments: TimelineDisplayable.Section, numberOfIndicators: UInt) {
        self.appointments = appointments
        self.numberOfIndicators = numberOfIndicators
    }
}
