// Copyright © 2023 LVMH. All rights reserved.

import Foundation

public extension ClientListSectionAction {

    /// Creates a new `ContextualAction` that will be used to display the create client list scene
    /// - Parameter context: the context of the client list form
    /// - Returns: an instance of `ClientListSectionAction` that will return the client list form scene.
    static func createClientListAction(context: ClientListFormContext = .static) -> ClientListSectionAction {
        let title = MKLocalizedString("client-list.create-list.button.title",
                                     comment: "Title of the create list button")
        return ClientListSectionAction(localizedTitle: title,
                                                   imageIdentifier: "icon-add",
                                                   preferredPresentationStyle: .modal) { onDone in
            CreateClientListsRouteDescriptor(context: context, onDone: onDone ?? { _ in })
        }
    }
}
