// Copyright © 2021 LVMH. All rights reserved.

import Foundation

/// The route descriptor for the `CreateClientLists` screen.
public struct CreateClientListsRouteDescriptor: RouteDescriptor {
    public static var identifier: Identifier = "CreateClientListsRouteDescriptor"
    /// The context of the form. used to determine the data source of the form fields.
    public let context: ClientListFormContext
    /// Optional, A section identifier of the new list
    public let sectionID: String?
    /// A closure to invoke when the user has finished creating a client list
    public let onDone: (UIViewController) -> Void

    /// Creates a new `CreateClientListsRouteDescriptor`
    /// - Parameter context: The context of the form. used to determine the data source of the form fields.
    /// - Parameter sectionID: Optional, A section identifier of the upserted list
    /// - Parameter onDone: A closure to invoke when the user has finished creating a client list
    public init(context: ClientListFormContext = .static, sectionID: String? = nil, onDone: @escaping (UIViewController) -> Void) {
        self.context = context
        self.sectionID = sectionID
        self.onDone = onDone
    }
}
