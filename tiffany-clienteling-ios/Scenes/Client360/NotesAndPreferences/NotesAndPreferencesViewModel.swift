// 
//  NotesAndPreferencesViewModel.swift
//  tiffany-clienteling-ios
//
//  Created by Yona Harel on 29/05/2023.
//

import Combine
import MaisonKit

final class NotesAndPreferencesViewModel: ObservableObject {

    private let router: NotesAndPreferencesRouter

    init(router: NotesAndPreferencesRouter) {
        self.router = router
    }
}
