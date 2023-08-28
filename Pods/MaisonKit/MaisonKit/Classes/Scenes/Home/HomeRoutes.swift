// Copyright © 2021 LVMH. All rights reserved.

import Foundation

/// This class is automatically invoked when a user calls `MaisonKit.initialize()`
@objc private final class HomeRoutes: NSObject, RouteRegistering {
    /// Registers all client list routes.
    /// - Parameter registry: a `SceneRegistry` to register the routes onto.
    static func registerRoutes(onto registry: SceneRegistry) {
        self.registerClientsHomeRoute(onto: registry)
    }
}

/// Defines the route registrations available for the landing page module
private extension HomeRoutes {
    static func registerClientsHomeRoute(onto registry: SceneRegistry) {
        registry.registerScene { (descriptor: HomeRouteDescriptor) in
            return HomeScene(
                searchRouteDescriptor: descriptor.searchRouteDescriptor
            )
        }
    }
}
