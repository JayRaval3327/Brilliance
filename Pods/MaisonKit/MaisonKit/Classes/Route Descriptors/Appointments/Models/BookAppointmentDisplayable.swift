// Copyright © 2021 LVMH. All rights reserved.

import Combine

/// The book appointment data for booking a new appointment
public struct BookAppointmentDisplayable {

    /// The appointment identifier
    public let id: String?
    /// The client this appointment is booked for
    public let clientID: String
    /// The store this appointment is assosiated for
    public let store: SelectionListItem
    /// The advisor this appointment is assosiated with
    public let advisorID: String?
    /// The appointment type
    public let type: SelectionListItem
    /// The appoinement service
    public let service: SelectionListItem
    /// The date and slot time this appointment is booked on
    public let date: DateAndSlot
    /// Additional comments for this appointment
    public let notes: String?

    /// Create a new BookAppointmentDisplayable for booking a new appointment
    /// - Parameters:
    ///   - id: The appointment identifier
    ///   - clientID: The client this appointment is booked for
    ///   - store: The store this appointment is assosiated for
    ///   - advisorID: The advisor this appointment is assosiated with
    ///   - type: The appointment type
    ///   - service: The appoinement service
    ///   - date: The date and slot time this appointment is booked on
    ///   - notes: Additional comments for this appointment
    public init(id: String? = nil,
                clientID: String,
                store: SelectionListItem,
                advisorID: String?,
                type: SelectionListItem,
                service: SelectionListItem,
                date: DateAndSlot,
                notes: String?) {
        self.id = id
        self.clientID = clientID
        self.store = store
        self.advisorID = advisorID
        self.type = type
        self.service = service
        self.date = date
        self.notes = notes
    }
}
