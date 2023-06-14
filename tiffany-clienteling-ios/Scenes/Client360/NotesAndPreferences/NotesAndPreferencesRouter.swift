// 
//  NotesAndPreferencesRouter.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 29/05/2023.
//

import MaisonKit

public protocol NotesAndPreferencesRouter {
    func presentCreateNewEntry(recordTypeId: String, clientID: String, onDone: @escaping (Bool) -> Void)
    func presentEditNewEntry(recordTypeId: String, clientID: String, referenceId: String, onDone: @escaping (Bool) -> Void)
}

final class DefaultNotesAndPreferencesRouter: Router<NotesAndPreferencesViewController>, NotesAndPreferencesRouter {

    func presentCreateNewEntry(recordTypeId: String, clientID: String, onDone: @escaping (Bool) -> Void) {
        let scene = NotesAndPreferencesTabFormScene(clientID: clientID, recordTypeID: recordTypeId, onDone: onDone)
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }
    
    func presentEditNewEntry(recordTypeId: String, clientID: String, referenceId: String, onDone: @escaping (Bool) -> Void) {
        let scene = NotesAndPreferencesTabFormScene(clientID: clientID, recordTypeID: recordTypeId, preferenceID: referenceId, onDone: onDone)
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }
}
