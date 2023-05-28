// Copyright © 2023 LVMH. All rights reserved.

import Foundation

public extension ClientListSectionAction {

    private enum Labels {
        static var createButtonTitle = MKLocalizedString("client-list.create-list.button.title",
                                                         comment: "Title of the create list button")
        static var createStaticListTitle = MKLocalizedString("client-list.create-static-list.button.title",
                                                             comment: "Title of the create static list button")
        static var createDynamicListTitle = MKLocalizedString("client-list.create-dynamic-list.button.title",
                                                              comment: "Title of the create dynamic list button")
    }
    /// Creates a new `ClientListSectionAction` that will be used to display the create static client list scene
    /// - Returns: an instance of `ClientListSectionAction` that will open the client list form scene.
    static func createStaticListsAction() -> ClientListSectionAction {
        return ClientListSectionAction.action(ContextualAction(localizedTitle: Labels.createButtonTitle,
                                                               imageIdentifier: "icon-add",
                                                               preferredPresentationStyle: .modal) { onDone in
            CreateClientListsRouteDescriptor(onDone: onDone ?? { _ in })
        })
    }
    
    /// Creates a new `ClientListSectionAction` that will be used to display the create static or dynamic client list scene
    /// - Returns: an instance of `ClientListSectionAction` that will open the client list form scene.
    static func createStaticAndDynamicListsMenuAction() -> ClientListSectionAction {
        let actions = [
            ContextualAction(localizedTitle: Labels.createStaticListTitle,
                             preferredPresentationStyle: .modal) { onDone in
                                 CreateClientListsRouteDescriptor(context: .static, onDone: { onDone?($0) })
                             },
            ContextualAction(localizedTitle: Labels.createDynamicListTitle,
                             preferredPresentationStyle: .modal) { onDone in
                                 CreateClientListsRouteDescriptor(context: .dynamic, onDone: { onDone?($0) })
                             }
        ]
        return ClientListSectionAction.menuActions(localizedTitle: Labels.createButtonTitle,
                                                   imageIdentifier: "icon-add",
                                                   actions: actions)
    }
}
