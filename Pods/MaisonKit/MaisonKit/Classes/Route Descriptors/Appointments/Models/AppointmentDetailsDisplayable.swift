// Copyright © 2021 LVMH. All rights reserved.

import Combine

/// The appointment details
public struct AppointmentDetailsDisplayable {

    /// The appointment identifier
    public let id: String
    /// The client this appointment is booked for
    public let clientID: String
    /// The client name this appointment is booked for
    public let clientName: String
    /// The associated advisor informations. If the advisor is `nil`,  The value displayed in the the advisor filed will be `Unassigned`.
    public let advisor: SelectedAvatar?
    /// The store this appointment is associated for
    public let store: SelectionListItem
    /// The appointment type
    public let type: SelectionListItem
    /// The appoinement service
    public let service: SelectionListItem
    /// The date and slot time this appointment is booked on
    public let date: DateAndSlot
    /// Additional comments for this appointment
    public let notes: String?
    /// Enable editing the appointment
    public let isEditable: Bool
    /// Whether the appointment can be cancelled
    public let isCancellable: Bool
    /// Whether the appointment has cancelled, so it's available only to read.
    public let isCancelled: Bool
    /// The status of the attendance of the appointment
    public let attendance: AppointmentAttendance
    /// Create a new AppointmentDetailsDisplayable for booking a new appointment
    /// - Parameters:
    ///   - id: The appointment identifier
    ///   - clientID: The client this appointment is booked for
    ///   - clientName: The client name this appointment is booked for
    ///   - advisor: The associated advisor informations
    ///   - store: The store this appointment is associated for
    ///   - type: The appointment type
    ///   - service: The appoinement service
    ///   - date: The date and slot time this appointment is booked on
    ///   - notes: Additional comments for this appointment
    ///   - isEditable: Enable editing the appointment
    ///   - isCancellable: Enable ability to cancel an appointment
    ///   - isCancelled: Whether the appointment has cancelled, so it's availiable only to read.
    ///   - attendance: The status of the attendance of the appointment
    public init(id: String,
                clientID: String,
                clientName: String,
                advisor: SelectedAvatar?,
                store: SelectionListItem,
                type: SelectionListItem,
                service: SelectionListItem,
                date: DateAndSlot,
                notes: String?,
                isEditable: Bool,
                isCancellable: Bool,
                isCancelled: Bool = false,
                attendance: AppointmentAttendance = .unspecified) {
        self.id = id
        self.clientID = clientID
        self.clientName = clientName
        self.advisor = advisor
        self.store = store
        self.type = type
        self.service = service
        self.date = date
        self.notes = notes
        self.isEditable = isEditable
        self.isCancellable = isCancellable
        self.isCancelled = isCancelled
        self.attendance = attendance
    }
}
