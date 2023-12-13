//  Copyright © 2023 LVMH. All rights reserved.

public struct VirtualConsultationRouteDescriptor: RouteDescriptor {
    public static let identifier: Identifier = "VirtualConsultationRouteDescriptor"
    /// The ID of the virtual consultation. This identifier is akin to a meeting ID.
    /// It is used to define the virtual room that the CA and client will use to connect to.
    public let connectID: String
    /// A closure to invoke when the leave button is pressed.
    public let onLeave: (UIViewController) -> Void
    /// Creates a new `VirtualConsultationRouteDescriptor`
    /// - Parameters:
    ///   - connectID: The ID of the virtual consultation. This identifier is akin to a meeting ID.
    ///   It is used to define the virtual room that the CA and client will use to connect to.
    ///   - onLeave: A closure to invoke when the leave button is pressed.
    public init(connectID: String,
                onLeave: @escaping (UIViewController) -> Void) {
        self.connectID = connectID
        self.onLeave = onLeave
    }
}
