//
//  MenuActions+Extensions.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 13/12/2023.
//

import Foundation
import MaisonKit
extension MenuAction {
    static func notesAndPreferencesAction_(clientId: String) -> MenuAction {
        let title = MKLocalizedString("client360.actions.notes-and-preferences.title",
                                      comment: "The title of the notes and preferences button in the client 360 menu")
        
        return MenuAction(localizedTitle: title,
                          imageIdentifier: "pulldown_icon-notes") { _ in
            NotesAndPreferencesScene(clientId: clientId)
        }
    }
}
extension MenuAction {
    static func client360Action(clientID: String) -> MenuAction {
        let title = MKLocalizedString("opportunity.menu.client360.title",
                                      comment: "The title of the opportunities button in the client 360 menu")
        return MenuAction(localizedTitle: title,
                          imageIdentifier: "icon-eye-open",
                          preferredPresentationStyle: .push) { _ in
            Client360RouteDescriptor(clientID: clientID)
        }
    }
}
