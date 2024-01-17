// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// A route descriptor that represents the scene that appears before DCM to select the options that are then used to fetch the DCM form
public struct DCMOptionsRouteDescriptor: RouteDescriptor {
    public static var identifier: Identifier = "DCMOptionsRouteDescriptor"

    /// A closure to handle dismissing the scene
    public let onCancel: (UIViewController) -> Void
    /// A closure to invoke when the user has completed filling in the options form and requests to present the DCM form.
    public let onDone: (AnyFormData, UIViewController) -> Void

    /// Create a new `DCMOptionsRouteDescriptor`
    /// - Parameters:
    ///   - onCancel: A closure to handle dismissing the scene
    ///   - onDone: A closure to invoke when the user has completed filling in the options form and requests to present the DCM form.
    public init(onCancel: @escaping (UIViewController) -> Void, onDone: @escaping (AnyFormData, UIViewController) -> Void) {
        self.onCancel = onCancel
        self.onDone = onDone
    }
}
