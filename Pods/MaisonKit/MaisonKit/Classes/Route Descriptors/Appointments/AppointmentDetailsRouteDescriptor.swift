// Copyright © 2022 LVMH. All rights reserved.

import Foundation

/// The route descriptor for the appointment details scene
public struct AppointmentDetailsRouteDescriptor: RouteDescriptor {
    public static let identifier: Identifier = "AppointmentDetailsRouteDescriptor"

    /// The appointment ID to retrieve the data for
    public let appointmentID: String
    /// Whether the navigation to Client360 should be allowed
    public let shouldAllowClient360Navigation: Bool

    /// A closure to call when this descriptor has been presented modally and the user taps the "close" button.
    public let onClose: ((UIViewController) -> Void)?

    /// Creates a new `AppointmentDetailsRouteDescriptor`
    /// - Parameters:
    ///   - appointmentID: The appointment ID to retrieve the data for
    ///   - shouldAllowClient360Navigation: Specify whether the navigation to Client360 should be allowed
    ///   - onClose: Specify the closure to call when this descriptor has been presented modally and the user taps the "close" button.
    /// A closure to call when this descriptor has been presented modally and the user taps the "close" button.
    public init(appointmentID: String,
                shouldAllowClient360Navigation: Bool = true,
                onClose: ((UIViewController) -> Void)? = nil) {
        self.appointmentID = appointmentID
        self.onClose = onClose
        self.shouldAllowClient360Navigation = shouldAllowClient360Navigation
    }
}
