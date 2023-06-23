// 
//  NotesAndPreferencesRouter.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 29/05/2023.
//

import MaisonKit

public protocol NotesAndPreferencesRouter {
    func presentCreateNewEntry(recordTypeId: String, clientID: String, onDone: @escaping (Bool) -> Void)
    
    /// Presenting an edit form
    /// - Parameters:
    ///   - recordTypeId: the section  in which to edit the preference
    ///   - clientID: client ID to updated
    ///   - preferenceId: the Preference id to edit
    ///   - onDone: closure with boolean parameter that indicates if saving was successfull
    ///   - onDelete: closure that executes when the preference was deleted
    func presentEditNewEntry(recordTypeID: String,
                             clientID: String,
                             preferenceID: String,
                             onDone: @escaping (Bool) -> Void,
                             onDelete: @escaping () -> Void)
    
}

final class DefaultNotesAndPreferencesRouter: Router<NotesAndPreferencesViewController>, NotesAndPreferencesRouter {
    

    func presentCreateNewEntry(recordTypeId: String, clientID: String, onDone: @escaping (Bool) -> Void) {
        let scene = NotesAndPreferencesTabFormScene(clientID: clientID, recordTypeID: recordTypeId, onDone: onDone)
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }
    
    func presentEditNewEntry(recordTypeID: String, clientID: String, preferenceID: String, onDone: @escaping (Bool) -> Void, onDelete: @escaping () -> Void) {
        let scene = NotesAndPreferencesTabFormScene(clientID: clientID, recordTypeID: recordTypeID, preferenceID: preferenceID, onDone: onDone, onDelete: onDelete)
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }
}
