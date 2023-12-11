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
    /// The closure to perform after editing the appointment
    public let onEditAppointment: (UIViewController, _ previousData: AppointmentDetailsDisplayable) -> Void
    /// The closure to perform after cancelling the appointment
    public let onFinishCancelAppointment: (UIViewController) -> Void

    /// Creates a new `EditAppointmentRouteDescriptor`
    /// - Parameters:
    ///   - appointmentID: The identifier of the appointment to edit
    ///   - onDismiss: The closure to perform for closing the page
    ///   - onEditAppointment: The closure to perform after saving the edited page.
    ///   The first parameter in the closure is the view controller that edited the appointment, and the second one is the original data that was displayed before editing.
    ///   - onFinishCancelAppointment: The closure to perform after cancelling the appointment
    public init(appointmentID: String,
                onDismiss: @escaping (UIViewController) -> Void,
                onEditAppointment: @escaping (UIViewController, _ previousData: AppointmentDetailsDisplayable) -> Void,
                onFinishCancelAppointment: @escaping (UIViewController) -> Void) {
        self.appointmentID = appointmentID
        self.onDismiss = onDismiss
        self.onEditAppointment = onEditAppointment
        self.onFinishCancelAppointment = onFinishCancelAppointment
    }
}
