// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// The route descriptor for client awareness scene
public struct ClientAwarenessRouteDescriptor: RouteDescriptor {
    public static let identifier: Identifier = "ClientAwarenessRouteDescriptor"

    /// The client ID to retrieve client information later.
    public let clientID: String

    /// The closure to invoke when the flow ends.
    public let onDone: (UIViewController) -> Void

    /// Creates a new `ClientAwarenessRouteDescriptor`
    /// - Parameters:
    ///   - clientID: The client ID to retrieve client information later.
    ///   - onDone: The closure to invoke when the flow ends.
    public init(clientID: String, onDone: @escaping (UIViewController) -> Void) {
        self.clientID = clientID
        self.onDone = onDone
    }
}
