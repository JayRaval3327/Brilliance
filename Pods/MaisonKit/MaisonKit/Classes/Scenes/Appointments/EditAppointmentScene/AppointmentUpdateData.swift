// Copyright © 2023 LVMH. All rights reserved.

/// Represents the data needed to update an appointment.
public struct AppointmentUpdateData {
    /// The appointment ID.
    public let id: String
    /// Additional notes related to the appointment. Can be `nil`.
    public let note: String?
    /// The unique identifier of the advisor associated with the appointment. Can be `nil`.
    public let advisorID: String?
    /// The appointment type
    public let type: SelectionListItem?
    /// The date and slot time this appointment is booked on
    public let date: DateAndSlot?

    /// Initializes a new instance of the `AppointmentUpdateData`.
    /// - Parameters:
    ///   - id: The unique identifier for the appointment.
    ///   - note: Additional notes  related to the appointment. Default is `nil`.
    ///   - advisorID: The unique identifier of the advisor associated with the appointment. Default is `nil`.
    ///   - type: The appointment type. Default is `nil`.
    ///   - date: The date and slot time this appointment is booked on to be updatewd. Default is `nil`.
    public init(id: String,
                note: String? = nil,
                advisorID: String? = nil,
                type: SelectionListItem? = nil,
                date: DateAndSlot? = nil) {
        self.id = id
        self.note = note
        self.advisorID = advisorID
        self.type = type
        self.date = date
    }
}
