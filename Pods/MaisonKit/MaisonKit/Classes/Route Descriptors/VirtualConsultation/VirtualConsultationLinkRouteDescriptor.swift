// Copyright © 2021 LVMH. All rights reserved.

import Foundation

/// The route descriptor for the virtual consultation invitation scene
public struct VirtualConsultationLinkRouteDescriptor: RouteDescriptor {
    public static let identifier: Identifier = "VirtualConsultationLinkRouteDescriptor"

    /// The ID of the virtual meeting for joining the meeting
    public let connectID: String

    /// Creates a new `VirtualConsultationLinkRouteDescriptor`
    /// - Parameters:
    ///   - connectID: The ID of the virtual meeting for joining the meeting
    public init(connectID: String) {
        self.connectID = connectID
    }
}
