//
//  TestNotesAndPreferencesRouter.swift
//  tiffany-clienteling-iosTests
//
//  Created by Yona Harel on 27/11/2023.
//

import Foundation
import MaisonKit
@testable import tiffany_clienteling_ios

final class TestNotesAndPreferencesRouter: NotesAndPreferencesRouter {
    func presentCreateNewEntry(recordTypeId: String, clientID: String, onDone: @escaping (Bool) -> Void) {}
    func presentEditNewEntry(recordTypeID: String, clientID: String, preferenceID: String, onDone: @escaping (Bool) -> Void, onDelete: @escaping () -> Void) {
        self._presentEditNewEntry(recordTypeID, clientID, preferenceID, onDone)
    }
    var _presentEditNewEntry: (String, String, String, (Bool) -> Void) -> Void = { _, _, _, _ in }
}
