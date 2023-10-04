// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// The route descriptor for appointment client awareness scene
public struct ClientAwarenessRouteDescriptor: RouteDescriptor {
    public static let identifier: Identifier = "ClientAwarenessRouteDescriptor"

    /// The ID of the appointment an action made on. This information is useful for the outreach flow.
    public let appointmentID: String

    /// The client ID to retrieve client information later for the outreach flow.
    public let clientID: String

    /// The action made on the appointment. This information is useful for the outreach flow and to customise the text on this screen.
    public let context: AppointmentActionOutreachContext

    /// The closure to invoke when the flow ends.
    public let onDone: (UIViewController) -> Void

    /// Creates a new `ClientAwarenessRouteDescriptor`
    /// - Parameters:
    ///   - appointmentID: The ID of the appointment an action made on. This information is useful for the outreach flow.
    ///   - clientID: The client ID to retrieve client information later for the outreach flow.
    ///   - context: The action made on the appointment. This information is useful for the outreach flow and to customise the text on this screen.
    ///   - onDone: The closure to invoke when the flow ends.
    public init(appointmentID: String,
                clientID: String,
                context: AppointmentActionOutreachContext,
                onDone: @escaping (UIViewController) -> Void) {
        self.appointmentID = appointmentID
        self.clientID = clientID
        self.context = context
        self.onDone = onDone
    }
}
