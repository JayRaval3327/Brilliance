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
    private enum Labels {
        static let title = MKLocalizedString("home.navigationBar.title",
                                             comment: "The title of the home screen")
    }
    static func registerClientsHomeRoute(onto registry: SceneRegistry) {
        registry.registerScene { (descriptor: HomeRouteDescriptor) in
            return LandingPageScene(searchRouteDescriptor: descriptor.searchRouteDescriptor,
                                    identifier: "home",
                                    stylistSection: "homepage",
                                    tabBarImageIcon: "icon-home",
                                    tabBarTitle: Labels.title)
        }
    }
}
