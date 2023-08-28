//
//  ClientListSectionAction+CreateListActions.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 24/06/2023.
//

import Foundation
import MaisonKit
import StylableSwiftUI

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
    /// - Parameter sectionID: Optional, A section identifier of the upserted list
    /// - Returns: an instance of `ClientListSectionAction` that will open the client list form scene.
    static func createStaticListsAction(sectionID: String? = nil) -> ClientListSectionAction {
        return ClientListSectionAction.action(ContextualAction(localizedTitle: Labels.createButtonTitle,
                                                               imageIdentifier: "icon-manual-list",
                                                               preferredPresentationStyle: .modal) { handler in
            CreateClientListsRouteDescriptor(sectionID: sectionID) { handler.onDone?($0) }
        })
    }
    
    /// Creates a new `ClientListSectionAction` that will be used to display the create static or dynamic client list scene
    /// - Parameter sectionID: Optional, A section identifier of the upserted list
    /// - Returns: an instance of `ClientListSectionAction` that will open the client list form scene.
    static func createStaticAndDynamicListsMenuAction(sectionID: String? = nil) -> ClientListSectionAction {
        let actions = [
            ContextualAction(localizedTitle: Labels.createStaticListTitle,
                             imageIdentifier: "icon-manual-list",
                             preferredPresentationStyle: .modal) { handler in
                                 CreateClientListsRouteDescriptor(context: .static, sectionID: sectionID) { handler.onDone?($0) }
                             },
            ContextualAction(localizedTitle: Labels.createDynamicListTitle,
                             imageIdentifier: "icon-criteria-list",
                             preferredPresentationStyle: .modal) { handler in
                                 CreateClientListsRouteDescriptor(context: .dynamic, sectionID: sectionID) { handler.onDone?($0) }
                             }
        ]
        return ClientListSectionAction.menuActions(localizedTitle: Labels.createButtonTitle,
                                                   imageIdentifier: "icon-add",
                                                   actions: actions)
    }
}
