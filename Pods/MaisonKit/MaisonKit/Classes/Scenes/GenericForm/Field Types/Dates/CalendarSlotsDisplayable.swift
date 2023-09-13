// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// An object to hold the data necessary to display a set of slots during an appointment
public struct CalendarSlotsDisplayable {

    /// The slots available for a particular date
    public let slots: [CalendarSlot]
    /// The number of indicators to display on the date that the slots in this object correspond to
    public let numberOfIndicators: UInt

    /// Creates a new `CalendarSlotsDisplayable`
    /// - Parameters:
    ///   - slots: The slots available for a particular date
    ///   - numberOfIndicators: The number of indicators to display on the date that the slots in this object correspond to
    public init(slots: [CalendarSlot], numberOfIndicators: UInt) {
        self.slots = slots
        self.numberOfIndicators = numberOfIndicators
    }
}
