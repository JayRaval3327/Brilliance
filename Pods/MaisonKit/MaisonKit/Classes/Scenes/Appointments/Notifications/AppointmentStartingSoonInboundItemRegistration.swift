// Copyright © 2023 LVMH. All rights reserved.

import Foundation

public extension InboundItemIdentifier {

    /// The inbound identifier to use when a notification is received that will ask the user if a client showed up to their appointment
    static let appointmentStartingSoonNotification = InboundItemIdentifier(value: "AppointmentStartingSoonInboundItemIdentifier")
}

// swiftlint:disable type_name
/// A handler for the notifications relating to appointments
struct AppointmentStartingSoonInboundItemRegistration: InboundItemRegistration {
    // swiftlint:enable type_name

    /// Creates a new `AppointmentStartingSoonInboundItemIdentifier`
    init() { }

    /// Attempts to handle an inbound item from appointments to present the appointment details
    /// - Parameters:
    ///   - identifier: the identifier. Must be `.appointmentStartingSoonNotification`
    ///   - data: a dictionary containing data to be gathered to aid presentation of the scene
    ///   - onDone: A closure to invoke when the scene that has been returned has finished doing any work it required.
    /// - Returns: a wrapped `AppointmentDetailsRouteDescriptor` if we were able to parse the identifier and data, `nil` otherwise.
    func handleInboundItem(identifier: InboundItemIdentifier, data: [String: Any], onDone: @escaping (UIViewController) -> Void) -> RouteDescriptor? {
        guard identifier == .appointmentStartingSoonNotification else { return nil }

        guard let appointmentID = data["appointmentId"] as? String else { return nil }

        return AppointmentDetailsRouteDescriptor(appointmentID: appointmentID, onClose: onDone)
    }
}
