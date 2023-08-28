//  Copyright © 2023 LVMH. All rights reserved.

/// The route descriptor for the default home screen to be used with clients search
public struct HomeRouteDescriptor: RouteDescriptor {
    public static let identifier: Identifier = "HomeRouteDescriptor"

    public let searchRouteDescriptor: RouteDescriptor?

    /// Creates a new `HomeRouteDescriptor`
    /// - Parameters:
    ///   - searchRouteDescriptor: a search scene route descriptor
    public init(searchRouteDescriptor: RouteDescriptor? = nil) {
        self.searchRouteDescriptor = searchRouteDescriptor
    }
}
