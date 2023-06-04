// 
//  NotesAndPreferencesRouter.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 29/05/2023.
//

import MaisonKit

public protocol NotesAndPreferencesRouter {
    func presentCreateNewEntry(recordTypeId: String)
    func presentEditNewEntry(recordTypeId: String, referenceId: String)
}

final class DefaultNotesAndPreferencesRouter: Router<NotesAndPreferencesViewController>, NotesAndPreferencesRouter {

    func presentCreateNewEntry(recordTypeId: String) {
        let scene = NotesAndPreferencesTabFormScene(recordTypeId: recordTypeId)
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }
    
    func presentEditNewEntry(recordTypeId: String, referenceId: String) {
        let scene = NotesAndPreferencesTabFormScene(recordTypeId: recordTypeId, preferenceId: referenceId)
        let controller = self.factory.createViewController(scene)
        self.presentModally(controller, animated: true, completion: nil)
    }
}
