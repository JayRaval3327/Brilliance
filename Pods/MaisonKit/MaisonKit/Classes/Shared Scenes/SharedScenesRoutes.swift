// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// This class is automatically invoked when a user calls `MaisonKit.initialize()`
@objc private final class SharedScenesRoutes: NSObject, RouteRegistering {
    /// Registers all shared scenes routes.
    /// - Parameter registry: a `SceneRegistry` to register the routes onto.
    static func registerRoutes(onto registry: SceneRegistry) {
        registry.registerScene { (descriptor: HTMLRouteDescriptor) in
            return HTMLScene(htmlSource: descriptor.htmlSource)
        }
    }
}
