// Copyright © 2022 LVMH. All rights reserved.

import Foundation
import UIKit

/// The route descriptor for the EditAppointment screen
public struct EditAppointmentRouteDescriptor: RouteDescriptor {
    public static let identifier: Identifier = "EditAppointmentRouteDescriptor"

    /// The identifier of the appointment to edit
    public let appointmentID: String
    /// The closure to perform for closing the page
    public let onDismiss: (UIViewController) -> Void
    /// The closure to perform after cancelling the appointment
    public let didCancel: (UIViewController) -> Void

    /// Creates a new `EditAppointmentRouteDescriptor`
    /// - Parameters:
    ///   - appointmentID: The identifier of the appointment to edit
    ///   - onDismiss: The closure to perform for closing the page
    ///   - didCancel: The closure to perform after cancelling the appointment
    public init(appointmentID: String,
                onDismiss: @escaping (UIViewController) -> Void,
                didCancel: @escaping (UIViewController) -> Void) {
        self.appointmentID = appointmentID
        self.onDismiss = onDismiss
        self.didCancel = didCancel
    }
}
