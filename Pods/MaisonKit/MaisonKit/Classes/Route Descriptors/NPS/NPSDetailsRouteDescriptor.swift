//  Copyright © 2022 LVMH. All rights reserved.

public struct NPSDetailsRouteDescriptor: RouteDescriptor {
    public static let identifier: Identifier = "NPSDetailsRouteDescriptor"

    /// The ID of the NPS survey
    public let id: String
    public let shouldShowClient360: Bool

    /// Creates a new `NPSDetailsRouteDescriptor`
    /// - Parameters:
    ///   - id: The ID of the NPS survey
    ///   - shouldShowClient360: `Boolean`. Controls the ability to open client details in NPS Details. Defaults to `true`
    public init(id: String, shouldShowClient360: Bool = true) {
        self.id = id
        self.shouldShowClient360 = shouldShowClient360
    }
}
