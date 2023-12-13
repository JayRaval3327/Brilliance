// Copyright © 2021 LVMH. All rights reserved.

import Foundation

/// This class is automatically invoked when a user calls `MaisonKit.initialize()`
@objc private final class VirtualConsultationRoutes: NSObject, RouteRegistering {
    /// Registers all routes available to the Virtual Consultation module.
    /// - Parameter registry: a `SceneRegistry` to register the routes onto.
    static func registerRoutes(onto registry: SceneRegistry) {

        registry.registerScene { (descriptor: VirtualConsultationLinkRouteDescriptor) in
            return VirtualConsultationLinkScene(connectID: descriptor.connectID)
        }

        registry.registerScene { (descriptor: VirtualConsultationRouteDescriptor) in
            return VirtualConsultationScene(connectID: descriptor.connectID,
                                            onLeave: descriptor.onLeave)
        }
    }
}
