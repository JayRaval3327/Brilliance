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
    /// - Parameter title: Optional. The title of the action. If no title is passed in, defaults to `Labels.createButtonTitle`
    /// - Parameter sectionID: Optional, A section identifier of the upserted list
    /// - Returns: an instance of `ClientListSectionAction` that will open the client list form scene.
    static func createStaticListsAction(title: String? = nil, sectionID: String? = nil) -> ClientListSectionAction {
        return ClientListSectionAction.action(ContextualAction(localizedTitle: title ?? Labels.createButtonTitle,
                                                               imageIdentifier: "icon-add",
                                                               preferredPresentationStyle: .modal) { actionTypeHandler in
            CreateClientListsRouteDescriptor(sectionID: sectionID) { actionTypeHandler.onDone?($0) }
        })
    }

    /// Creates a new `ClientListSectionAction` that will be used to display the create static or dynamic client list scene
    /// - Parameter sectionID: Optional, A section identifier of the upserted list
    /// - Returns: an instance of `ClientListSectionAction` that will open the client list form scene.
    static func createStaticAndDynamicListsMenuAction(sectionID: String? = nil) -> ClientListSectionAction {
        let actions = [
            ContextualAction(localizedTitle: Labels.createStaticListTitle,
                             preferredPresentationStyle: .modal) { actionTypeHandler in
                                 CreateClientListsRouteDescriptor(context: .static, sectionID: sectionID) { actionTypeHandler.onDone?($0) }
                             },
            ContextualAction(localizedTitle: Labels.createDynamicListTitle,
                             preferredPresentationStyle: .modal) { actionTypeHandler in
                                 CreateClientListsRouteDescriptor(context: .dynamic, sectionID: sectionID) { actionTypeHandler.onDone?($0) }
                             }
        ]
        return ClientListSectionAction.menuActions(localizedTitle: Labels.createButtonTitle,
                                                   imageIdentifier: "icon-add",
                                                   actions: actions)
    }
}
