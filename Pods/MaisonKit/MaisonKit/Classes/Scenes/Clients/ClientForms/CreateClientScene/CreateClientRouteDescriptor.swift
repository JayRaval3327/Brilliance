// Copyright © 2023 LVMH. All rights reserved.

import Foundation

/// The route descriptor for the presentation of the client creation screen.
public struct CreateClientRouteDescriptor: RouteDescriptor {
    public static var identifier: Identifier = "CreateClientRouteDescriptor"

    /// A closure to invoke for dismissing the scene
    public let onDismiss: (UIViewController, CreateClientResult?) -> Void
    /// A set of parameters to use when requesting the form to create a client.
    /// This is usually used for parameters that will influence the client-creation form like language, location etc.
    public let formParameters: AnyFormData?

    /// Creates a new `CreateClientRouteDescriptor`
    /// - Parameter onDismiss: A closure to invoke for dismissing the scene
    /// - Parameter formParameters: A set of parameters to use when requesting the form to create a client.
    /// This is usually used for parameters that will influence the client-creation form like language, location etc.
    public init(onDismiss: @escaping (UIViewController, CreateClientResult?) -> Void, formParameters: AnyFormData? = nil) {
        self.onDismiss = onDismiss
        self.formParameters = formParameters
    }
}
