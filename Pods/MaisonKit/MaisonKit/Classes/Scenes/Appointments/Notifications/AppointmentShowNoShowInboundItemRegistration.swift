// Copyright © 2021 LVMH. All rights reserved.

import Foundation

public extension InboundItemIdentifier {

    /// The inbound identifier to use when a notification is received that will ask the user if a client showed up to their appointment
    static let appointmentShowNoShowNotification = InboundItemIdentifier(value: "AppointmentShowNoShowInboundItemIdentifier")
}

// swiftlint:disable type_name
/// A handler for the notifications relating to appointments
struct AppointmentShowNoShowInboundItemRegistration: InboundItemRegistration {
    // swiftlint:enable type_name

    /// Creates a new `AppointmentShowNoShowInboundItemRegistration`
    init() { }

    /// Attempts to handle an inbound item from appointments to present the appointment details
    /// - Parameters:
    ///   - identifier: the identifier. Must be `.appointmentShowNoShowNotification`
    ///   - data: a dictionary containing data to be gathered to aid presentation of the scene
    ///   - onDone: A closure to invoke when the scene that has been returned has finished doing any work it required.
    /// - Returns: a wrapped `AppointmentDetailsRouteDescriptor` if we were able to parse the identifier and data, `nil` otherwise.
    func handleInboundItem(identifier: InboundItemIdentifier, data: [String: Any], onDone: @escaping (UIViewController) -> Void) -> RouteDescriptor? {
        guard identifier == .appointmentShowNoShowNotification else { return nil }

        guard let appointmentID = data["appointmentId"] as? String else { return nil }

        return AppointmentDetailsRouteDescriptor(appointmentID: appointmentID, onClose: onDone)
    }
}
